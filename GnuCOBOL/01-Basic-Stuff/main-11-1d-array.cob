*> ****************************************************************************
IDENTIFICATION DIVISION.
PROGRAM-ID. Fooness.


*> ****************************************************************************
ENVIRONMENT DIVISION.


*> ****************************************************************************
DATA DIVISION.
	WORKING-STORAGE SECTION.
		77 Count-1 PIC 9999 VALUE 0.
		77 Array-1d OCCURS 10 TIMES USAGE COMP-1. *> An array of 10 floats


*> ****************************************************************************
PROCEDURE DIVISION.
	DISPLAY "Yo".

	*> populate array
	MOVE 1 to Count-1.
	PERFORM UNTIL Count-1 > 10
		MOVE Count-1 TO Array-1d(Count-1)
		ADD 1 TO Count-1
	END-PERFORM.
	
	*> print array
	MOVE 1 to Count-1.
	PERFORM UNTIL Count-1 > 10
		DISPLAY Array-1d(Count-1)
		ADD 1 TO Count-1
	END-PERFORM.
		
		
*> ****************************************************************************
*> ****************************************************************************
*> ****************************************************************************




