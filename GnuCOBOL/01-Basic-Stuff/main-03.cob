*> ****************************************************************************
IDENTIFICATION DIVISION.
PROGRAM-ID.    YoDude.


*> ****************************************************************************
ENVIRONMENT DIVISION.


*> ****************************************************************************
DATA DIVISION.
WORKING-STORAGE SECTION.
      01 Employee.
       03 Mailing-Address.
           05 House-Num     PIC ZZZZ9 VALUE 0.
           05 Street        PIC X(35).
           05 City          PIC X(15).
           05 State         PIC X(2).
           05 zip-code.
              07 zip-code-5 PIC 9(5)  VALUE 0.
              07 FILLER     PIC X(4).
       03 Full-Name.
           05 FName         PIC X(18).
           05 LName         PIC X(32).
           05 MName         PIC A.
       03 Pay-Info.
           05 HourlyRate    PIC 999V99.
       03 DOB.
           05 DOB-year      PIC 9999  VALUE 0.
           05               PIC X     VALUE "/".
           05 DOB-month     PIC 99    VALUE 0.
           05               PIC X     VALUE "/".
           05 DOB-day       PIC 99    VALUE 0.
       03 Is-Married        PIC X.
           88 married                 VALUE 'Y', 'y'.
           88 single                  VALUE 'N', 'n'.

      *> ********** Variable
      77 X1                 PIC 9999.
      77 X2                 PIC 9999  VALUE 69.
      77 A1                 PIC 9999  USAGE IS BINARY.

      *> ********** constant
      78 Pi                           VALUE 3.14159.
      01 MyBirthYear        CONSTANT  AS    1964.

*> ****************************************************************************
PROCEDURE DIVISION.
      DISPLAY "Hello World!".

      DISPLAY DOB.
      DISPLAY Employee.
           
      MOVE 1935              TO DOB-year.
      MOVE 4                 TO DOB-month.
      MOVE 7                 TO DOB-day.
      MOVE "Fish"            TO FName.
      MOVE 3.32              TO HourlyRate.
      MOVE "Monger"          TO LName.
      MOVE "C"               TO MName.
      MOVE 428               TO House-Num.
      MOVE "Chambers Street" TO Street.
      MOVE "New York"        TO City.
      MOVE "NY",             TO State.
      MOVE "10009"           TO zip-code-5.

      DISPLAY "===================".
      DISPLAY DOB.
      DISPLAY Employee.

      DISPLAY "===================".
      DISPLAY X2.

      MOVE 'y'               TO Is-Married.
      IF married THEN
       DISPLAY "Is married."
      ELSE
       DISPLAY "Is single.".

      MOVE 'N'               TO Is-Married.
      IF married THEN
       DISPLAY "Is married."
      ELSE
       DISPLAY "Is single.".

      DISPLAY "===================".
      DISPLAY Pi.
      DISPLAY MyBirthYear.



















