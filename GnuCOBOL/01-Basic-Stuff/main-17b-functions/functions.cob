*> ****************************************************************************
IDENTIFICATION DIVISION.
FUNCTION-ID. DEG2RAD.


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
PROCEDURE DIVISION USING fooDeg RETURNING fooRad.
	DISPLAY "Converting...".
	COMPUTE fooRad = (fooDeg * PI)/180.0.

	GOBACK.


END FUNCTION DEG2RAD.
*> ****************************************************************************
*> ****************************************************************************
*> ****************************************************************************
IDENTIFICATION DIVISION.
PROGRAM-ID. DEG2RADP.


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

	GOBACK.
	

END PROGRAM DEG2RADP.
