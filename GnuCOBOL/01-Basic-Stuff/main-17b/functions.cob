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
