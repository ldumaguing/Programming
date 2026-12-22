*> ****************************************************************************
IDENTIFICATION DIVISION.
PROGRAM-ID. Fooness.


*> ****************************************************************************
ENVIRONMENT DIVISION.


*> ****************************************************************************
DATA DIVISION.
	WORKING-STORAGE SECTION.
		01  WS-USER-DATA.
			05  WS-USERNAME     PIC X(16) VALUE SPACES.
			05  WS-AGE          PIC 99    VALUE ZERO.
			05  WS-CONFIRM      PIC X     VALUE "N".

	SCREEN SECTION.
		01  USER-ENTRY-SCREEN
			BLANK SCREEN. *> puts SUMMARY-SCREEN on the bottom after "Y".
			03  LINE 2 COL 10 VALUE "=== USER REGISTRATION ===".
			03  LINE 4 COL 10 VALUE "Username :".
			03  LINE 4 COL 22 PIC X(16) USING WS-USERNAME REQUIRED.
			03  LINE 5 COL 10 VALUE "Age      :".
			03  LINE 5 COL 22 PIC 99 USING WS-AGE.
			03  LINE 7 COL 10 VALUE "Save (Y/N)?".
			03  LINE 7 COL 22 PIC X USING WS-CONFIRM AUTO.
			
		01  SUMMARY-SCREEN.
			05  LINE 19 COL 10 VALUE "Saved user:".
			05  LINE 19 COL 22 PIC X(16) FROM WS-USERNAME.
			05  LINE 19 COL 40 VALUE "Age:".
			05  LINE 19 COL 45 PIC Z9 FROM WS-AGE.
			
			
*> ****************************************************************************
PROCEDURE DIVISION.
	MOVE "Y" TO WS-CONFIRM.
	PERFORM UNTIL WS-CONFIRM = "N" OR WS-CONFIRM = "n"
		DISPLAY USER-ENTRY-SCREEN
		ACCEPT  USER-ENTRY-SCREEN
	END-PERFORM.

	DISPLAY SUMMARY-SCREEN.


*> ****************************************************************************
*> ****************************************************************************
*> ****************************************************************************




