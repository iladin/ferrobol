       IDENTIFICATION DIVISION.
       PROGRAM-ID. K88.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       05 A PIC 9(3)V99 VALUE 12.50.
       88 IS-MID VALUE 10 THRU 20.
       88 IS-TINY VALUE 1 THRU 5.
       PROCEDURE DIVISION.
           IF IS-MID
               DISPLAY "A is mid"
           END-IF
           IF IS-TINY
               DISPLAY "A is tiny"
           ELSE
               DISPLAY "A not tiny"
           END-IF
           STOP RUN.
