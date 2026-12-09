       IDENTIFICATION DIVISION.
       PROGRAM-ID. PAYROLL.
       AUTHOR. ferrobol demo.
      * Simple payroll-style demo: computes totals, loops, conditionals.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 WS-NAME          PIC X(12) VALUE "ADA LOVELACE".
       01 WS-HOURS         PIC 9(3)V99 VALUE 37.50.
       01 WS-RATE          PIC 9(3)V99 VALUE 25.00.
       01 WS-GROSS         PIC 9(5)V99 VALUE 0.
       01 WS-OVERTIME-HRS  PIC 9(3)V99 VALUE 0.
       01 WS-OT-PAY        PIC 9(5)V99 VALUE 0.
       01 WS-NET           PIC 9(5)V99 VALUE 0.
       01 WS-COUNT         PIC 9(3) VALUE 0.
       01 WS-DEDUCTIONS    PIC 9(5)V99 VALUE 500.00.
       01 WS-LABEL         PIC X(10) VALUE "GROSS PAY".

       PROCEDURE DIVISION.
       MAIN-LOGIC.
           DISPLAY "=== PAYROLL DEMO ==="
           DISPLAY "Employee: " WS-NAME

           COMPUTE WS-GROSS = WS-HOURS * WS-RATE
           DISPLAY WS-LABEL " = " WS-GROSS

      * add a bonus using ADD
           ADD 250.00 TO WS-GROSS
           DISPLAY "After bonus: " WS-GROSS

      * subtract taxes
           SUBTRACT WS-DEDUCTIONS FROM WS-GROSS

           IF WS-GROSS > 1000
               DISPLAY "Status: TAXABLE"
           ELSE
               DISPLAY "Status: BELOW THRESHOLD"
           END-IF

           DISPLAY "Net pay: " WS-GROSS

      * count loop
           PERFORM 5 TIMES
               ADD 1 TO WS-COUNT
               DISPLAY "iteration " WS-COUNT
           END-PERFORM

      * while-loop style
           MOVE 0 TO WS-OVERTIME-HRS
           PERFORM UNTIL WS-OVERTIME-HRS > 5
               ADD 2.50 TO WS-OVERTIME-HRS
               DISPLAY "OT hours: " WS-OVERTIME-HRS
           END-PERFORM

           COMPUTE WS-OT-PAY = WS-OVERTIME-HRS * WS-RATE * 1.5
           DISPLAY "Overtime pay (1.5x): " WS-OT-PAY

           STOP RUN.
