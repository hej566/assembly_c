#include "func1.h"
#include <stdio.h>
//void other_func();
void other_func2();

int hour = 23;
int hour1;
static int time = 3;
static int timexx;

//int min = hour+1; //error

void func_test2();
void func_test()
{
  int a;
  int c = a;
  int time1 = 2;
  static int time2;
  static int time3 = 3;
  c = time3;
  time3++;
  a = time1;
  time1++;
}

int func_if(int a, int b)
{
  if (a == b)
    return a;
  else
    return b;

  return 0;
}

int func_for(int a, int b)
{
  for (int i = 0;i < a; i++) {
    b++;
  }

  while(a >0) {
    b++;
    a--;
  }

  return b;
}

int func_switch(int a, int b, int c)
{
  int result;
  switch (a) {
  case 15:
    result = 15;
    break;
  case 10:
    result = 10;
    break;
  default:
    result = 112;
  }
  return result;
}

void func_operator()
{
  int a,b,c,d,e, mask = 0x0000ff00;
  a = 0x12345678;
  c = a+b;
  b = a*b;
  c = a/b;


  b = (a & mask) >> 8; //取出8~15位,0x00000056
  b = a & ~mask; //将8~15位清0,0x12340078
  b = a | mask;; //将8~15位置1,0x1234ff78
  b = a ^ mask;//将8-15位反转,0x1234a978
  b = (a>>24)<<24;//将低24位清0,0x12000000

  int temp;
  temp = a;
  a = b;
  b = temp;
  //交互a,b的值,x ^ x == 0，0 ^ y == y，x ^ x ^ y == y
  a = a ^ b;
  b = a ^ b;
  a = a ^ b;

  c = a*b+a/b*(a+b);
  d = a!=b&&c!=d||(a!=c);
  e = a*b/2;
}

int func_stm(int i)
{
  int d;
  int e,f;
  int a = 7;
  int b = a + 2;
  int c = i;

  c = a*b + a/b +(a+b);
  //a+b = c; // error
  c = a / b;
  a++; // a = a + 1;
  a--; // a = a - 1;

  // if
  c = func_if(a, b);
  // switch
  c = func_switch(a,b,c);

  func_operator();

  return 0;

}

int func_test1(int a, int b, int c)
{
  int d = a+b+c;
  int e = a;
  int f = 2;

  //func_stm(e);

  return d;
}

int func_test3(int a, int b, int c,int a1, int b1, int c1,int a2, int b2, int c2)
{
  int d = a+b+c;
  int e = a;
  int f = c2;

  return d;
}

int func_sum(int n)
{
  int result;
  if (n <= 0)
    result = 0;
  else
    result = n + func_sum(n - 1);
  return result;
}

int main()
{

  int c;


  func_test();

  c = func_test1(1,2,3);

  func_test2();

  other_func();
  //other_func2();

  func_sum(5200);

  return 0;
}

void func_test2()
{
  int a = 2;
  int b = 3;
  a = func_test1(1,2,3);
  func_test3(1,2,3,4,5,6,7,8,9);
  int d = a;
}
