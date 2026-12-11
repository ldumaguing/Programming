*> ****************************************************************************
IDENTIFICATION DIVISION.
PROGRAM-ID. Fooness.


*> ****************************************************************************
ENVIRONMENT DIVISION.
	CONFIGURATION SECTION.
		REPOSITORY.
			FUNCTION DEG2RAD.


*> ****************************************************************************
DATA DIVISION.
	WORKING-STORAGE SECTION.
		77 COMP1_VAR1   USAGE COMP-1 VALUE 0.
		77 displayFract PIC Z(3)9.9(4).
		
		77 RadiansVar USAGE COMP-1.
		77 DegreesAmt USAGE COMP-1.


*> ****************************************************************************
PROCEDURE DIVISION.
	MOVE 90 TO DegreesAmt.
	DISPLAY "deg: " DegreesAmt.
	DISPLAY "Rad: " RadiansVar.
	
	COMPUTE RadiansVar = DEG2RAD(DegreesAmt).
	
	DISPLAY "  rad: " RadiansVar.
	DISPLAY "  deg: " DegreesAmt.


END PROGRAM Fooness.
*> ****************************************************************************
*> ****************************************************************************
*> ****************************************************************************

