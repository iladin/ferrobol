       IDENTIFICATION DIVISION.
       PROGRAM-ID. SETIDXT.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 T PIC XX OCCURS 3 TIMES.
       01 IDX PIC 9(2) USAGE INDEX.
       PROCEDURE DIVISION.
           MOVE "AB" TO T(1).
           MOVE "CD" TO T(2).
           MOVE "EF" TO T(3).
           SET IDX TO 2.
           DISPLAY T(IDX).
           SET IDX UP BY 1.
           DISPLAY T(IDX).
           SET IDX DOWN BY 1.
           DISPLAY IDX.
           STOP RUN.
