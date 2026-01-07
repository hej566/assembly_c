int a1 = 3;

void set_b1();

#include <stdio.h>
void set_c()
{
  printf("a1 set_c()\n");
}

void set_a1()
{
  a1 = 5;
  set_c();
}

void set_big1()
{
  set_b1();
}
