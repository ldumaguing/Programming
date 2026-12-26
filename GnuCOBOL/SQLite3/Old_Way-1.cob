      * Tectonics : Install the SQLite3 library (sqlite.org), if required.
      *             prompt$ cobc -std=ibm -x -fdebugging-line Old_Way-1.cob
      *          or prompt$ cobc -std=ibm -x Old_Way-1.cob
      *             prompt$ export COB_PRE_LOAD=CobolSQLite3
      *             prompt$ COB_PRE_LOAD=CobolSQLite3 ./Old_Way-1

      *AAAAbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb
       IDENTIFICATION DIVISION.
       PROGRAM-ID.  Old_Way-1.


      * ****************************************************************
       ENVIRONMENT DIVISION.
       CONFIGURATION SECTION.
       REPOSITORY.
       COPY "SQLite3-CSR.cpy".
       FUNCTION ALL INTRINSIC.


      * ****************************************************************
       DATA DIVISION.
       WORKING-STORAGE SECTION.
        COPY "SQLite3-WS.cpy".
        
        77 database-name PIC X(080) VALUE "./test.sdb".

        01 sql-statements.
        05 create-table-foo PIC X(128) VALUE "create table foo (foo_inte
      - "ger int, foo_real real, foo_text text);".
        05 insert-into-foo  PIC X(128) VALUE "insert into foo (foo_integ
      - "er, foo_real, foo_text) VALUEs (?, ?, ?);".
        05 select-from-foo  PIC X(128) VALUE "select * from foo;".

        77 row-buffer PIC X(128).

        01 foo-heading-1.
        05 PIC X(001) VALUE SPACES.
        05 PIC X(007) VALUE "integer".
        05 PIC X(003) VALUE SPACES.
        05 PIC X(007) VALUE "real".
        05 PIC X(003) VALUE SPACES.
        05 PIC X(059) VALUE "Text".

        01 foo-heading-2.
        05 PIC X(001) VALUE SPACES.
        05 PIC X(007) VALUE ALL "-".
        05 PIC X(003) VALUE SPACES.
        05 PIC X(007) VALUE ALL "-".
        05 PIC X(003) VALUE SPACES.
        05 PIC X(059) VALUE ALL "-".
        
        01 foo-detail.
        05            PIC X(002) VALUE SPACES.
        05 fd-integer PIC -(5)9(1).
        05            PIC X(003) VALUE SPACES.
        05 fd-real    PIC -(3).9(3).
        05            PIC X(003) VALUE SPACES.
        05 fd-text    PIC X(059).


      * ****************************************************************
       PROCEDURE DIVISION.
      * MAIN [not going to name this paragraph]
      * populate stuff
           SET dbinfo-expand-sql TO TRUE.
           call "C$DELETE" USING TRIM(database-name), 0.
           MOVE DBOPEN(database-name) TO db-object.                     * open database (db-object)

           if DBSTATUS <> ZERO THEN
           DISPLAY "DBOPEN: " DBERRMSG
           GOBACK.

           if DBSQL(db-object, create-table-foo) <> ZERO THEN           * create table
           DISPLAY "DBSQL (create table foo): " DBERRMSG
           GOBACK.
           
           PERFORM add-records-to-table.                                * calling a function
           
      * show stuff
           MOVE DBCOMPILE(db-object, select-from-foo) TO sql-object.    * create sql-object (select)
           
           if DBSTATUS <> ZERO THEN
           DISPLAY "DBCOMPILE (select foo): " DBERRMSG
           GOBACK.
           
           MOVE DBEXECUTE(sql-object) TO db-status                      * execute object
           
           EVALUATE TRUE
           WHEN database-row-available
           PERFORM print-column-headings
           PERFORM get-print-data UNTIL sql-statement-finished          * loop a function
           DISPLAY space end-display
           DISPLAY "-- End of sReport --"
           WHEN database-lock-failed
           DISPLAY "DBEXECUTE: " DBERRMSG
           GOBACK
           WHEN OTHER
           DISPLAY "DBEXECUTE: " DBERRMSG
           GOBACK.
           
           if DBRELEASE(sql-object) <> ZERO THEN                        * release sql-object
           DISPLAY "DBRELEASE: " DBERRMSG.
           
           if DBCLOSE(db-object) <> ZERO THEN                           * close database
           DISPLAY "DBCLOSE: " DBERRMSG.
           
           MOVE ZERO TO return-code
           GOBACK.
           
      * ********************
       add-records-to-table.
           MOVE DBCOMPILE(db-object, insert-into-foo) TO sql-object     * create sql-object (insert)
           
           if DBSTATUS <> ZERO THEN
           DISPLAY "DBCOMPILE: " DBERRMSG
           GOBACK.
           
      * ***** row 1
           if DBBIND(sql-object, 1, '12345') <> ZERO THEN               * bind 1
           DISPLAY "DBBIND (1-1): " DBERRMSG
           GOBACK.
           
           if DBBIND(sql-object, 2, '23.456') <> ZERO THEN              * bind 2
           DISPLAY "DBBIND (1-2): " DBERRMSG
           GOBACK.
           
           if DBBIND(sql-object, 3,                                     * bind 3
           '1st line, numbers shoe be 12345 and 23.456') <> ZERO THEN
           DISPLAY "DBBIND (1-3): " DBERRMSG
           GOBACK.
           
           MOVE DBEXECUTE(sql-object) TO db-status.                     * execute object - 1st
           
           if NOT call-successful AND NOT sql-statement-finished THEN
           DISPLAY "DBEXECUTE (1): " DBERRMSG
           GOBACK.
           
           if DBRESET(sql-object) <> ZERO THEN                          * reset object
           DISPLAY "DBRESET (1): " DBERRMSG
           GOBACK.
           
      * ***** row 2
           if DBBIND(sql-object, 1, '2') <> ZERO THEN                   * bind 1
           DISPLAY "DBBIND (2-1): " DBERRMSG
           GOBACK.
           
           if DBBIND(sql-object, 2, '2.990') <> ZERO THEN               * bind 2
           DISPLAY "DBBIND (2-2): " DBERRMSG
           GOBACK.
           
           if DBBIND(sql-object, 3,                                     * bind 3
           "2nd line, numbers shou!d be 2 and 2.990") <> ZERO THEN
           DISPLAY "DBBIND (2-3): " DBERRMSG
           GOBACK.
           
           MOVE DBEXECUTE(sql-object) TO db-status.                     * execute object - 2nd
           
           if NOT call-successful AND NOT sql-statement-finished THEN
           DISPLAY "DBEXECUTE (2): " DBERRMSG
           GOBACK.
           
           if DBRESET(sql-object) <> ZERO THEN                          * reset object
           DISPLAY "DBRESET (2): " DBERRMSG
           GOBACK.
           
      * ***** row 3
           if DBBIND(sql-object, 1, '-3') <> ZERO THEN                  * bind 1
           DISPLAY "DBBIND (3-1): " DBERRMSG
           GOBACK.
           
           if DBBIND(sql-object, 2, '-3.990') <> ZERO THEN              * bind 2
           DISPLAY "DBBIND (3-2): " DBERRMSG
           GOBACK.
           
           if DBBIND(sql-object, 3,                                     * bind 3
           "3rd line, numbers shou!d be -3 and -3.990") <> ZERO THEN
           DISPLAY "DBBIND (3-3): " DBERRMSG
           GOBACK.
           
           MOVE DBEXECUTE(sql-object) TO db-status.                     * execute object - 3rd
           
           if NOT call-successful AND NOT sql-statement-finished THEN
           DISPLAY "DBEXECUTE (3): " DBERRMSG
           GOBACK.
           
           if DBRESET(sql-object) <> ZERO THEN                          * reset object
           DISPLAY "DBRESET (3): " DBERRMSG
           GOBACK.

      * ***** row 4
           if DBBIND(sql-object, 1, '4') <> ZERO THEN                   * bind 1
           DISPLAY "DBBIND (4-1): " DBERRMSG
           GOBACK.
           
           if DBBIND(sql-object, 2, '4.99') <> ZERO THEN                * bind 2
           DISPLAY "DBBIND (4-2): " DBERRMSG
           GOBACK.
           
           if DBBIND(sql-object, 3,                                     * bind 3
           "4th line, numbers shoe2 be 4 and 4.990") <> ZERO THEN
           DISPLAY "DBBIND (4-3): " DBERRMSG
           GOBACK.
           
           MOVE DBEXECUTE(sql-object) TO db-status.                     * execute object - 4th
           
           if NOT call-successful AND NOT sql-statement-finished THEN
           DISPLAY "DBEXECUTE (4): " DBERRMSG
           GOBACK.
           
           if DBRESET(sql-object) <> ZERO THEN                          * reset sql-object
           DISPLAY "DBRESET (4): " DBERRMSG
           GOBACK.
           
           if DBRELEASE(sql-object) <> ZERO THEN                        * release sql-object
           DISPLAY "DBRELEASE: " DBERRMSG
           GOBACK.

      * ********************
       print-column-headings.
           DISPLAY foo-heading-1.
           DISPLAY foo-heading-2.

      * ********************
       get-print-data.
           if DBGET(sql-object, row-delims, row-buffer) <> ZERO THEN    * get row
           DISPLAY "DBGET (foo): " DBERRMSG.

           UNSTRING row-buffer DELIMITED BY field-delimiter
           OR row-delimiter                                             * slice row
           INTO fd-integer fd-real fd-text.                             * store into foo-detail

           DISPLAY foo-detail.

           MOVE DBEXECUTE(sql-object) TO db-status.                     * execute object
                                                                        * and move to next row


      * *****************************************************************************
      * *****************************************************************************
      * *****************************************************************************
      * integer   real      Text                                                       
      *  -------   -------   -----------------------------------------------------------
      *   -12345   -12.345   1st line, numbers should be -12345 and -12.345             
      *        2     2.990   2nd line, numbers should be 2 and 2.99                     
      *       -3    -3.990   3rd line, numbers should be -3 and -3.99                   
      *        4     4.990   4th line, numbers should be 4 and 4.99                     
       
      * -- End of Report --
