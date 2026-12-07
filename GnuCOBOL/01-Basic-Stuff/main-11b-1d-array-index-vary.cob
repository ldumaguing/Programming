*> ****************************************************************************
IDENTIFICATION DIVISION.
PROGRAM-ID. Fooness.


*> ****************************************************************************
ENVIRONMENT DIVISION.


*> ****************************************************************************
DATA DIVISION.
	WORKING-STORAGE SECTION.
		77 Array-1d OCCURS 10 TIMES
			INDEXED BY 1d_Index USAGE COMP-1.

		77 ASize         PIC 99 VALUE 0.
		77 Array-1d-vary OCCURS 1 TO 99 TIMES
			DEPENDING ON ASize
			INDEXED BY 1d_Index_vary USAGE COMP-1.

	  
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

	DISPLAY "********** Varying array size **********".
	DISPLAY "Length of array: " NO ADVANCING.
	ACCEPT ASize.

	*> populate array
	PERFORM VARYING 1d_Index_vary FROM 1 by 1 UNTIL 1d_Index_vary > ASize
		MOVE 1d_Index_vary TO Array-1d-vary(1d_Index_vary)
	END-PERFORM.
	
	*> print array
	PERFORM VARYING 1d_Index_vary FROM 1 by 1 UNTIL 1d_Index_vary > ASize
		DISPLAY Array-1d-vary(1d_Index_vary)
	END-PERFORM.

		
*> ****************************************************************************
*> ****************************************************************************
*> ****************************************************************************




