       IDENTIFICATION DIVISION.
       PROGRAM-ID. T.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 A PIC 9(3)V99 VALUE 37.50.
       01 B PIC 9(3)V99 VALUE 25.00.
       01 C PIC 9(5)V99.
       PROCEDURE DIVISION.
       M.
           DISPLAY "A=" A
           DISPLAY "B=" B
           COMPUTE C = A * B
           DISPLAY "C=" C
           STOP RUN.
