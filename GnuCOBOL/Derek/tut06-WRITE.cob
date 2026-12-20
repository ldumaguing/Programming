*> ****************************************************************************
IDENTIFICATION DIVISION.
	PROGRAM-ID. tutorial6.


*> ****************************************************************************
ENVIRONMENT DIVISION.
	INPUT-OUTPUT SECTION.
		FILE-CONTROL.
			SELECT CustomerFile ASSIGN TO "Customer.dat".  *> touch Customer.dat


*> ****************************************************************************
DATA DIVISION.
	FILE SECTION.
		FD CustomerFile.
			01 CustomerData.
				02 IDNum PIC 9(8).
				02 CustName.
					03 FirstName PIC X(15).
					03 LastName  PIC X(15).
	
	WORKING-STORAGE SECTION.
		01 WSCustomer.
			02 WSIDNum PIC 9(5).
			02 WSCustName.
				03 WSFirstName PIC X(15).
				03 WSLastName  PIC X(15).


*> ****************************************************************************
PROCEDURE DIVISION.
	OPEN OUTPUT CustomerFile.
	MOVE 123 TO IDNum.
	MOVE 'Fish' TO FirstName.
	MOVE 'Monger' TO LastName.
	WRITE CustomerData.
	CLOSE CustomerFile.


*> ****************************************************************************
*> ****************************************************************************
*> ****************************************************************************
