//EODSETTL JOB (BANK,WIRE),'EOD SETTLE',CLASS=A,MSGCLASS=X,
//             REGION=0M,NOTIFY=&SYSUID
//*------------------------------------------------------------*
//* End-of-day net settlement. Sorts the day's settlement file *
//* by correspondent BIC and produces the net position.        *
//*------------------------------------------------------------*
//SORT01   EXEC PGM=SORT
//SYSOUT   DD   SYSOUT=*
//SORTIN   DD   DSN=BANK.WIRE.SETTLE(0),DISP=SHR
//SORTOUT  DD   DSN=&&SORTED,DISP=(,PASS),
//             SPACE=(CYL,(20,10),RLSE)
//SYSIN    DD   *
  SORT FIELDS=(2,11,CH,A)
/*
//NETPOS   EXEC PGM=NETPOS,COND=(0,NE,SORT01)
//STEPLIB  DD   DSN=BANK.WIRE.LOAD,DISP=SHR
//SETTIN   DD   DSN=&&SORTED,DISP=(OLD,DELETE)
//NETOUT   DD   DSN=BANK.WIRE.NETPOS(+1),DISP=(NEW,CATLG),
//             SPACE=(CYL,(5,2),RLSE)
//SYSPRINT DD   SYSOUT=*
//
