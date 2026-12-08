       IDENTIFICATION DIVISION.
       PROGRAM-ID. T.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       05 N PIC 99 VALUE 5.
       88 IS-POS VALUE 1 THRU 99.
       PROCEDURE DIVISION.
       M.
           IF IS-POS
               DISPLAY "yes"
           END-IF.
           STOP RUN.
