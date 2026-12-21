*> ****************************************************************************
IDENTIFICATION DIVISION.
	PROGRAM-ID. tutorial10.


*> ****************************************************************************
ENVIRONMENT DIVISION.
	INPUT-OUTPUT SECTION.
		FILE-CONTROL.
			SELECT IMG_dat ASSIGN TO "IMG.dat"
				ORGANIZATION IS INDEXED
				ACCESS MODE IS RANDOM
				RECORD KEY IS IMGid.


*> ****************************************************************************
DATA DIVISION.
	FILE SECTION.
		FD IMG_dat.
			01 IMGdata.
				02 IMGid    PIC X(4).
				02 IMGname  PIC X(60).
				02 IMGflag1 PIC X(16).
	
	WORKING-STORAGE SECTION.
		01  WS-EOF PIC X VALUE "N".

		01  WS-ID    PIC X(4).
		01  WS-NAME  PIC X(60).
		01  WS-FLAG1 PIC X(16).

		01 Choice     PIC 9.
		01 StayOpen   PIC X VALUE 'Y'.
		01 UnitExists PIC X.


*> ****************************************************************************
PROCEDURE DIVISION.
	OPEN I-O IMG_dat.

	PERFORM UNTIL StayOpen = 'N'
		DISPLAY "*******************************************************"
		DISPLAY "UNIT RECORDS"
		DISPLAY "1 : Add"
		DISPLAY "2 : Delete"
		DISPLAY "3 : Update"
		DISPLAY "4 : Get"
		DISPLAY "0 : Quit"
		DISPLAY ": " WITH NO ADVANCING
		ACCEPT Choice
		EVALUATE Choice
			WHEN 1 PERFORM AddUnit
			WHEN 2 PERFORM DeleteUnit
			WHEN 3 PERFORM UpdateUnit
			WHEN 4 PERFORM GetUnit
			WHEN OTHER move 'N' TO StayOpen.

	CLOSE IMG_dat.
	STOP RUN.

	*> **************
	AddUnit.
		DISPLAY " ".
		DISPLAY "Enter ID: " WITH NO ADVANCING.
		ACCEPT IMGid.
		
		DISPLAY "Enter Name : "  WITH NO ADVANCING.
		ACCEPT IMGname.
		
		DISPLAY "Enter Flag1 : " WITH NO ADVANCING.
		ACCEPT IMGflag1.
		
		DISPLAY " ".

		WRITE IMGdata                                                     *> IMGdata to ADD
			INVALID KEY
				DISPLAY "-------------------------------------------------------"
				DISPLAY ">>>>> ID Taken <<<<<".
			
	*> **************
	DeleteUnit.
		DISPLAY "-------------------------------------------------------".
		DISPLAY "Enter Unit ID to Delete : " WITH NO ADVANCING.
		ACCEPT IMGid.

		DELETE IMG_dat                                                    *> IMG_dat to DELETE
			INVALID KEY DISPLAY "Key Doesn't Exist".

	*> **************
	UpdateUnit.
		MOVE 'Y' TO UnitExists.
		DISPLAY " ".
		DISPLAY "Enter ID to Update : " WITH NO ADVANCING.
		ACCEPT IMGid.

		READ IMG_dat
			INVALID KEY MOVE 'N' TO UnitExists.

		IF UnitExists = 'N'
			DISPLAY "Unit Doesn't Exist"
		ELSE
			DISPLAY "Enter the New Unit Name : " WITH NO ADVANCING
			ACCEPT IMGname
			DISPLAY "Enter the New Flag1 : " WITH NO ADVANCING
			ACCEPT IMGflag1.

		REWRITE IMGdata                                                   *> IMGdata to UPDATE
			INVALID KEY
				DISPLAY "-------------------------------------------------------"
				DISPLAY "Unit Not Updated".

	*> **************
	GetUnit.
		MOVE 'Y' TO UnitExists.
		DISPLAY "Enter Unit ID to Find : " WITH NO ADVANCING.
		ACCEPT IMGid.

		READ IMG_dat                                                      *> IMG_dat to GET
			INVALID KEY MOVE 'N' TO UnitExists.

		IF UnitExists = 'N'
			DISPLAY "-------------------------------------------------------"
			DISPLAY "Unit Doesn't Exist"
		ELSE
			DISPLAY "-------------------------------------------------------"
			DISPLAY "* ID   : " IMGid
			DISPLAY "* Unit : " IMGname
			DISPLAY "* flag1: " IMGflag1.


*> ****************************************************************************
*> ****************************************************************************
*> ****************************************************************************




