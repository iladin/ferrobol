       IDENTIFICATION DIVISION.
       PROGRAM-ID. T2.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 A PIC 9(5)V99 VALUE 7.50.
       01 C PIC 9(5)V99.
       PROCEDURE DIVISION.
       M.
           COMPUTE C = A * 25.00 * 1.5
           DISPLAY C
           STOP RUN.
