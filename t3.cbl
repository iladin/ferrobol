       IDENTIFICATION DIVISION.
       PROGRAM-ID. T3.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 X PIC 9(3)V99 VALUE 100.00.
       01 Y PIC 9(3)V99.
       01 NAME PIC X(10) VALUE "WORLD".
       PROCEDURE DIVISION.
       MAIN.
           PERFORM GREET.
           COMPUTE Y = X / 8
           DISPLAY "X/8 = " Y
           SUBTRACT 40.50 FROM X
           DISPLAY "X after subtract = " X
           IF NAME IS EQUAL TO "WORLD"
               DISPLAY "names match"
           ELSE
               DISPLAY "no match"
           END-IF
           IF Y > 10
               GO TO BIG
           END-IF
           DISPLAY "small"
           GOBACK.
       GREET.
           DISPLAY "HELLO " NAME.
       BIG.
           DISPLAY "Y is big: " Y
           STOP RUN.
