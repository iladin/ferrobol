       IDENTIFICATION DIVISION.
       PROGRAM-ID. DISSUB.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 T PIC 99V99 OCCURS 3 TIMES.
       01 NT PIC X(2) OCCURS 2 TIMES.
       01 I PIC 99 VALUE 2.
       PROCEDURE DIVISION.
           COMPUTE T(1) = 1.11
           COMPUTE T(2) = 2.22
           MOVE 3.33 TO T(3)
           MOVE "ab" TO NT(1)
           DISPLAY "T(2): " T(2)
           DISPLAY "T(I): " T(I)
           DISPLAY "NT(1):" NT(1)
           STOP RUN.
