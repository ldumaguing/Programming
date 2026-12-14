*> *****************************************************************************
IDENTIFICATION DIVISION.
	PROGRAM-ID. FILE-IO-DEMO.


*> *****************************************************************************
ENVIRONMENT DIVISION.
	INPUT-OUTPUT SECTION.
		FILE-CONTROL.
			SELECT IN-FILE ASSIGN TO "input.txt"
				ORGANIZATION IS LINE SEQUENTIAL
				FILE STATUS IS WS-IN-STATUS.

			SELECT OUT-FILE ASSIGN TO "output.txt"
				ORGANIZATION IS LINE SEQUENTIAL
				FILE STATUS IS WS-OUT-STATUS.


*> *****************************************************************************
DATA DIVISION.
	FILE SECTION.
		FD  IN-FILE.
			01  IN-RECORD.
				05 IN-ID            PIC X(05).
				05 IN-NAME          PIC X(20).

		FD  OUT-FILE.
			01  OUT-RECORD.
				05 OUT-ID           PIC X(05).
				05 FILLER           PIC X(03) VALUE " - ".
				05 OUT-NAME         PIC X(20).

WORKING-STORAGE SECTION.
	01  WS-IN-STATUS        PIC X(02).
	01  WS-OUT-STATUS       PIC X(02).
	01  WS-EOF-FLAG         PIC X(01) VALUE "N".

	88 EOF-REACHED      VALUE "Y".


*> *****************************************************************************
*> Create a file, input.txt, with several texts before executing this program.
*> After execution, a file, output.txt, will be created containing texts from
*> input.txt appended a string, " - ".
*>
PROCEDURE DIVISION.
	OPEN INPUT IN-FILE
		IF WS-IN-STATUS NOT = "00"
			DISPLAY "Error opening input file: " WS-IN-STATUS
			STOP RUN
		END-IF

	OPEN OUTPUT OUT-FILE
		IF WS-OUT-STATUS NOT = "00"
			DISPLAY "Error opening output file: " WS-OUT-STATUS
			CLOSE IN-FILE
			STOP RUN
		END-IF

	PERFORM UNTIL EOF-REACHED
		READ IN-FILE
			AT END
				SET EOF-REACHED TO TRUE
			NOT AT END
				INITIALIZE OUT-RECORD
				MOVE IN-ID   TO OUT-ID
				MOVE " - "   TO OUT-RECORD(6:3)
				MOVE IN-NAME TO OUT-NAME
				WRITE OUT-RECORD
		END-READ
	END-PERFORM

	CLOSE IN-FILE OUT-FILE

	STOP RUN.

