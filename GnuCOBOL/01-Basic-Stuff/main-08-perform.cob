*> ****************************************************************************
IDENTIFICATION DIVISION.
PROGRAM-ID. Fooness.


*> ****************************************************************************
ENVIRONMENT DIVISION.


*> ****************************************************************************
DATA DIVISION.


*> ****************************************************************************
PROCEDURE DIVISION.
	*> "function" calling. LOL.
	DISPLAY "Today's message is:".
	PERFORM SAY-HELLO 5 TIMES.

	DISPLAY "1) ending...".
	STOP RUN.

	*> **********
	SAY-HELLO.
		DISPLAY "2) Hello world".

	SAY-GOODBYE.
		DISPLAY "3) Good bye".


*> ****************************************************************************
*> ****************************************************************************
*> ****************************************************************************
*> Today's message is:
*> 2) Hello world
*> 2) Hello world
*> 2) Hello world
*> 2) Hello world
*> 2) Hello world
*> 1) ending...




