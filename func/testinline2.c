#include "testinline.h"
#include <stdio.h>

int func(int argc) {
  int b = 3;
  if (argc < 5)
    b = 17;
  int i = add(3, b);
  printf("%d",i);
  return i;
}
