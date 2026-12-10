*> ****************************************************************************
IDENTIFICATION DIVISION.
PROGRAM-ID. Fooness.


*> ****************************************************************************
ENVIRONMENT DIVISION.


*> ****************************************************************************
DATA DIVISION.
	WORKING-STORAGE SECTION.
		01 FIRST-NUMBER  PIC 99.
		01 SECOND-NUMBER PIC 99.
		01 THE-RESULT    PIC 999.


*> ****************************************************************************
PROCEDURE DIVISION.
	MY-1ST-FISH-PARAGRAPH.
		DISPLAY "yo".

	My-2nd-fish-paragraph.
		DISPLAY "fish".

	OK-Serious-Now.
		DISPLAY "Enter the first number: " WITH NO ADVANCING.
		ACCEPT FIRST-NUMBER.
		
		DISPLAY "Enter the second number: " NO ADVANCING.
		ACCEPT SECOND-NUMBER.
		
		COMPUTE THE-RESULT = FIRST-NUMBER + SECOND-NUMBER.
		
		DISPLAY "The result is".
		DISPLAY THE-RESULT.

*> ****************************************************************************
*> ****************************************************************************
*> ****************************************************************************




