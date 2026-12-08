       IDENTIFICATION DIVISION.
       PROGRAM-ID. FOLD-T.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 X PIC 99V99 VALUE 0.
       01 Y PIC 99V99 VALUE 0.
       PROCEDURE DIVISION.
           COMPUTE X = 2 * 3 + 4 * 5 - 10 / 2
           DISPLAY "X: " X
           COMPUTE Y = 100 + 200 + 300 + 400
           DISPLAY "Y: " Y
           COMPUTE X = X + 0 * 999
           DISPLAY "X2: " X
           STOP RUN.
