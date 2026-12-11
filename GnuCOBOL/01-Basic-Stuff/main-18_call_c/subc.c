#include <stdio.h>

int subc(char *arg1, char *arg2, unsigned long *arg3) {
	char nu1[7]="New1";
	char nu2[7]="New2";

	printf("Starting subc\n");
	printf("Arg1=%s\n",arg1);
	printf("Arg2=%s\n",arg2);
	printf("Arg3=%d\n",*arg3);

	arg1[0]='X';
	arg2[0]='Y';
	*arg3=987654321;

	return 69;
}

