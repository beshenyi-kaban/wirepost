/****************************************************************/
/*  AUDIT_REC.CPY  -  Append-only audit chain entry               */
/*                                                                */
/*  Each entry binds the prior hash with the current event so any */
/*  tampering breaks the chain.                                   */
/****************************************************************/

  DCL  1 AUDIT_REC         BASED(AUD_PTR),
         3 AUD_SEQ          FIXED DEC(15,0),
         3 AUD_TS           CHAR(26),
         3 AUD_USER         CHAR(8),
         3 AUD_EVENT        CHAR(8),
         3 AUD_WIRE_ID      CHAR(20),
         3 AUD_PAYLOAD      CHAR(256),
         3 AUD_PREV_HASH    CHAR(64),
         3 AUD_HASH         CHAR(64);
