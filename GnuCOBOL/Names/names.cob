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
           FILE STATUS IS ws-file-status.

           SELECT surname-file ASSIGN TO "surname.txt"
           ORGANIZATION IS LINE SEQUENTIAL
           FILE STATUS IS ws-file-status.

           SELECT out-file ASSIGN TO "NAME.DAT"
           ORGANIZATION IS LINE SEQUENTIAL
           FILE STATUS IS WS-OUT-STATUS.


      * ****************************************************************
       DATA DIVISION.
       FILE SECTION.
       FD male-file.
       01 male-record.
       05 male-name PIC X(20).

       FD female-file.
       01 female-record.
       05 female-name PIC X(20).

       FD surname-file.
       01 surname-record.
       05 surname-name PIC X(20).

       FD out-file.
       01 out-record.
       05 out-id     PIC 9(6).
       05 out-gender PIC X.
       05 out-name   PIC X(20).

       WORKING-STORAGE SECTION.
       77 ws-printout    PIC X(20).
       77 ws-file-status PIC X(02) VALUE SPACES.
       77 ws-eof-flag    PIC X(01) VALUE "N".
       77 ws-out-status  PIC X(02).
       77 ws-counter4id  PIC 9(6) VALUE 0.

       01 ws-eof-reach PIC X.
       88 eof-reached    VALUE "a".
       88 eof-still-more VALUE "b".


      * ****************************************************************
       PROCEDURE DIVISION.
           SET eof-still-more TO TRUE.
      * ----------
           OPEN OUTPUT out-file
           IF ws-out-status NOT = "00"
           DISPLAY "Error opening output file: " ws-out-status
           CLOSE out-file
           GOBACK.
      *
           OPEN INPUT female-file                                       * female
           IF ws-file-status NOT = "00"
           DISPLAY "Error opening input file: " ws-file-status
           GOBACK.

           PERFORM UNTIL eof-reached
           COMPUTE ws-counter4id = ws-counter4id + 1
           READ female-file
           AT END
           SET eof-reached TO TRUE
           NOT AT END
           MOVE female-name   TO ws-printout
           MOVE female-name   TO out-name
           MOVE ws-counter4id TO out-id
           MOVE "F"           TO out-gender
           WRITE out-record.

           CLOSE female-file.
      *
           SET eof-still-more TO TRUE.
           MOVE SPACES TO ws-out-status.
      * ----------
           OPEN INPUT male-file                                         * male
           IF ws-file-status NOT = "00"
           DISPLAY "Error opening input file: " ws-file-status
           GOBACK.

           PERFORM UNTIL eof-reached
           COMPUTE ws-counter4id = ws-counter4id + 1
           READ male-file
           AT END
           SET eof-reached TO TRUE
           NOT AT END
           MOVE male-name     TO ws-printout
           MOVE male-name     TO out-name
           MOVE ws-counter4id TO out-id
           MOVE "M"           TO out-gender
           WRITE out-record.

           CLOSE male-file.
      *
           SET eof-still-more TO TRUE.
           MOVE SPACES TO ws-out-status.
      * ----------
           OPEN INPUT surname-file                                      * surname
           IF ws-file-status NOT = "00"
           DISPLAY "Error opening input file: " ws-file-status
           GOBACK.

           PERFORM UNTIL eof-reached
           COMPUTE ws-counter4id = ws-counter4id + 1
           READ surname-file
           AT END
           SET eof-reached TO TRUE
           NOT AT END
           MOVE surname-name  TO ws-printout
           MOVE surname-name  TO out-name
           MOVE ws-counter4id TO out-id
           MOVE "-"           TO out-gender
           WRITE out-record.

           CLOSE surname-file.

           CLOSE out-file.

