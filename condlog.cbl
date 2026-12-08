       IDENTIFICATION DIVISION.
       PROGRAM-ID. CONDLOG.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 A PIC 99 VALUE 5.
       01 B PIC 99 VALUE 10.
       01 C PIC 99 VALUE 15.
       01 FLAG PIC X VALUE "N".
       PROCEDURE DIVISION.
           IF A < B AND B < C
               DISPLAY "and-true"
           END-IF
           IF A > B AND B < C
               DISPLAY "and-false-missed"
           END-IF
           IF A > B OR B < C
               DISPLAY "or-true"
           END-IF
           IF A > 100 OR B > 100
               DISPLAY "or-false-missed"
           END-IF
           * AND binds tighter: B<C OR (A>100 AND C<5) is TRUE,
           * while (B<C OR A>100) AND C<5 would be FALSE
           IF B < C OR A > 100 AND C < 5
               DISPLAY "precedence: AND binds tighter than OR"
           END-IF
           IF NOT A > B
               DISPLAY "not-true"
           END-IF
           IF (A < B) AND (C < 100)
               DISPLAY "paren-and"
           END-IF
           IF NOT (A > B)
               DISPLAY "paren-not"
           END-IF
           IF (A > B) OR (B < C)
               DISPLAY "paren-or"
           END-IF
           PERFORM UNTIL A >= B OR C >= 100
               ADD 1 TO A
           END-PERFORM
           DISPLAY "A after until: " A
           IF FLAG = "N" AND A < B
               MOVE "Y" TO FLAG
           END-IF
           DISPLAY "flag: " FLAG
           GOBACK.
