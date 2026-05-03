/****************************************************************/
/*  ABA_TBL.CPY  -  Routing table record (VSAM KSDS)              */
/*                                                                */
/*  Key: ABA_RTN (9). Loaded nightly from the FedACH directory.   */
/*  Inactive entries are kept for 90 days for back-dated lookups. */
/****************************************************************/

  DCL  1 ABA_REC           BASED(ABA_PTR),
         3 ABA_RTN          CHAR(9),         /* primary key        */
         3 BANK_NAME        CHAR(36),
         3 SHORT_NAME       CHAR(18),
         3 CITY             CHAR(25),
         3 STATE            CHAR(2),
         3 ZIP              CHAR(10),
         3 NEW_ROUTING      CHAR(9),         /* if merged          */
         3 LAST_ACTIVE_DT   CHAR(8),         /* CCYYMMDD           */
         3 STATUS_CD        CHAR(1),         /* 'A' active 'I' inact */
         3 SERVICE_CODE     CHAR(2),         /* 01=fedwire 02=ach  */
         3 RECORD_TYPE      CHAR(1);
