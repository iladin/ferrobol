       IDENTIFICATION DIVISION.
       PROGRAM-ID. KS.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       05 A          PIC 9(3)V99 VALUE 12.50.
       05 B          PIC 9(3)V99 VALUE 4.
       05 C          PIC 9(5)V99.
       05 D          PIC 9(5)V99.
       05 CNT        PIC 99 VALUE 0.
       05 WORD       PIC X(10) VALUE "COBOL".
       05 SENT       PIC X(30).
       05 T1         PIC X(6).
       05 T2         PIC X(6).
       05 T3         PIC X(6).
       05 TALLY      PIC 99 VALUE 0.
       88 IS-VALID   VALUE 1 THRU 999.
       88 IS-HUGE    VALUE 500 THRU 99999.
       PROCEDURE DIVISION.
           COMPUTE C = A + B * 2
           DISPLAY "C = " C
           IF IS-VALID
               DISPLAY "valid"
           END-IF
           IF IS-HUGE
               DISPLAY "huge"
           ELSE
               DISPLAY "not huge"
           END-IF
           PERFORM 3 TIMES
               ADD 1 TO CNT
           END-PERFORM
           DISPLAY "CNT = " CNT
           MOVE "x,y,z" TO SENT
           UNSTRING SENT DELIMITED BY "," INTO T1 T2 T3
           DISPLAY T1 "|" T2 "|" T3
           INSPECT WORD TALLYING TALLY FOR ALL "O"
           DISPLAY "O count = " TALLY
           MOVE "COBOL" TO WORD
           INSPECT WORD REPLACING ALL "O" BY "0"
           DISPLAY "replaced = " WORD
           EVALUATE CNT
               WHEN 3
                   DISPLAY "cnt is three"
               WHEN OTHER
                   DISPLAY "cnt other"
           END-EVALUATE
           STOP RUN.
