#include <stdio.h>
// hello test

/*
 * hello test 1
 * */
#define AA 2

#ifdef INITIALIZE
int g = 23;
static int init = 1;
#else
int g;
static int init = 0;
#endif

int aa = 0xff;
char bb = 'a';
short cc = 3;
static char dd = 'e';

struct A {
	int b;
	int c;
};

void testfunc()
{
  int b = 5;
  int a = 7;
  if (b < a) {
    printf("testfunc 4");
  } else {
    printf("testfunc 5");
  }
}

void testfloat()
{
  float b = 5.1f;
  if (b < 4.1) {
    printf("testfloat 4");
  } else {
    printf("testfloat 5");
  }
}

int hello()
{
 int a = aa;
 //test
 printf("Hello World %d,%d,%d\n", 3, AA, a);
 testfunc();
 testfloat();

 return 0;
}
