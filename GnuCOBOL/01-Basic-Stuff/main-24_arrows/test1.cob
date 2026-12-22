       IDENTIFICATION DIVISION.
       PROGRAM-ID. ARROW-TEST.

       ENVIRONMENT DIVISION.
       CONFIGURATION SECTION.
       SPECIAL-NAMES.
           CRT STATUS IS WS-CRT-STATUS.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01  WS-CRT-STATUS         PIC 9(4).
           88  KEY-ENTER         VALUE 0000.
           88  KEY-UP            VALUE 2003.
           88  KEY-DOWN          VALUE 2004.
           88  KEY-LEFT          VALUE 2009.
           88  KEY-RIGHT         VALUE 2010.
           88  KEY-ESC           VALUE 2005.

       01  WS-DUMMY              PIC X VALUE SPACE.

       PROCEDURE DIVISION.
       MAIN-LOOP.
           DISPLAY "Press an arrow key (ESC to quit):" AT 0505.
           
           PERFORM UNTIL KEY-ESC
               ACCEPT WS-DUMMY AT 0605 WITH AUTO-SKIP
               
               EVALUATE TRUE
                   WHEN KEY-UP
                       DISPLAY "Up Arrow pressed   " AT 0805
                   WHEN KEY-DOWN
                       DISPLAY "Down Arrow pressed " AT 0805
                   WHEN KEY-LEFT
                       DISPLAY "Left Arrow pressed " AT 0805
                   WHEN KEY-RIGHT
                       DISPLAY "Right Arrow pressed" AT 0805
                   WHEN KEY-ENTER
                       DISPLAY "Enter pressed      " AT 0805
               END-EVALUATE
           END-PERFORM.

           STOP RUN.
