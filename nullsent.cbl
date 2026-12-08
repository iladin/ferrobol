       IDENTIFICATION DIVISION.
       PROGRAM-ID. NULLSENT.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 I PIC 9 VALUE 0.
       PROCEDURE DIVISION.
           PERFORM 3 TIMES
               ADD 1 TO I
               IF I = 2
                   NEXT SENTENCE
               ELSE
                   DISPLAY "I is " I
               END-IF
           END-PERFORM
           STOP RUN.
