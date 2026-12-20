*> ****************************************************************************
IDENTIFICATION DIVISION.
	PROGRAM-ID.  tutorial4.


*> ****************************************************************************
ENVIRONMENT DIVISION.


*> ****************************************************************************
DATA DIVISION.


*> ****************************************************************************
PROCEDURE DIVISION.
	SubOne.
		DISPLAY "In Paragraph 1"
		PERFORM SubTwo
			DISPLAY "Returned to Paragraph 1".
		PERFORM 2 TIMES
			DISPLAY "Repeat".
		STOP RUN.

	SubThree.
		DISPLAY "In Paragraph 3".
			
	SubTwo.
		DISPLAY "In Paragraph 2".
		PERFORM SubThree.
		DISPLAY "Returned to Paragraph 2".


*> ****************************************************************************
*> ****************************************************************************
*> ****************************************************************************
*> In Paragraph 1
*> In Paragraph 2
*> In Paragraph 3
*> Returned to Paragraph 2
*> Returned to Paragraph 1
*> Repeat
*> Repeat

