# Architecture

## Pipeline

```
  inbound QSAM  ──►  parse  ──►  validate  ──►  screen_ofac
                                                    │
                                                    ▼
   audit  ◄──  post_gl  ◄──  fxrate  ◄──  route  ◄──┘
                  │
                  ▼
            settlement QSAM
```

Each wire flows through the pipeline as a `WIRE_REC` structure
(see `copybook/WIRE_REC.CPY`). The pipeline is single-threaded
per LPAR; concurrency comes from striping inbound across multiple
LPARs sharing the DB2 subledger.

## Sequence numbering

The journal sequence is held in `WIRE.JNL_SEQ` (DB2). Each posting
reads the current value, increments, and writes the row back in the
same UoW as the journal entry, guaranteeing gap-free numbering across
LPARs.

## Idempotency

Inbound duplicate detection uses a fingerprint of
`SENDER_BIC || TXN_REF` stored in the `WIRE.IDEMP` table with a
30-day TTL.  Replays within the window are silently dropped.

## Error handling

Validation failures produce a NAK message back to the sender with
ISO 20022 reason codes. Posting failures roll back the UoW and
re-queue the wire to the retry stripe.

## Cutover

End-of-day cutoff is 17:00 ET. Wires received before the cutoff
are settled same-day; later wires roll to next business day.
