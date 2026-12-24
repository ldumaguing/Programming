*> ** >>SOURCE FORMAT IS FREE
*>
*> Author    : Robert W.Mills <CobolMac@btinternet.com>
*> Dedicated TO the public domain.
*>
*> Purpose   : CobolSQLite3 example and test program.
*>
*> Tests     : See Test-1 entry in the 'Example/Test Programs' section of the
*>             CobolSQLite3 User Guide.
*>
*> Written   : September 2017
*> Modified  : Not yet.
*>
*> Tectonics : Install the SQLite3 library (sqlite.org), IF required.
*>             prompt$ cobc -x -fdebugging-line Test-1.cob
*>          or prompt$ cobc -x Test-1.cob
*>             prompt$ export COB_PRE_LOAD=CobolSQLite3
*>             prompt$ ./Test-1
IDENTIFICATION DIVISION.
	PROGRAM-ID.  zFoo.


ENVIRONMENT DIVISION.
	CONFIGURATION SECTION.
		REPOSITORY.
			COPY "CobolSQLite3-CSR.cpy".
			FUNCTION ALL INTRINSIC.


DATA DIVISION.
	WORKING-STORAGE SECTION.
		COPY "CobolSQLite3-WS.cpy".

		01 DATABASE-NAME PIC X(080) VALUE "./test.sdb".
		
		01 SQL-STATEMENTS.
			05 CREATE-TABLE-FOO  PIC X(128) VALUE
				"create table foo (foo_integer int, foo_real real, foo_text text);".
			05 INSERT-INTO-FOO-1 PIC X(128) VALUE
				"insert into foo (foo_integer, foo_real, foo_text) " &
				"values (-12345, -12.345, '1st line, numbers should be -12345 and -12.345');".
			05 INSERT-INTO-FOO-2 PIC X(128) VALUE
				"insert into foo (foo_integer, foo_real, foo_text) " &
				"values (2, 2.99, '2nd line, numbers should be 2 and 2.99');".
			05 INSERT-INTO-FOO-3 PIC X(128) VALUE
				"insert into foo (foo_integer, foo_real, foo_text) " &
				"values (-3, -3.99, '3rd line, numbers should be -3 and -3.99');".
			05 INSERT-INTO-FOO-4 PIC X(128) VALUE
				"insert into foo (foo_integer, foo_real, foo_text) " &
				"values (4, 4.99, '4th line, numbers should be 4 and 4.99');".
			05 SELECT-FROM-FOO   PIC X(128) VALUE
					"select * from foo;".

		01 ROW-BUFFER PIC X(128).
		
		01 FOO-HEADING-1.
			05 PIC X(001) VALUE SPACES.
			05 PIC X(007) VALUE "integer".
			05 PIC X(003) VALUE SPACES.
			05 PIC X(007) VALUE "real".
			05 PIC X(003) VALUE SPACES.
			05 PIC X(059) VALUE "Text".
		
		01 FOO-HEADING-2.
			05 PIC X(001) VALUE SPACES.
			05 PIC X(007) VALUE ALL "-".
			05 PIC X(003) VALUE SPACES.
			05 PIC X(007) VALUE ALL "-".
			05 PIC X(003) VALUE SPACES.
			05 PIC X(059) VALUE ALL "-".
		
		01 FOO-DETAIL.
			05            PIC X(002) VALUE SPACES.
			05 FD-integer PIC -(5)9(1).
			05            PIC X(003) VALUE SPACES.
			05 FD-real    PIC -(3).9(3).
			05            PIC X(003) VALUE SPACES.
			05 FD-text    PIC X(059).


PROCEDURE DIVISION.
	CALL "C$DELETE" USING TRIM(database-name), 0.
	
	MOVE DBOPEN(database-name) TO db-object.
	
	IF DBSTATUS <> ZERO THEN
		DISPLAY "DBOPEN: " DBERRMSG 
		STOP RUN.
	
	IF DBSQL(db-object, CREATE-TABLE-FOO) <> ZERO THEN
		DISPLAY "DBSQL (create table foo): " DBERRMSG 
		STOP RUN.
	
	IF DBSQL(db-object, INSERT-INTO-FOO-1) <> ZERO THEN
		DISPLAY "DBSQL (insert foo 1): " DBERRMSG 
		STOP RUN.
	
	IF DBSQL(db-object, INSERT-INTO-FOO-2) <> ZERO THEN
		DISPLAY "DBSQL (insert foo 2): " DBERRMSG 
		STOP RUN.
	
	IF DBSQL(db-object, INSERT-INTO-FOO-3) <> ZERO THEN
		DISPLAY "DBSQL (insert foo 3): " DBERRMSG 
		STOP RUN.
	
	IF DBSQL(db-object, INSERT-INTO-FOO-4) <> ZERO THEN
		DISPLAY "DBSQL (insert foo 4): " DBERRMSG 
		STOP RUN.

	*> ********************
	MOVE DBCOMPILE(db-object, SELECT-FROM-FOO) TO sql-object.
	
	IF DBSTATUS <> ZERO THEN
		DISPLAY "DBCOMPILE (select foo): " DBERRMSG 
		STOP RUN.
	
	MOVE DBEXECUTE(sql-object) TO db-status.
	
	EVALUATE TRUE
		WHEN database-row-available
			PERFORM Print_Column_Headings
			PERFORM Get-Print-Data UNTIL
				sql-statement-finished
			DISPLAY SPACE
			DISPLAY "-- End of Report --"
		WHEN sql-statement-finished
			CONTINUE
		WHEN database-lock-failed
			DISPLAY "DBEXECUTE: " DBERRMSG 
			GOBACK
		WHEN OTHER
			DISPLAY "DBEXECUTE: " DBERRMSG 
			GOBACK.

	IF DBRELEASE(sql-object) <> ZERO THEN
		DISPLAY "DBRELEASE: " DBERRMSG.

	IF DBCLOSE(db-object) <> ZERO THEN
		DISPLAY "DBCLOSE: " DBERRMSG.

	STOP RUN.

	*> ********************
	Print_Column_Headings.
		DISPLAY FOO-HEADING-1.
		DISPLAY FOO-HEADING-2.
	
	*> ********************
	Get-Print-Data.
		IF DBGET(sql-object, row-delims, ROW-BUFFER) <> ZERO THEN
			DISPLAY "DBGET (foo): " DBERRMSG.
		
		UNSTRING ROW-BUFFER
			DELIMITED BY field-delimiter OR row-delimiter INTO
				FD-integer
				FD-real
				FD-text.
		
		DISPLAY FOO-DETAIL.
		
		MOVE DBEXECUTE(sql-object) TO db-status.
		
		
*> *****************************************************************************
*> *****************************************************************************
*> *****************************************************************************
*> integer   real      Text                                                       
*>  -------   -------   -----------------------------------------------------------
*>   -12345   -12.345   1st line, numbers should be -12345 and -12.345             
*>        2     2.990   2nd line, numbers should be 2 and 2.99                     
*>       -3    -3.990   3rd line, numbers should be -3 and -3.99                   
*>        4     4.990   4th line, numbers should be 4 and 4.99                     
 
*> -- End of Report --
