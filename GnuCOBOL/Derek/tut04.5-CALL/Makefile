all: main

main: tutorial45.o GETSUM.o
	cobc --free -std=ibm -x tutorial45.o GETSUM.o -o foo

tutorial45.o: tutorial45.cob
	cobc --free -std=ibm -c -x tutorial45.cob

GETSUM.o: GETSUM.cob
	cobc --free -std=ibm -c GETSUM.cob

clean:
	rm *.o
	rm foo




