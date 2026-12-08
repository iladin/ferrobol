       IDENTIFICATION DIVISION.
       PROGRAM-ID. FUNCS-T.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 A PIC 99V99 VALUE 12.34.
       01 B PIC 99V99 VALUE 5.67.
       01 NAME PIC X(10) VALUE "COBOL".
       01 R PIC 99V99 VALUE 0.
       01 L PIC 99 VALUE 0.
       PROCEDURE DIVISION.
           COMPUTE L = LENGTH(NAME)
           DISPLAY "LENGTH(NAME): " L
           COMPUTE R = INTEGER(A)
           DISPLAY "INTEGER(A): " R
           COMPUTE R = MAX(A, B)
           DISPLAY "MAX: " R
           COMPUTE R = MIN(A, B)
           DISPLAY "MIN: " R
           COMPUTE R = SUM(A, B)
           DISPLAY "SUM: " R
           COMPUTE R = MEAN(A, B)
           DISPLAY "MEAN: " R
           STOP RUN.
