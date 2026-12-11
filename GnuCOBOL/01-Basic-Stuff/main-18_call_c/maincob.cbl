IDENTIFICATION DIVISION.
PROGRAM-ID. maincob.


DATA DIVISION.
WORKING-STORAGE SECTION.
	01 Arg1 PIC X(7).
	01 Arg2 PIC X(7).
	01 Arg3 USAGE BINARY-LONG.

PROCEDURE DIVISION.
	DISPLAY 'Starting maincob'.
	MOVE Z'Arg1' TO   Arg1.
	MOVE Z'Arg2' TO   Arg2.
	MOVE 123456789 TO Arg3.

	CALL 'subc'
		USING BY CONTENT     Arg1,
				BY REFERENCE Arg2,
				BY REFERENCE Arg3.

	DISPLAY 'Back'.
	DISPLAY 'Arg1='           Arg1.
	DISPLAY 'Arg2='           Arg2.
	DISPLAY 'Arg3='           Arg3.
	DISPLAY 'Returned value=' RETURN-CODE.


*> *****************************************************************************
*> *****************************************************************************
*> *****************************************************************************
*> Starting maincob
*> Starting subc
*> Arg1=Arg1
*> Arg2=Arg2
*> Arg3=123456789
*> Back
*> Arg1=Arg1  
*> Arg2=Yrg2  
*> Arg3=+0987654321
*> Returned value=+000000069
