       IDENTIFICATION DIVISION.
       PROGRAM-ID. TF1.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       FD F1.
       01 R1 PIC X(5).
       PROCEDURE DIVISION.
       MAIN.
           OPEN OUTPUT F1
           MOVE "HELLO" TO R1
           WRITE R1
           CLOSE F1
           STOP RUN.
