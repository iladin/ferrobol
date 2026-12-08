       IDENTIFICATION DIVISION.
       PROGRAM-ID. STRESS.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       05 I        PIC 99 VALUE 0.
       05 SUM      PIC 9(5)V99 VALUE 0.
       05 AVG      PIC 9(3)V99.
       05 N        PIC 99 VALUE 7.
       05 BUF      PIC X(40).
       05 W1       PIC X(8).
       05 W2       PIC X(8).
       05 CNT      PIC 99 VALUE 0.
       05 GRADE    PIC X(4) VALUE "???".
       88 IS-OK    VALUE 1 THRU 999.
       PROCEDURE DIVISION.
           MOVE 0 TO SUM
           PERFORM FILL
           PERFORM TOTAL
           COMPUTE AVG = SUM / N
           DISPLAY "SUM=" SUM " AVG=" AVG
           PERFORM GRADE-IT
           DISPLAY "BUF=[" BUF "]"
           DISPLAY "GRADE=" GRADE
           STOP RUN.
       FILL.
           MOVE 1 TO I
           PERFORM UNTIL I > N
               COMPUTE SUM = SUM + I * 1.5 - 0.5
               ADD 1 TO I
           END-PERFORM.
       TOTAL.
           IF SUM > 100
               DISPLAY "big total"
           ELSE
               DISPLAY "small total"
           END-IF
           STRING "a" DELIMITED BY SIZE "," DELIMITED BY SIZE
                  "b" DELIMITED BY SIZE "," DELIMITED BY SIZE
                  "c" DELIMITED BY SIZE INTO BUF
           UNSTRING BUF DELIMITED BY "," INTO W1 W2
           INSPECT BUF TALLYING CNT FOR ALL ","
           DISPLAY "cnt=" CNT.
       GRADE-IT.
           EVALUATE TRUE
               WHEN SUM > 50
                   MOVE "A" TO GRADE
               WHEN SUM > 20
                   MOVE "B" TO GRADE
               WHEN OTHER
                   MOVE "C" TO GRADE
           END-EVALUATE.
