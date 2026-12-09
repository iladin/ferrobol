       IDENTIFICATION DIVISION.
       PROGRAM-ID. BENCH2.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 I   PIC 9(9) VALUE 0.
       01 A   PIC 9(5)V99 VALUE 1.00.
       01 B   PIC 9(5)V99 VALUE 2.00.
       01 C   PIC 9(5)V99 VALUE 3.00.
       01 D   PIC 9(5)V99 VALUE 4.00.
       01 X   PIC 9(9)V99 VALUE 0.
       PROCEDURE DIVISION.
       MAIN.
           PERFORM UNTIL I >= 2000000
               COMPUTE X = A + B * C - D / A + B * A - C + D * A / B
               ADD 1 TO I
           END-PERFORM
           DISPLAY "X=" X
           STOP RUN.
