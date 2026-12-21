IDENTIFICATION DIVISION.
PROGRAM-ID. PARSE-CSV.


*> *****************************************************************************
ENVIRONMENT DIVISION.
	INPUT-OUTPUT SECTION.
	FILE-CONTROL.
		SELECT CSV-FILE ASSIGN TO "IMG.csv"
			ORGANIZATION IS LINE SEQUENTIAL.


*> *****************************************************************************
DATA DIVISION.
	FILE SECTION.
		FD CSV-FILE.
			01 CSV-RECORD PIC X(256).
	
	WORKING-STORAGE SECTION.
		01  WS-EOF                  PIC X VALUE "N".
		
		01  WS-ID-TXT               PIC X(4).
		01  WS-NAME                 PIC X(60).
		01  WS-AMOUNT-TXT           PIC X(4).
		
		01  WS-ID                   PIC 9(5).
		01  WS-AMOUNT               PIC 9(7)V99.


*> *****************************************************************************
PROCEDURE DIVISION.
	OPEN INPUT CSV-FILE.
	PERFORM UNTIL WS-EOF = "Y"
		READ CSV-FILE
			AT END
					MOVE "Y" TO WS-EOF
			NOT AT END
					PERFORM PARSE-LINE.

	CLOSE CSV-FILE

	STOP RUN.

	*> **************
	PARSE-LINE.
		INITIALIZE WS-ID-TXT WS-NAME WS-AMOUNT-TXT.
		UNSTRING CSV-RECORD DELIMITED BY ","
			INTO WS-ID-TXT
					WS-NAME
					WS-AMOUNT-TXT
			ON OVERFLOW
					DISPLAY "Warning: Extra columns or truncation on line".
	
		*> MOVE FUNCTION NUMVAL(WS-ID-TXT) TO WS-ID
		*> MOVE FUNCTION NUMVAL(WS-AMOUNT-TXT) TO WS-AMOUNT
	
		DISPLAY WS-ID-TXT " | " FUNCTION TRIM(WS-NAME)
					" | " WS-AMOUNT-TXT.

