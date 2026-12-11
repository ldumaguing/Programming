all: main

main: main.o function.o
	cobc --free -x main.o function.o -o foo

main.o: main.cob
	cobc --free -c -x main.cob

function.o: function.cob
	cobc --free -c function.cob

clean:
	rm *.o
	rm foo




