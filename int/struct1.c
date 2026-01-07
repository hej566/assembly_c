//#include "stdio.h"
#include "struct1.h"

void add(struct Dog d)
{
  d.x++;
  d.y++;
  d.z = "xxx";
}

int main()
{
  struct Dog d;
  add(d);
  printf("%s\n", d.z);
  struct Cat c;
  sub(c);
  return 0;
}


