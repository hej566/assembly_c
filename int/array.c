#include "stdio.h"

int a;
int b[4];
int c[] = {2,5};
int d[4] = {2};
int e[2][3] = {{2},{4,5,6}};
int f[][3] = {{2},{4,5,6},{5}};
int count[4] = { [2] = 3 };

int array_f(int i[], int j[][3])
{
  int a = i[1];
  int b = j[1][2];//1*3*4+2*4
  int c;

  a = *i;
  b = *(*j);//j[0][0]
  c = *j;
  i++;
  j++;

   printf("array_f:a:%d,b:%d,c:%#x,*i:%d,*(*j):%d,*j:%d,j:%d\n",a,b,c,*i,*(*j),*j,j);

  return 0;
}

int array_f1(int* i, int(* j)[3])
{
 int a = *i;
  int b = *j;
  i++;
  j++;

  printf("array_f1:a:%d,b:%d,i:%d,j:%d\n",a,b,*i,*(*j));

   a = i[1];
   b = j[0][2];//1*3*4+2*4

   printf("array_f1:a:%d,b:%d\n",a,b);

  return 0;
}

int array_f2(int* i, int** j)
{
  int a = *i;
  int b = *j;
  //int c = j[0][0];
  i++;
  j++;

  printf("array_f2:a:%d,b:%d,i:%d,j:%d\n",a,b,*i,*j);

  return 0;
}

int array_f3()
{
  int a;
  int b[4];
  int c[2][3];

  int* d = b;
  *d = 2;
  int(* e)[3] = c;
  **e = 3;
  e[0][1] = 4;

  printf("b:%d,c:%d\n",b[0],c[0][0]);

  int f[4];
  //int g[4] = f; //error
  //b = f; //error

  return 0;
}

int var_ele(long n, int A[n][n])
{
    return A[0][0];
}

int array_f4()
{
  int n = 4;
  int a[n][n];// error = {{2},{4,5,6}};
  a[0][0] = 4;
  int b[3][3] = {3,4};
  int* p = malloc(sizeof(int[n][n]));
  *p = 5;
  printf("a:%d,b:%d,p:%d\n", var_ele(n,a), var_ele(3,b), var_ele(n,p));
}

int main()
{
  int x[4];
  //x = b; //error
  x[0] = b[0];
  printf("e:%d,%d,%d\n",e,&e,&e[0]);
  int* p = b;
  *p++ = 1;
  *p = 2;
  p[0] = 3;
  int(* j)[3] = e;
  j[0][0] = 1;
  printf("b:%d,%d,%d\n",b[0],b[1],e[0][0]);

  array_f(c, f);
  array_f1(c, f);
  array_f2(c, f);
  array_f3();
  array_f4();

  return 0;
}
