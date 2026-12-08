       IDENTIFICATION DIVISION.
       PROGRAM-ID. FILEDEMO.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 EOF-FLAG    PIC 9(1) VALUE 0.
       01 CNT         PIC 9(3) VALUE 0.
       FD EMP-FILE.
       01 EMP-REC     PIC X(20).
       PROCEDURE DIVISION.
       MAIN.
           OPEN OUTPUT EMP-FILE
           MOVE "ALICE" TO EMP-REC
           WRITE EMP-REC
           MOVE "BOB" TO EMP-REC
           WRITE EMP-REC
           MOVE "CAROL" TO EMP-REC
           WRITE EMP-REC
           CLOSE EMP-FILE
           MOVE 0 TO EOF-FLAG
           OPEN INPUT EMP-FILE
       READ-LOOP.
           READ EMP-FILE INTO EMP-REC AT END MOVE 1 TO EOF-FLAG
           IF EOF-FLAG = 1
               GO TO DONE-P
           END-IF
           ADD 1 TO CNT
           DISPLAY CNT " " EMP-REC
           GO TO READ-LOOP
       DONE-P.
           CLOSE EMP-FILE
           DISPLAY "RECORDS: " CNT
           STOP RUN.
