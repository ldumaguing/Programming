      *AAAAbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb
      * ****************************************************************
       IDENTIFICATION DIVISION.
       PROGRAM-ID.  Fooness.


      * ****************************************************************
       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT male-file ASSIGN TO "male.txt"
           ORGANIZATION IS LINE SEQUENTIAL
           FILE STATUS IS ws-file-status.

           SELECT female-file ASSIGN TO "female.txt"
           ORGANIZATION IS LINE SEQUENTIAL
           FILE STATUS IS ws-file-status-f.




      * ****************************************************************
       DATA DIVISION.
       FILE SECTION.
       FD male-file.
       01 male-record.
       05 male-name PIC X(20).

       FD female-file.
       01 female-record.
       05 female-name PIC X(20).

       WORKING-STORAGE SECTION.
       01 ws-printout      PIC X(20).
       01 ws-file-status   PIC X(02) VALUE SPACES.
       01 ws-file-status-f PIC X(02) VALUE SPACES.
       01 ws-eof-flag      PIC X(01) VALUE "N".

       88 eof-reached-m VALUE "Y".
       88 eof-reached-f VALUE "Y".


      * ****************************************************************
       PROCEDURE DIVISION.
      *
           OPEN INPUT female-file
           IF ws-file-status-f NOT = "00"
           DISPLAY "Error opening input file: " ws-file-status-f
           GOBACK.

           PERFORM UNTIL eof-reached-f
           READ female-file
           AT END
           SET eof-reached-f TO TRUE
           NOT AT END
           MOVE female-name TO ws-printout
           DISPLAY ws-printout.

           CLOSE female-file.
      *
           MOVE "N" TO ws-eof-flag.
           OPEN INPUT male-file
           IF ws-file-status NOT = "00"
           DISPLAY "Error opening input file: " ws-file-status
           GOBACK.

           PERFORM UNTIL eof-reached-m
           READ male-file
           AT END
           SET eof-reached-m TO TRUE
           NOT AT END
           MOVE male-name TO ws-printout
           DISPLAY ws-printout.

           CLOSE male-file.







