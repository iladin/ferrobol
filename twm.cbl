       IDENTIFICATION DIVISION.
       PROGRAM-ID. TWM.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 EOF1 PIC 9(1) VALUE 0.
       01 EOF2 PIC 9(1) VALUE 0.
       01 CNT  PIC 9(3) VALUE 0.
       FD SRCF.
       01 SRC-REC PIC X(10).
       FD DSTF.
       01 DST-REC PIC X(10).
       PROCEDURE DIVISION.
       MAIN.
           OPEN OUTPUT SRCF
           MOVE "ALPHA" TO SRC-REC
           WRITE SRC-REC
           MOVE "BETA" TO SRC-REC
           WRITE SRC-REC
           MOVE "GAMMA" TO SRC-REC
           WRITE SRC-REC
           CLOSE SRCF
           OPEN OUTPUT DSTF
           MOVE 0 TO EOF1
           OPEN INPUT SRCF
       COPY-LOOP.
           READ SRCF INTO SRC-REC AT END MOVE 1 TO EOF1
           IF EOF1 = 1
               GO TO COPY-DONE
           END-IF
           MOVE SRC-REC TO DST-REC
           WRITE DST-REC
           ADD 1 TO CNT
           GO TO COPY-LOOP
       COPY-DONE.
           CLOSE SRCF
           CLOSE DSTF
           MOVE 0 TO EOF2
           OPEN INPUT DSTF
       VERIFY-LOOP.
           READ DSTF INTO DST-REC AT END MOVE 1 TO EOF2
           IF EOF2 = 1
               GO TO VERIFY-DONE
           END-IF
           DISPLAY "DST: " DST-REC
           GO TO VERIFY-LOOP
       VERIFY-DONE.
           CLOSE DSTF
           DISPLAY "COPIED: " CNT
           STOP RUN.
