#include "stdio.h"

const char* a = "aafff1";
char b[] = {'a','b','\0'};
char c[] = {'a','b','1'};
char d[] = "aafff1";
char* e = "aafff1";
char* f = {'a','b','\0'};

int str_len(const char* str)
{
  int len = 0;
  while(*str++ != '\0') {
    len++;
  }
  return len;

}

int main()
{
  const char* e = "aafff1";
  const char* f = "aadgg";
  char z = "aafff1"[0];
  char g[] = {'a','b'};
  d[0] = 'b';
  //e[0] = 'b'; //error
  printf("e:%s,len_e:%d\n", e, str_len(e));
  printf("d:%s,len_d:%d\n", d, str_len(d));

  char* x[] = {"xxxx","yyyyy"};
  char* y = x[1];
  printf("y:%s\n",y);

  char** x1 = x;//{"xxxx","yyyyy"}; //leaq  -32(%rbp), %rax 鏄彇x鐨勫湴鍧€
  char* y1 = x1[1];
  printf("y1:%s\n",y1);

  return 0;
}
