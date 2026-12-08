*> ****************************************************************************
IDENTIFICATION DIVISION.
PROGRAM-ID. Fooness.


*> ****************************************************************************
ENVIRONMENT DIVISION.


*> ****************************************************************************
DATA DIVISION.
	WORKING-STORAGE SECTION.
		01 Array-2d.
			03 Array-Row OCCURS 10 TIMES INDEXED BY Row-Index.
				05 Array-Col OCCURS 10 TIMES INDEXED BY Cols-Index
					PIC 9(2).


*> ****************************************************************************
PROCEDURE DIVISION.
	MOVE 65 TO Array-Col(5, 5).
	MOVE 66 TO Array-Col(6, 6).
	DISPLAY Array-Col(5, 5).
	DISPLAY Array-Col(6, 6).
	DISPLAY Array-Row(5).
	DISPLAY Array-Row(6).
	DISPLAY Array-Row(1).
	
	DISPLAY "*********".
	MOVE "\\" TO Array-Col(1, 5).
	MOVE "//" TO Array-Col(1, 6).
	DISPLAY Array-Col(5, 5).
	DISPLAY Array-Col(6, 6).
	DISPLAY Array-Row(5).
	DISPLAY Array-Row(6).
	DISPLAY Array-Row(1).
	

*> ****************************************************************************
*> ****************************************************************************
*> ****************************************************************************
*> 65
*> 66
*> 00000000650000000000
*> 00000000006600000000
*> 00000000000000000000
*> *********
*> 65
*> 66
*> 00000000650000000000
*> 00000000006600000000
*> 00000000\\//00000000



