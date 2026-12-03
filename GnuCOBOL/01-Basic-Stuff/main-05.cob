*> ****************************************************************************
IDENTIFICATION DIVISION.
PROGRAM-ID. BINARY-DEMO.


*> ****************************************************************************
ENVIRONMENT DIVISION.


*> ****************************************************************************
DATA DIVISION.
WORKING-STORAGE SECTION.
	77 A1 PIC 99 VALUE        5.
	77 B1 PIC 99 BINARY VALUE 5.


*> ****************************************************************************
PROCEDURE DIVISION.
	DISPLAY "Byte size of A1: " LENGTH OF A1.
	DISPLAY "Byte size of B1: " LENGTH OF B1.

*> ****************************************************************************
*> Byte size of A1: 2
*> Byte size of B1: 1




