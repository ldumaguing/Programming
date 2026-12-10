*> ****************************************************************************
IDENTIFICATION DIVISION.
PROGRAM-ID. Fooness.


*> ****************************************************************************
ENVIRONMENT DIVISION.


*> ****************************************************************************
DATA DIVISION.
	WORKING-STORAGE SECTION.
		01 THE-MESSAGE  PIC X(50).
		01 THE-NUMBER   PIC 9(2).
		01 A-SPACE      PIC X.
		01 LONG-MESSAGE PIC X(80) VALUE "This is an incredibly long m" &
			"essage that will take more than one line to define".

*> ****************************************************************************
PROCEDURE DIVISION.
	*> Set up and display line 1
	MOVE 1 TO THE-NUMBER.
	MOVE "Jack be nimble," TO THE-MESSAGE.
	DISPLAY THE-NUMBER A-SPACE THE-MESSAGE.

	*> Set up and Display line 2
	ADD 1 TO THE-NUMBER.
	MOVE "Jack be quick," TO THE-MESSAGE.
	DISPLAY THE-NUMBER A-SPACE THE-MESSAGE.

	*> Set up and display line 3
	ADD 1 TO THE-NUMBER.
	MOVE "Jack jump over the candlestick." TO THE-MESSAGE.
	DISPLAY
		THE-NUMBER
		A-SPACE
		THE-MESSAGE.
		
	*> Long string
	DISPLAY LONG-MESSAGE.

	PROGRAM-DONE.
		STOP RUN.


*> ****************************************************************************
*> ****************************************************************************
*> ****************************************************************************




