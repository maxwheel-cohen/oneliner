#include <stdio.h>
#include <string.h>
#include <stdlib.h>

#include "prototypes/tokenizer.h"

#define VERSION "v1.0"

int main(int argc, char *argv[]) {
	if (argc == 1) {
		printf("oneliner (ERROR): no argument\n");
		exit(1);
	}
	if (strcmp(argv[1],"--version") == 0) {
		printf("SuperOneLiner %s\n",VERSION);
		exit(0);
	}
	if (strcmp(argv[1],"--help") == 0) {
		printf("Usage: oneliner <string> <separator>\n");
		printf("SuperOneLiner %s\n",VERSION);
		printf("Converts big lists and data into one-liners separated by spaces.\n");
		printf("Within the case of the separator argument being empty oneliner will default to spaces\n");
		exit(0);
	}
	if (argc == 2) {
		format_argument(argv[1]," ");
		exit(0);
	}
	format_argument(argv[1],argv[2]);

	return 0;
}
