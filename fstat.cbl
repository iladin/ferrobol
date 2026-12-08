       IDENTIFICATION DIVISION.
       PROGRAM-ID. FSTAT.
       DATA DIVISION.
       FILE SECTION.
       FD MISS-FILE STATUS IS MS-STAT.
       01 MISS-REC PIC X(10).
       FD OUT-FILE STATUS IS OS-STAT.
       01 OUT-REC PIC X(10).
       WORKING-STORAGE SECTION.
       01 MS-STAT PIC X(2).
       01 OS-STAT PIC X(2).
       PROCEDURE DIVISION.
           * write before any OPEN: not found
           WRITE OUT-REC
           DISPLAY "write-closed: " OS-STAT
           OPEN OUTPUT OUT-FILE
           DISPLAY "open-out:    " OS-STAT
           MOVE "ALPHA12345" TO OUT-REC
           WRITE OUT-REC
           DISPLAY "write1:      " OS-STAT
           MOVE "BETA" TO OUT-REC
           WRITE OUT-REC
           DISPLAY "write2:      " OS-STAT
           CLOSE OUT-FILE
           OPEN INPUT OUT-FILE
           DISPLAY "open-in:     " OS-STAT
           READ OUT-FILE INTO OUT-REC AT END DISPLAY "eof-1:     " OS-STAT
           DISPLAY "rec1:        " OUT-REC
           READ OUT-FILE INTO OUT-REC AT END DISPLAY "eof-2:     " OS-STAT
           DISPLAY "rec2:        " OUT-REC
           READ OUT-FILE INTO OUT-REC AT END DISPLAY "eof-3:     " OS-STAT
           CLOSE OUT-FILE
           OPEN INPUT MISS-FILE
           DISPLAY "open-miss:   " MS-STAT
           GOBACK.
