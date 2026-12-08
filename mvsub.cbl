       IDENTIFICATION DIVISION.
       PROGRAM-ID. MVSUB.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 T PIC 99V99 OCCURS 3 TIMES.
       01 V PIC 99V99 VALUE 7.77.
       01 I PIC 99 VALUE 2.
       01 X PIC 99V99 VALUE 0.
       PROCEDURE DIVISION.
           MOVE V TO T(I)
           COMPUTE X = T(2)
           DISPLAY "T(2): " X
           MOVE 1.5 TO T(1)
           COMPUTE X = T(1)
           DISPLAY "T(1): " X
           STOP RUN.
