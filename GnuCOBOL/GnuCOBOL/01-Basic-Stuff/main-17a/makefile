all: main

main: main.cob
	cobc --debug -x -g main.cob

win: main.cob
	cobc -conf=c:\msys64\mingw64\share\gnucobol\config\default.conf --debug -x -free -g main.cob

ibm: main.cob
	timedatectl set-ntp 0
	timedatectl set-time '2024-01-27'
	timedatectl
	cob2 main.cob -q64 -g -o main
	timedatectl set-ntp 1
	timedatectl set-ntp yes
	sleep 3
	touch ./main

renumber: main.cob
	@# The $$ is required to use awk in a makefile.  Outside of a makefile, single $ is used
	awk -i inplace '{printf("%04d00%s\n", NR, substr($$0,7,120)) }' main.cob

clean:
	rm -f ./*.c   || true
	rm -f ./*.h   || true
	rm -f ./*.i   || true
	rm -f ./*.dek || true
	rm -f ./*.lst || true
	rm -f ./*.o   || true
	rm -f ./main  || true
