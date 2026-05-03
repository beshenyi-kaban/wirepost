# wirepost

Batch wire-transfer processing engine for correspondent banks. Parses inbound
Fedwire (FAIM 3.x) and SWIFT MT103 messages, performs validation, OFAC
screening, ABA routing, FX conversion, posts to the general ledger, and
emits an end-of-day settlement file.

Implemented in IBM Enterprise PL/I, targeting z/OS 2.5+. Uses VSAM KSDS
for the routing table, DB2 for the GL subledger, and QSAM for inbound /
outbound flat files.

## Modules

| Module        | Purpose                                              |
|---------------|------------------------------------------------------|
| `wirepost`    | Main driver, reads inbound queue, dispatches         |
| `parse_mt103` | SWIFT MT103 single-customer credit transfer parser   |
| `parse_fedw`  | Fedwire FAIM 3.x type 10 parser                      |
| `validate`    | Field-level + business-rule validation               |
| `route`       | ABA / BIC lookup, correspondent selection            |
| `screen_ofac` | OFAC SDN list screening (sanctions)                  |
| `fxrate`      | Multi-currency FX conversion (mid + spread)          |
| `fees`        | Wire fee schedule (correspondent + lifting fees)     |
| `post_gl`     | DB2 subledger posting (debit/credit pairs)           |
| `audit`       | Tamper-evident audit trail (SHA-256 chain)           |

## Build

```
//WIREPOST JOB (ACCT),CLASS=A,MSGCLASS=X
// JCLLIB ORDER=(PLI.PROCLIB)
// EXEC PLIXCL,SOURCE=WIREPOST
```

See `jcl/WIREPOST.JCL` for the full batch deck.

## Throughput

Designed for ~250k wires/hr on a single z15 LPAR (1 GP). Inbound queue
is striped across 8 VSAM clusters; each module is reentrant.

## License

Proprietary. Internal use only.
