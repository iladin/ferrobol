       IDENTIFICATION DIVISION.
       PROGRAM-ID. OCCURS-T.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 ELEM PIC 99V99 OCCURS 5 TIMES.
       01 I PIC 99 VALUE 0.
       01 TOT PIC 999V99 VALUE 0.
       PROCEDURE DIVISION.
           COMPUTE I = 0
           PERFORM 5 TIMES
               COMPUTE I = I + 1
               COMPUTE ELEM(I) = I * 1.11
           END-PERFORM
           COMPUTE I = 0
           COMPUTE TOT = 0
           PERFORM 5 TIMES
               COMPUTE I = I + 1
               COMPUTE TOT = TOT + ELEM(I)
           END-PERFORM
           DISPLAY "TOT: " TOT
           COMPUTE TOT = ELEM(3)
           DISPLAY "ELEM(3): " TOT
           STOP RUN.
