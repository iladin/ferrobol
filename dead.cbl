       IDENTIFICATION DIVISION.
       PROGRAM-ID. DCE-T.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 X PIC 99 VALUE 0.
       01 I PIC 99 VALUE 0.
       PROCEDURE DIVISION.
           MOVE 5 TO X
           GO TO SKIP
           MOVE 99 TO X
           MOVE 88 TO X
           ADD 1 TO I
       SKIP.
           DISPLAY "X: " X
           PERFORM UNTIL I = 1
               ADD 1 TO I
           END-PERFORM
           DISPLAY "I: " I
           STOP RUN.
