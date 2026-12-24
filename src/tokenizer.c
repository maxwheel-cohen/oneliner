#include <stdio.h>
#include <string.h>

#include "../prototypes/tokenizer.h"

const char delimeters[TOKENIZER_MAIN_DELIMETERS] = {' ', '\n', '\t', '\f', '\r', '\v'};

void format_argument(char *arg,char *separator) {
	int chars = 0;
	while (arg[chars] != '\0') {
		chars++;
	}

	char *token = strtok(arg,delimeters);
	printf("%s%s",token,separator);
	while ( (token = strtok(NULL,delimeters)) != NULL ) {
		printf("%s%s",token,separator);
	}
	printf("\n");
}
