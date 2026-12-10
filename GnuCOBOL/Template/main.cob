000100*To renumber this file automatically, at any time, from a terminal:
000200*Start numbering with 000100, then issue the command below 
000300*awk -i inplace '{printf("%04d00%s\n", NR, substr($0,7,120)) }' CobolTemplate.cob
000400 IDENTIFICATION DIVISION.
000500  PROGRAM-ID.    HelloWorldSmall.
000600  AUTHOR.        A Programmer.
000700  Installation.  Bill Sky the Computer Guy Labs.
000800  Date-Written.  12/31/2023.
000900  Date-Compiled. 12/31/2023.
001000 ENVIRONMENT DIVISION.
001100  CONFIGURATION SECTION.
001200   Source-Computer. UBUNTU2204.
001300   Object-Computer. UBUNTU2204.
001400  INPUT-OUTPUT SECTION.
001500   FILE-CONTROL.
001600 DATA DIVISION.
001700  FILE SECTION.
001800  WORKING-STORAGE SECTION.
001900*  Working-Storage section memory is allocated when the program starts 
002000   77 WS_Counter        pic 9999      value 0.
002100  LOCAL-STORAGE SECTION.
002200*  Local-Storage section memory is re-allocated each time a function is ca
002300   77 LS_Counter        pic 9999      value 0.
002400* Report and Screen Sections not suported by IBM Cobol x86
002500* REPORT SECTION.
002600* SCREEN SECTION.
002700 PROCEDURE DIVISION.
002800    Begin.
002900        Display "Hello World!"
003000        STOP RUN.
003100 END PROGRAM HelloWorldSmall.
