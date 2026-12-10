*> ****************************************************************************
IDENTIFICATION DIVISION.
PROGRAM-ID. Fooness.


*> ****************************************************************************
ENVIRONMENT DIVISION.


*> ****************************************************************************
DATA DIVISION.
	WORKING-STORAGE SECTION.
		01 THE-MESSAGE PIC X(50).
		01 THE-NUMBER  PIC 9(2).
		01 A-SPACE     PIC X.

*> ****************************************************************************
PROCEDURE DIVISION.
	MOVE " " TO A-SPACE.
	MOVE 0 TO THE-NUMBER.

	MOVE "There once was a lady from Eiger,"       TO THE-MESSAGE.
	PERFORM ADD-NUMBER-AND-DISPLAY.

	MOVE "Who smiled and rode forth on a tiger."   TO THE-MESSAGE.
	PERFORM ADD-NUMBER-AND-DISPLAY.

	MOVE "They returned from the ride"             TO THE-MESSAGE.
	PERFORM ADD-NUMBER-AND-DISPLAY.

	MOVE "With the lady inside,"                   TO THE-MESSAGE.
	PERFORM ADD-NUMBER-AND-DISPLAY.

	MOVE "And the smile on the face of the tiger." TO THE-MESSAGE.
	PERFORM ADD-NUMBER-AND-DISPLAY.

	THE-END.
		STOP RUN.

	ADD-NUMBER-AND-DISPLAY.
		PERFORM ADD-THE-NUMBER.
		PERFORM DISPLAY-THE-MESSAGE.
	
	DISPLAY "yo".

	ADD-THE-NUMBER.
		ADD 1 TO THE-NUMBER.

	DISPLAY "be".

	DISPLAY-THE-MESSAGE.
		DISPLAY
			THE-NUMBER
			A-SPACE
			THE-MESSAGE.

	DISPLAY "see".



*> ****************************************************************************
*> ****************************************************************************
*> ****************************************************************************
*> be
*> 01 There once was a lady from Eiger,                 
*> see
*> yo
*> be
*> 02 Who smiled and rode forth on a tiger.             
*> see
*> yo
*> be
*> 03 They returned from the ride                       
*> see
*> yo
*> be
*> 04 With the lady inside,                             
*> see
*> yo
*> be
*> 05 And the smile on the face of the tiger.           
*> see
*> yo




