#include <stdio.h>
#include <stdlib.h>

#define MAXLINE 128

int main()
{
    char buffer[128];
    int nread;

    // Lab1,your code here
    // read bytes from stdin and write to stdout,
    // use fgets/fputs,
    // write error info to stderr.
	char	buf[MAXLINE];

	if (fgets(buf, MAXLINE, stdin) != NULL)
		fputs(buf, stdout);

	exit(0);
}
