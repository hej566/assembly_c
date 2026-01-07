#include "testinline.h"
#include <stdio.h>

static int add2(int i, int j) { return i + j; }

int main(int argc, char** argv) {
  int b = 3;
  if (argc < 5)
    b = 17;
  int i = add(3, b);
  int j = add2(3, b);
  printf("%d,%d",i,j);
  return i;
}
