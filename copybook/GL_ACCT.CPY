/****************************************************************/
/*  GL_ACCT.CPY  -  General-ledger account record                 */
/****************************************************************/

  DCL  1 GL_ACCT           BASED(GL_PTR),
         3 GL_ACCT_NO       CHAR(16),
         3 GL_NAME          CHAR(40),
         3 GL_TYPE          CHAR(1),         /* A L I E R          */
         3 GL_CCY           CHAR(3),
         3 GL_BAL           FIXED DEC(17,2), /* minor units        */
         3 GL_DR_CR         CHAR(1),         /* normal balance     */
         3 GL_STATUS        CHAR(1);
