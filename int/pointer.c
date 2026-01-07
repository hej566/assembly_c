#include "stdio.h"

int i = 7;
int *pi = &i;

typedef int F(int);
typedef int (*FP)(int);

int say_hello(int a)
{
  printf("say_hello:%d\n", a);

  return 0;
}

void func_pointer()
{
  int (*f)(int) = say_hello;
  f(2);

  F* f1 = say_hello;;
  f1(3);

  FP f2 = say_hello;
  f2(4);

}

void pointer_test()
{
  int i = 5;
  int x;
  int* pi = &i;
  x = *pi;
  *pi = 6;
  char c = '1';
  char *pc = &c;
  *pc = '2';
  pi = &c;
  *pi = 0x2233ff;

  long j = 0x2233ff;
  int* p1 = (void*)j;
  int* p2 = p1;
  // *p1 = 3; //crash
  const int* p3 = p2;
  //*p3 = 4; //error
  p3 = p1;
  int* const p4 = &j;
  //p4 = p1; //error
  *p4 = 4;
  int* pia = pi+1;
  char * pca = pc +1;
  long* pl;
  long* pla = pl+1;

  printf("i:%d,c:%c,pi:%p,pc:%p,p1:%p,p1:%p,pi+1:%p,pc+1:%p\n",i,c,pi,pc,p1,p2,pia,pca);
  printf("sizeof(pi):%d,sizeof(pc):%d\n", sizeof(pi), sizeof(pc));
}

int* swap(int *px, int *py)
{
  int temp;
  temp = *px;
  *px = *py;
  *py = temp;
  return px;
}

int main()
{

  pointer_test();

  int i = 10, j = 20;
  int *p = swap(&i, &j);
  printf("now i=%d j=%d *p=%d\n", i, j, *p);
  func_pointer();

  return 0;
}
