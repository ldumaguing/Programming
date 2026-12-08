*> ****************************************************************************
IDENTIFICATION DIVISION.
PROGRAM-ID. Fooness.


*> ****************************************************************************
ENVIRONMENT DIVISION.


*> ****************************************************************************
DATA DIVISION.
	WORKING-STORAGE SECTION.
		01 Array-3d.
			03 Array-Row OCCURS 6 TIMES INDEXED BY Row-Index.
				05 Array-Col OCCURS 6 TIMES INDEXED BY Col-Index.
					07 Array-Foo OCCURS 6 TIMES INDEXED BY Foo-Index
						PIC 9.


*> ****************************************************************************
PROCEDURE DIVISION.
	MOVE 1 TO Array-Foo(1, 2, 3).
	MOVE 2 TO Array-Foo(2, 3, 4).
	MOVE 3 TO Array-Foo(3, 4, 5).
	MOVE 4 TO Array-Foo(4, 5, 6).
	DISPLAY Array-3d.
	

*> ****************************************************************************
*> ****************************************************************************
*> ****************************************************************************

