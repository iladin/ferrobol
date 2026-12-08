       IDENTIFICATION DIVISION.
       PROGRAM-ID. ODO-T.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 N PIC 99 VALUE 3.
       01 T PIC 99V99 OCCURS 2 TO 5 TIMES DEPENDING ON N.
       01 I PIC 99 VALUE 0.
       01 TOT PIC 999V99 VALUE 0.
       PROCEDURE DIVISION.
           COMPUTE I = 0
           COMPUTE TOT = 0
           PERFORM 5 TIMES
               COMPUTE I = I + 1
               IF I <= N
                   COMPUTE T(I) = I * 2.22
               END-IF
           END-PERFORM
           COMPUTE I = 0
           PERFORM 5 TIMES
               COMPUTE I = I + 1
               IF I <= N
                   COMPUTE TOT = TOT + T(I)
               END-IF
           END-PERFORM
           DISPLAY "TOT: " TOT
           STOP RUN.
