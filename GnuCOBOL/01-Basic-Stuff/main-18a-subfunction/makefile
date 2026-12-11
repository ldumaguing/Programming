all: main

main: main.o functions.o
	cobc --free -x -o foo main.o functions.o

main.o: main.cob
	cobc --free -c -x main.cob
	
functions.o: functions.cob
	cobc --free -c functions.cob

clean:
	rm -f ./*.c   || true
	rm -f ./*.h   || true
	rm -f ./*.i   || true
	rm -f ./*.dek || true
	rm -f ./*.lst || true
	rm -f ./*.o   || true
	rm -f ./main  || true
	rm -f ./foo  || true






