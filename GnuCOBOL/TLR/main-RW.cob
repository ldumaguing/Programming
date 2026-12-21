IDENTIFICATION DIVISION.
PROGRAM-ID. PARSE-CSV.


*> *****************************************************************************
ENVIRONMENT DIVISION.
	INPUT-OUTPUT SECTION.
		FILE-CONTROL.
			SELECT CSV-FILE ASSIGN TO "IMG.csv"
				ORGANIZATION IS LINE SEQUENTIAL.
				
			SELECT IMGcsv ASSIGN TO "IMG.dat" *> touch IMG.txt
				ORGANIZATION IS INDEXED
				ACCESS MODE IS RANDOM
				RECORD KEY IS IMGid.


*> *****************************************************************************
DATA DIVISION.
	FILE SECTION.
		FD CSV-FILE.
			01 CSV-RECORD PIC X(256).
	
		FD IMGcsv.
			01 IMGdata.
				02 IMGid    PIC X(4).
				02 IMGname  PIC X(60).
				02 IMGflag1 PIC X(16).

	WORKING-STORAGE SECTION.
		01  WS-EOF                  PIC X VALUE "N".
		
		01  WS-ID-TXT               PIC X(4).
		01  WS-NAME                 PIC X(60).
		01  WS-AMOUNT-TXT           PIC X(16).
		
		01  WS-ID                   PIC 9(5).
		01  WS-AMOUNT               PIC 9(7)V99.


*> *****************************************************************************
PROCEDURE DIVISION.
	OPEN INPUT CSV-FILE.
	OPEN I-O IMGcsv.

	PERFORM UNTIL WS-EOF = "Y"
		READ CSV-FILE
			AT END
					MOVE "Y" TO WS-EOF
			NOT AT END
					PERFORM PARSE-LINE.

	CLOSE CSV-FILE IMGcsv.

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
		MOVE WS-ID-TXT              TO IMGid.
		MOVE FUNCTION TRIM(WS-NAME) TO IMGname.
		MOVE WS-AMOUNT-TXT          TO IMGflag1.
		DISPLAY IMGid IMGname IMGflag1.
		
		WRITE IMGdata
			INVALID KEY DISPLAY "ID Taken".

		*> DISPLAY WS-ID-TXT " | " FUNCTION TRIM(WS-NAME)
		*>			" | " WS-AMOUNT-TXT.

