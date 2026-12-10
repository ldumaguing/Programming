*> ****************************************************************************
IDENTIFICATION DIVISION.
PROGRAM-ID. Fooness.


*> ****************************************************************************
ENVIRONMENT DIVISION.


*> ****************************************************************************
DATA DIVISION.
WORKING-STORAGE SECTION.
	01  WS-NAME         PIC X(20) VALUE SPACES.
	01  WS-AGE          PIC 9(3)  VALUE ZEROS.

	SCREEN SECTION.
		01  ENTRY-FORM.
			05  BLANK SCREEN.
			05  LINE 2 COL 2 VALUE "User Registration".
			05  LINE 4 COL 2 VALUE "Name: ".
			05  LINE 4 COL 8 PIC X(20) USING WS-NAME.
			05  LINE 5 COL 2 VALUE "Age : ".
			05  LINE 5 COL 8 PIC 9(3)  USING WS-AGE.


*> ****************************************************************************
PROCEDURE DIVISION.
	DISPLAY ENTRY-FORM.
	ACCEPT  ENTRY-FORM.

	DISPLAY "Saved: "
		WS-NAME
		" ("
		WS-AGE
		")".

	STOP RUN.


*> ****************************************************************************
*> ****************************************************************************
*> ****************************************************************************
