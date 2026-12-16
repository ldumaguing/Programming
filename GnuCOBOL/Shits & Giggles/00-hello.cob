IDENTIFICATION DIVISION.
PROGRAM-ID.     Hello_World.


*> *****************************************************************************
DATA DIVISION.
	WORKING-STORAGE SECTION.
		01 greeting PIC X(20).


*> *****************************************************************************
PROCEDURE DIVISION.
	MOVE "Hello World!" TO greeting.
	DISPLAY greeting.

