       IDENTIFICATION DIVISION.
       PROGRAM-ID. ROUNDEDTEST.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 A PIC 9(3)V99 VALUE 12.50.
       01 B PIC 9(3).
       01 C PIC 9(3)V99.
       PROCEDURE DIVISION.
           COMPUTE B = A / 3 ROUNDED.
           DISPLAY B.
           COMPUTE C = A / 3.
           DISPLAY C.
           DIVIDE A BY 3 GIVING B ROUNDED.
           DISPLAY B.
           ADD A TO B ROUNDED.
           DISPLAY B.
           STOP RUN.
