IDENTIFICATION DIVISION.
PROGRAM-ID. ARROW-KEYS-DEMO.


*> *****************************************************************************
ENVIRONMENT DIVISION.
	CONFIGURATION SECTION.
		SPECIAL-NAMES.
			CRT STATUS IS WS-CRT-STATUS.


*> *****************************************************************************
DATA DIVISION.
	WORKING-STORAGE SECTION.
		COPY "screenio.cpy".
	
		01 WS-CRT-STATUS PIC 9(4)  VALUE 0.
		01 WS-DUMMY      PIC X     VALUE SPACE.
		01 WS-LAST-KEY   PIC X(20) VALUE "None".


*> *****************************************************************************
PROCEDURE DIVISION.
	SET ENVIRONMENT "COB_SCREEN_EXCEPTIONS" TO "Y"
	SET ENVIRONMENT "COB_SCREEN_ESC"        TO "Y"
	
	PERFORM UNTIL WS-CRT-STATUS = COB-SCR-ESC
		DISPLAY "Use Arrow Keys (ESC to exit)" AT 0205
		DISPLAY "Last Key: " AT 0405
		DISPLAY WS-LAST-KEY  AT 0415
	
		*> ACCEPT WS-DUMMY AT 0101 WITH AUTO-SKIP   *> doesn't work with -std=ibm
		ACCEPT WS-DUMMY AT 0101 WITH AUTO
	
		EVALUATE WS-CRT-STATUS
			WHEN COB-SCR-KEY-UP
				MOVE "Up Arrow (2003)"    TO WS-LAST-KEY
			WHEN COB-SCR-KEY-DOWN
				MOVE "Down Arrow (2004)"  TO WS-LAST-KEY
			WHEN COB-SCR-KEY-LEFT
				MOVE "Left Arrow (2009)"  TO WS-LAST-KEY
			WHEN COB-SCR-KEY-RIGHT
				MOVE "Right Arrow (2010)" TO WS-LAST-KEY
			WHEN COB-SCR-ESC
				MOVE "Escape (2005)"      TO WS-LAST-KEY
			WHEN COB-SCR-F3
				MOVE "F3"                 TO WS-LAST-KEY
			WHEN OTHER
				MOVE "Other Key"          TO WS-LAST-KEY.
