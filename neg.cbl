       IDENTIFICATION DIVISION.
       PROGRAM-ID. NEG.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       05 X PIC S9(3)V99 VALUE 0.
       05 Y PIC 9(3)V99 VALUE 100.00.
       05 Z PIC 9(3)V99.
       PROCEDURE DIVISION.
           COMPUTE X = 0 - Y
           DISPLAY "X = " X
           COMPUTE Z = X * 2
           DISPLAY "Z = " Z
           PERFORM OUTER.
           STOP RUN.
       OUTER.
           DISPLAY "in outer"
           PERFORM INNER.
           DISPLAY "back in outer".
       INNER.
           DISPLAY "in inner".
           GOBACK.
