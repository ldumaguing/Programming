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

		*> Array of struct
		01 StructArray OCCURS 10 TIMES INDEXED BY SA-Index.
			03 FullName PIC X(40).
			03 Age      PIC 999.
			03 Height   USAGE COMP-1.
	  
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

	DISPLAY "********** Array of struct **********".
	MOVE "Ayeka Jurai" TO FullName IN StructArray(1).
	MOVE 32            TO Age IN StructArray(1).
	MOVE 180.3         TO Height IN StructArray(1).
	DISPLAY StructArray(1).
	DISPLAY Height IN StructArray(1).
	DISPLAY FullName(1) "," Age(1) "," Height(1).
		
*> ****************************************************************************
*> ****************************************************************************
*> ****************************************************************************
*> Yo
*> 1
*> 2
*> 3
*> 4
*> 5
*> 6
*> 7
*> 8
*> 9
*> 10
*> ********** Varying array size **********
*> Length of array: 2
*> 1
*> 2
*> ********** Array of struct **********
*> Ayeka Jurai                             032�L4C
*> 180.3
*> Ayeka Jurai                             ,032,180.3




