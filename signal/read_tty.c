#include <stdio.h>
#include <stdlib.h>

int main()
{
    int c;
    FILE *in, *out;

    in = fopen("/dev/tty","r");
    out = fopen("/dev/tty","w");

    while((c = fgetc(in)) != EOF)
        fputc(c,out);

    exit(0);
}
