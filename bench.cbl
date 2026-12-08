       IDENTIFICATION DIVISION.
       PROGRAM-ID. BENCH.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 I   PIC 9(9) VALUE 0.
       01 X   PIC 9(9)V99 VALUE 0.
       PROCEDURE DIVISION.
       MAIN.
           PERFORM UNTIL I >= 10000000
               ADD 1 TO I
               COMPUTE X = X + 1.01
           END-PERFORM
           DISPLAY "X=" X
           STOP RUN.
