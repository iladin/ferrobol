       IDENTIFICATION DIVISION.
       PROGRAM-ID. MVSRC.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 T PIC 99V99 OCCURS 3 TIMES.
       01 I PIC 99 VALUE 3.
       01 X PIC 99V99 VALUE 0.
       PROCEDURE DIVISION.
           COMPUTE T(1) = 1.11
           COMPUTE T(2) = 2.22
           MOVE 3.33 TO T(I)
           MOVE T(I) TO X
           DISPLAY "X: " X
           COMPUTE X = T(1) + T(2) + T(3)
           DISPLAY "SUM: " X
           STOP RUN.
