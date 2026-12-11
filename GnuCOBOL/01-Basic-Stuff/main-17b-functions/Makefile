all: main

main: main.o functions.o
	cobc --free -x main.o functions.o -o foo

main.o: main.cob
	cobc --free -c -x main.cob

functions.o: functions.cob
	cobc --free -c functions.cob

clean:
	rm *.o
	rm foo




