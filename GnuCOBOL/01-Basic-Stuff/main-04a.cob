*> ****************************************************************************
IDENTIFICATION DIVISION.
PROGRAM-ID. BINARY-DEMO.


*> ****************************************************************************
ENVIRONMENT DIVISION.


*> ****************************************************************************
DATA DIVISION.
WORKING-STORAGE SECTION.
	*> 1 to 4 digits = 2 bytes (halfword)
	77 WS-SMALL-COUNTER     PIC 9(4) USAGE IS BINARY VALUE 10.

	*> 5 to 9 digits = 4 bytes (fullword), signed
	77 WS-MEDIUM-TOTAL      PIC S9(7) BINARY VALUE -25000.

	*> 10 to 18 digits = 8 bytes (doubleword)
	77 WS-LARGE-ID          PIC 9(12) BINARY VALUE 1000000000.

	*> Shorthand syntax (USAGE IS is optional)
	77 WS-STEP              PIC 9(2) BINARY VALUE 5.


*> ****************************************************************************
PROCEDURE DIVISION.
	ADD     WS-STEP TO WS-SMALL-COUNTER.
	COMPUTE WS-MEDIUM-TOTAL = WS-MEDIUM-TOTAL + 50000.

	DISPLAY "Small Counter : "            WS-SMALL-COUNTER.
	DISPLAY "Medium Total  : "            WS-MEDIUM-TOTAL.
	DISPLAY "Large ID      : "            WS-LARGE-ID.
	DISPLAY "Byte size of Medium Total: " LENGTH OF WS-MEDIUM-TOTAL.


*> ****************************************************************************
*> Small Counter : 0015
*> Medium Total  : +0025000
*> Large ID      : 001000000000
*> Byte size of Medium Total: 4





