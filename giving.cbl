       IDENTIFICATION DIVISION.
       PROGRAM-ID. GIVING-T.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 A PIC 99V99 VALUE 10.50.
       01 B PIC 99V99 VALUE 2.25.
       01 C PIC 99V99 VALUE 0.
       01 D PIC 99V99 VALUE 0.
       PROCEDURE DIVISION.
           ADD A B GIVING C
           DISPLAY "A+B GIVING C: " C
           ADD A TO B GIVING D
           DISPLAY "A TO B GIVING D: " D
           DISPLAY "B untouched: " B
           ADD A TO C
           DISPLAY "A TO C: " C
           SUBTRACT B FROM A GIVING C
           DISPLAY "A-B GIVING C: " C
           SUBTRACT 1 2.5 FROM A
           DISPLAY "A-1-2.5: " A
           SUBTRACT A B GIVING D
           DISPLAY "0-A-B GIVING D: " D
           STOP RUN.
