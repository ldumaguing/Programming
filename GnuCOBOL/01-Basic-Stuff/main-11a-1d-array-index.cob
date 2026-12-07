*> ****************************************************************************
IDENTIFICATION DIVISION.
PROGRAM-ID. Fooness.


*> ****************************************************************************
ENVIRONMENT DIVISION.


*> ****************************************************************************
DATA DIVISION.
	WORKING-STORAGE SECTION.
		77 Array-1d OCCURS 10 TIMES INDEXED BY 1d_Index USAGE COMP-1.

	  
*> ****************************************************************************
PROCEDURE DIVISION.
	DISPLAY "Yo".

	*> populate array
	PERFORM VARYING 1d_Index FROM 1 by 1 UNTIL 1d_Index > 10
		MOVE 1d_Index TO Array-1d(1d_Index)
	END-PERFORM.
	
	*> print array
	PERFORM VARYING 1d_Index FROM 1 by 1 UNTIL 1d_Index > 10
		DISPLAY Array-1d(1d_Index)
	END-PERFORM.
		
		
*> ****************************************************************************
*> ****************************************************************************
*> ****************************************************************************




