      *AAAAbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb
       IDENTIFICATION DIVISION.
       PROGRAM-ID.  Fooness.


      * ****************************************************************
       ENVIRONMENT DIVISION.


      * ****************************************************************
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 WS-USER-NAME  PIC X(20) VALUE "Guest".
       01 WS-USER-ID    PIC 9(05).
       01 WS-STATUS-MSG PIC X(30) VALUE "Enter details and press Enter".

       SCREEN SECTION.
       01 MAIN-SCREEN.
       05 BLANK SCREEN.
       05 LINE 2 COL 10 VALUE "=== USER REGISTRATION ===".
       05 LINE 4 COL 10 VALUE "User ID (5 digits): ".
       05 LINE 4 COL 30 PIC 9(05) TO WS-USER-ID.
       05 LINE 5 COL 10 VALUE "Full Name         : ".
       05 LINE 5 COL 30 PIC X(20) USING WS-USER-NAME.
       05 LINE 7 COL 10 PIC X(30) FROM WS-STATUS-MSG.


      * ****************************************************************
       PROCEDURE DIVISION.
           DISPLAY MAIN-SCREEN.
           ACCEPT MAIN-SCREEN.

           MOVE "Registration saved!" TO WS-STATUS-MSG.
           DISPLAY MAIN-SCREEN.
           STOP RUN.

