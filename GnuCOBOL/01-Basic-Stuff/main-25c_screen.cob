      *AAAAbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb
       IDENTIFICATION DIVISION.
       PROGRAM-ID. FKEY-SCREEN.


      * ****************************************************************
       ENVIRONMENT DIVISION.
       CONFIGURATION SECTION.
       SPECIAL-NAMES.
           CRT STATUS IS WS-CRT-STATUS.


      * ****************************************************************
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 WS-CRT-STATUS PIC 9(04) VALUE 0.
       88 KEY-ENTER VALUE 0000.
       88 KEY-F3    VALUE 1003.
       88 KEY-F4    VALUE 1004.

       77 WS-SEARCH-TERM PIC X(25).
       77 WS-FEEDBACK    PIC X(40) VALUE SPACES.

       SCREEN SECTION.
       01 SEARCH-SCR.
       05 BLANK SCREEN.
       05 LINE 2  COL 5  VALUE "CUSTOMER LOOKUP".
       05 LINE 4  COL 5  VALUE "Search Name: ".
       05 LINE 4  COL 18 PIC X(25) USING WS-SEARCH-TERM.
       05 LINE 6  COL 5  PIC X(40) FROM WS-FEEDBACK FOREGROUND-COLOR 2.
       05 LINE 10 COL 5  VALUE "F4=Help   F3=Exit   Enter=Search"
       FOREGROUND-COLOR 3.

       01 HELP-SCR.
       05 BLANK SCREEN.
       05 LINE 2  COL 5  VALUE "***** Help *****".
       05 LINE 4  COL 5  VALUE "Search Name: ".
       05 LINE 4  COL 18 PIC X(25) USING WS-SEARCH-TERM.
       05 LINE 6  COL 5  PIC X(40) FROM WS-FEEDBACK FOREGROUND-COLOR 2.
       05 LINE 10 COL 5  VALUE "F4=Help   F3=Exit   Enter=Search"
       FOREGROUND-COLOR 3.


      * ****************************************************************
       PROCEDURE DIVISION.
           PERFORM UNTIL KEY-F3
           DISPLAY SEARCH-SCR
           ACCEPT SEARCH-SCR
           EVALUATE TRUE
           WHEN KEY-F4
           DISPLAY HELP-SCR
           ACCEPT HELP-SCR
           WHEN KEY-F3
           CONTINUE
           WHEN KEY-ENTER
           STRING "Searching for: " DELIMITED BY SIZE
           WS-SEARCH-TERM    DELIMITED BY SPACE
           INTO WS-FEEDBACK.

