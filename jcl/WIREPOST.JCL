//WIREPOST JOB (BANK,WIRE),'WIREPOST',CLASS=A,MSGCLASS=X,
//             REGION=0M,NOTIFY=&SYSUID
//*------------------------------------------------------------*
//* Inbound wire posting batch. Reads INWIRE QSAM, posts to    *
//* DB2, emits OUTSETT for the EOD settlement file.            *
//*------------------------------------------------------------*
//STEP010  EXEC PGM=WIREPOST,REGION=512M
//STEPLIB  DD   DSN=BANK.WIRE.LOAD,DISP=SHR
//SYSPRINT DD   SYSOUT=*
//INWIRE   DD   DSN=BANK.WIRE.INBOUND(0),DISP=SHR
//REJWIRE  DD   DSN=BANK.WIRE.REJECT(+1),DISP=(NEW,CATLG),
//             SPACE=(CYL,(50,20),RLSE),
//             DCB=(LRECL=2100,BLKSIZE=0,RECFM=VB)
//OUTSETT  DD   DSN=BANK.WIRE.SETTLE(+1),DISP=(NEW,CATLG),
//             SPACE=(CYL,(20,10),RLSE),
//             DCB=(LRECL=512,BLKSIZE=0,RECFM=VB)
//OFAC     DD   DSN=BANK.OFAC.SDN.CURRENT,DISP=SHR
//FXRATE   DD   DSN=BANK.FX.RATES.DAILY,DISP=SHR
//ABAFILE  DD   DSN=BANK.ABA.ROUTING,DISP=SHR
//SYSDBOUT DD   SYSOUT=*
//SYSTSPRT DD   SYSOUT=*
//
