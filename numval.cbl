       IDENTIFICATION DIVISION.
       PROGRAM-ID. NUMVAL-T.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 S PIC X(6) VALUE " 12.34".
       01 G PIC X(4) VALUE "3.5".
       01 N PIC 99V99 VALUE 0.
       PROCEDURE DIVISION.
           COMPUTE N = NUMVAL(S)
           DISPLAY "N: " N
           COMPUTE N = NUMVAL(G) + N
           DISPLAY "N: " N
           STOP RUN.
