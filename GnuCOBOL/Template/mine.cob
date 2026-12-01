*>cobc --free -x trimmed.cob -o trimmed
*>To renumber this file automatically, at any time, from a terminal:
*>Start numbering with 000100, then issue the command below 
*>awk -i inplace '{printf("%04d00%s\n", NR, substr($0,7,120)) }' CobolTemplate.cob
IDENTIFICATION DIVISION.
   PROGRAM-ID.    HelloWorldSmall.
   AUTHOR.        A Programmer.
   Installation.  Bill Sky the Computer Guy Labs.
   Date-Written.  12/31/2023.
   Date-Compiled. 12/31/2023.

ENVIRONMENT DIVISION.
   CONFIGURATION SECTION.
      Source-Computer. UBUNTU2204.
      Object-Computer. UBUNTU2204.
   INPUT-OUTPUT SECTION.
      FILE-CONTROL.

DATA DIVISION.
   FILE SECTION.
   WORKING-STORAGE SECTION.
      77 WS_Counter        pic 9999      value 0.
   LOCAL-STORAGE SECTION.
      77 LS_Counter        pic 9999      value 0.
   REPORT SECTION.
   SCREEN SECTION.

PROCEDURE DIVISION.
   Display "Hello World!"
   STOP RUN.

