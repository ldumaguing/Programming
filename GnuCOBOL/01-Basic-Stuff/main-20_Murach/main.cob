*> *****************************************************************************
IDENTIFICATION DIVISION.
	PROGRAM-ID. Fooness.


*> *****************************************************************************
ENVIRONMENT DIVISION.
	INPUT-OUTPUT SECTION.
		FILE-CONTROL.
			SELECT student-records ASSIGN TO "Student-Records.dat"
				ORGANIZATION IS LINE SEQUENTIAL
				FILE STATUS IS WS-IN-STATUS.


*> *****************************************************************************
DATA DIVISION.
	FILE SECTION.
		FD  student-records.
			COPY "Student-Structure.cpy".

	WORKING-STORAGE SECTION.		
		01 WS-IN-STATUS PIC X(02).
		88 EOF-REACHED  VALUE "Y".
		

*> *****************************************************************************
PROCEDURE DIVISION.
	OPEN INPUT student-records
		IF WS-IN-STATUS NOT = "00"
			DISPLAY "Error opening input file: " WS-IN-STATUS
			STOP RUN
		END-IF

	PERFORM UNTIL EOF-REACHED
		READ student-records
			AT END
				SET EOF-REACHED TO TRUE
			NOT AT END
				DISPLAY SM-STUDENT-ID ": " SM-CLASS-STANDING " " SM-STUDENT-STATUS
				" " SM-STUDENT-NAME
		END-READ
	END-PERFORM

	CLOSE student-records

	STOP RUN.
	
	
*> *****************************************************************************
*> *****************************************************************************
*> *****************************************************************************




