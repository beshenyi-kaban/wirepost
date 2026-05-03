/****************************************************************/
/*  WIRE_REC.CPY  -  Canonical wire transfer record               */
/*                                                                */
/*  Used end-to-end through the pipeline. All character fields    */
/*  are CHAR(n) (fixed-length, blank-padded). Numeric fields use  */
/*  FIXED DEC; amounts are stored in minor units of the currency  */
/*  (i.e. cents for USD, pence for GBP).                          */
/****************************************************************/

  DCL  1 WIRE_REC          BASED(WIRE_PTR),
         3 WIRE_HDR,
           5 WIRE_ID         CHAR(20),       /* internal UUID-ish  */
           5 WIRE_SRC        CHAR(4),        /* 'FEDW' | 'MT03'    */
           5 WIRE_RCVD_TS    CHAR(26),       /* ISO timestamp      */
           5 WIRE_SEQNO      FIXED DEC(15,0),
         3 WIRE_PARTIES,
           5 SENDER_BIC      CHAR(11),
           5 RECVR_BIC       CHAR(11),
           5 ORDER_CUST      CHAR(35),       /* SWIFT field 50     */
           5 BENE_CUST       CHAR(35),       /* SWIFT field 59     */
           5 BENE_ACCT       CHAR(34),       /* IBAN or local      */
         3 WIRE_AMT,
           5 TXN_CCY         CHAR(3),
           5 TXN_AMT         FIXED DEC(17,2),/* minor units        */
           5 SETT_CCY        CHAR(3),
           5 SETT_AMT        FIXED DEC(17,2),
           5 FX_RATE         FIXED DEC(13,7),
         3 WIRE_REF,
           5 TXN_REF         CHAR(16),       /* sender reference   */
           5 RELATED_REF     CHAR(16),
           5 REMIT_INFO      CHAR(140),
         3 WIRE_RTG,
           5 ABA_RTG         CHAR(9),
           5 CORR_BIC        CHAR(11),
           5 PRIORITY        CHAR(1),        /* H=high N=normal    */
         3 WIRE_STATUS,
           5 STATUS_CD       CHAR(4),        /* RCVD VAL  POST etc */
           5 REJ_REASON      CHAR(4),        /* ISO 20022 code     */
           5 OFAC_HIT        CHAR(1),        /* Y/N                */
           5 AUDIT_HASH      CHAR(64);       /* hex SHA-256        */
