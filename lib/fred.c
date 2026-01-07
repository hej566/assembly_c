#include <stdio.h>
#include "lib.h"

void set_main();
void bill1(char *arg);

void fred(int arg)
{
    printf("fred: you passed %d\n", arg);
    bill1("Hello World");
    set_main();
}
