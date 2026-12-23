IDENTIFICATION DIVISION.
PROGRAM-ID. PARSE-CSV.


*> *****************************************************************************
ENVIRONMENT DIVISION.
	INPUT-OUTPUT SECTION.
		FILE-CONTROL.
			SELECT CSV-FILE ASSIGN TO "IMG.csv"
				ORGANIZATION IS LINE SEQUENTIAL.
				
			SELECT IMGcsv ASSIGN TO "IMG.dat"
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
				02 IMGid      PIC X(4).
				02 IMGname    PIC X(60).
				02 IMGflag1   PIC 9(10).
				02 IMGapf_val PIC S9(10).
				02 IMGapf_rng
				02 IMGhef_val
				02 IMGhef_rng
				02 IMGmf_val
				02 IMGcaf_val
				02 IMGflag2
				02 IMGarmor_val
				02 IMGflag3
				02 IMGability1
				02 IMGability2
				02 IMGapf2_val
				02 IMGapf2_rng
				02 IMGhef2_val
				02 IMGhef2_rng
				02 IMGURPapf_val
				02 IMGURPhef_val
				02 IMGability3

	WORKING-STORAGE SECTION.
		01 WS-EOF PIC X VALUE "N".
		
		01 WS-id      PIC X(4).
		01 WS-name    PIC X(55).
		01 WS-flag1   PIC 9(10).
		01 WS-apf_val PIC S9(10).
		01 WS-apf_rng
		01 WS-hef_val
		01 WS-hef_rng
		01 WS-mf_val
		01 WS-caf_val
		01 WS-flag2
		01 WS-armor_val
		01 WS-flag3
		01 WS-ability1
		01 WS-ability2
		01 WS-apf2_val
		01 WS-apf2_rng
		01 WS-hef2_val
		01 WS-hef2_rng
		01 WS-URPapf_val
		01 WS-URPhef_val
		01 WS-ability3
		
		
		
		
		
		
		
		
		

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
		INITIALIZE
			WS-id
			WS-name
			WS-flag1
			WS-apf_val
			.
		UNSTRING CSV-RECORD DELIMITED BY "," INTO
			WS-id
			WS-name
			WS-flag1
			WS-apf_val
			*> ON OVERFLOW DISPLAY "*** Extra columns or truncation on line".
			.

		*> MOVE FUNCTION NUMVAL(WS-ID-TXT) TO WS-ID
		*> MOVE FUNCTION NUMVAL(WS-AMOUNT-TXT) TO WS-AMOUNT
		MOVE WS-id                  TO IMGid.
		MOVE FUNCTION TRIM(WS-name) TO IMGname.
		MOVE WS-flag1               TO IMGflag1.
		MOVE WS-apf_val             TO IMGapf_val.
		
		DISPLAY IMGid IMGname IMGflag1 IMGapf_val.
		
		*> WRITE IMGdata
		*> 	INVALID KEY DISPLAY "ID Taken".

		*> DISPLAY WS-ID-TXT " | " FUNCTION TRIM(WS-NAME)
		*>			" | " WS-AMOUNT-TXT.

