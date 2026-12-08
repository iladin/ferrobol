       IDENTIFICATION DIVISION.
       PROGRAM-ID. T5.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       05 STATUS      PIC 99 VALUE 10.
       88 IS-OK       VALUE 10.
       88 IS-ERR      VALUE 0 THRU 9.
       88 ANY-STATE   VALUE ANY.
       05 CODE        PIC X(5) VALUE "OK".
       88 IS-OK-STR   VALUE "OK".
       05 X           PIC X(12) VALUE "AAA BBB CCC".
       05 P1          PIC X(3).
       05 P2          PIC X(3).
       05 P3          PIC X(3).
       05 REST        PIC X(4).
       05 T           PIC 99 VALUE 0.
       05 LEAD        PIC X(12) VALUE "   XXYY".
       05 TRAIL       PIC X(12) VALUE "XXYY   ".
       05 C1          PIC 99 VALUE 0.
       05 S           PIC X(20) VALUE "  spaced out  ".
       PROCEDURE DIVISION.
       MAIN.
           IF IS-OK
               DISPLAY "88 numeric: OK"
           END-IF.
           IF IS-ERR
               DISPLAY "88 range: ERR (bad)"
           ELSE
               DISPLAY "88 range: not err"
           END-IF.
           IF ANY-STATE
               DISPLAY "88 ANY: true"
           END-IF.
           IF IS-OK-STR
               DISPLAY "88 string: OK"
           END-IF.
           UNSTRING X DELIMITED BY " " INTO P1 P2 P3.
           DISPLAY "SIZE-split: [" P1 "][" P2 "][" P3 "]".
           UNSTRING X DELIMITED BY SIZE INTO P1 P2.
           DISPLAY "SIZE delim: [" P1 "][" P2 "]".
           INSPECT LEAD TALLYING C1 FOR LEADING " ".
           DISPLAY "leading spaces = " C1.
           INSPECT TRAIL TALLYING C1 FOR TRAILING " ".
           DISPLAY "trailing spaces = " C1.
           INSPECT S REPLACING LEADING " " BY "0".
           DISPLAY "repl leading = " S.
           EVALUATE STATUS
               WHEN 10
                   DISPLAY "eval status 10"
               WHEN 20, 30
                   DISPLAY "eval status 20/30"
               WHEN OTHER
                   DISPLAY "eval status other"
           END-EVALUATE.
           STOP RUN.
