*> ****************************************************************************
IDENTIFICATION DIVISION.
PROGRAM-ID. Fooness.


*> ****************************************************************************
ENVIRONMENT DIVISION.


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
	
	CALL 'DEG2RAD' USING DegreesAmt RadiansVar.
	
	DISPLAY "  rad: " RadiansVar.
	DISPLAY "  deg: " DegreesAmt.


END PROGRAM Fooness.
*> ****************************************************************************
*> ****************************************************************************
*> ****************************************************************************
*> ****************************************************************************
IDENTIFICATION DIVISION.
PROGRAM-ID. DEG2RAD.


*> ****************************************************************************
ENVIRONMENT DIVISION.
	CONFIGURATION SECTION.
		REPOSITORY.
			FUNCTION ALL INTRINSIC.


*> ****************************************************************************
DATA DIVISION.
	LINKAGE SECTION.
		77 fooDeg USAGE COMP-1.
		77 fooRad USAGE COMP-1.


*> ****************************************************************************
PROCEDURE DIVISION USING fooDeg fooRad.
	DISPLAY "Converting...".
	COMPUTE fooRad = (fooDeg * PI)/180.0.
	MOVE 45 TO fooDeg.

	GOBACK RETURNING fooRad.
	*> GOBACK RETURNING fooDeg. *> it also returns the Rad value.  Hmm...
	

END PROGRAM DEG2RAD.
*> ****************************************************************************
*> ****************************************************************************
*> ****************************************************************************
