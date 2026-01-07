#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <limits.h>
#include <math.h>
#include <float.h>

typedef unsigned char *byte_pointer;
void show_bytes(byte_pointer start, int len)
{
  int i;
  for (i = len - 1; i >= 0; i--)
    printf(" %.2x", start[i]);
  printf("\n");
}


void show_float(float x)
{
  show_bytes((byte_pointer) &x, sizeof(float));
}

void show_double(double x)
{
  show_bytes((byte_pointer) &x, sizeof(double));
}

void test_float()
{
  printf("test_float():\n");

  printf("The max/min float data is %f,%e.\n", FLT_MAX, FLT_MIN);

  printf("-11.75f:");show_float(-11.75f);//c1 3c 00 00,1 10000010 01111000000000000000000  ,-1.01111*2^3=-1011.11
  printf("3.2f:%.12f,",3.2f);show_float(3.2f);//404ccccd,0 10000000 10011001100110011001101
  //111111111111111111111111 1100000 = 1.11111111111111111111111 11*2^30=10.00000000000000000000000*2^30
  printf("2147483616.0f:%f,",2147483616.0f);show_float(2147483616.0f);
  //111111111111111111111110 0000000
  printf("2147483392.0f:%f,",2147483392.0f);show_float(2147483392.0f);
  //111111111111111111111110 0100000
  printf("2147483424.0f:%f,",2147483424.0f);show_float(2147483424.0f);
  //111111111111111111111110 1000000
  printf("2147483456.0f:%f,",2147483456.0f);show_float(2147483456.0f);
  //111111111111111111111111 1000000
  printf("2147483584.0f:%f,",2147483584.0f);show_float(2147483584.0f);

  float finf = 7e38,fninf = -7e38; //infinity
  printf("finf:");show_float(finf);
  printf("-finf:");show_float(fninf);
  float fzero = 0, fnzero = -fzero; //zero
  printf("-0.0f:");show_float(-0.0f);
  printf("0.0f:");show_float(0.0f);
  float fnormal = 6.0,fnormal1 = -0.1;//normal
  float fdenorms = 1e-40,fndenorms = -1e-40; //denorms
  printf("fdenorms:");show_float(fdenorms);
  printf("-fdenorms:");show_float(fndenorms);
  float fnan = fzero/fzero,fana1 = -fnan,fana2 = fnan+2; //NaN
  printf("fnan:");show_float(fnan);
  printf("-fnan:");show_float(fana1);
  float finf0 = fnormal/fzero;  // div 0
  printf("finf:%f,fninf:%f\nfzero:%f,fnzero:%f\nfnormal:%f,fnormal1:%.20f\nfdenorms:%.50f\nfndenorms:%.50f\nfnan:%f,fana1:%f,fana2:%f,finf0:%f\n",
      finf,fninf,fzero,fnzero,fnormal,fnormal1,fdenorms,fndenorms,fnan,fana1,fana2,finf0);

  printf("1.123E5 + 2.560E2 = %.3e, %e\n", 1.123E5 + 2.560E2, 1.123E5 + 2.560E2);
  printf("1.123E5 + 2.500E2 = %.3e, %e\n", 1.123E5 + 2.500E2, 1.123E5 + 2.500E2);
  printf("1.123E5 + 2.450E2 = %.3e, %e\n", 1.123E5 + 2.450E2, 1.123E5 + 2.450E2);

  printf("4000000.0f +0.1f = %.20f\n", 4000000.0f +0.1f);

  float sum = 0;
  for(int i=0;i<5000000;i++) {
    sum+=0.1f;
  }
  printf("sum:%f\n",sum);

  sum = 0;
  float c = 0;
  float y,t;
  for(int i=0;i<5000000;i++) {
    y = 0.1f-c;
    t = sum+y;
    c = (t-sum)-y;
    sum = t;
  }
  printf("kana sum:%f\n",sum);

  float a1 = 0.5;
  float b1 = 0.25;
  float c1 = a1 + b1;
  if (c1 == 0.75) printf("c == 0.75\n");
  else printf("0.5 + 0.25  != 0.75\n");

  a1 = 0.1;
  b1 = 0.2;
  c1 = a1 + b1;
  if (c1 == 0.3) printf("c == 0.3\n");
  else printf("0.1 + 0.2  != 0.3\n");


  float d = 0.3-0.2-0.1;
  if (d == 0.0) printf("d == 0.0\n");
  else printf("0.3-0.2-0.1 != 0.0\n");

  printf("0.1:%.20f\n0.2:%.20f\n0.3:%.20f\nc1:%.20f\nd:%.20f\n", 0.1,0.2,0.3,c1,d);

  if(fabs(c1-0.3) < 0.0000001) printf("fabs c1 == 0.3\n");
  if(fabs(d) < 0.0000001) printf("fabs d == 0.0\n");

  float big_float = 3.4e38;
  float big_float1 = big_float * 10;
  double big_float2 = big_float * 10;
  double big_float3 = (double)big_float * 10;
  float big_float4 = big_float3;
  printf("big_float: %e, %e, %e, %e, %e\n", big_float * 10, big_float1, big_float2, big_float3, big_float4);

  unsigned short i1 = 65535;
  unsigned char ii = i1;
  int i2 = i1;
  double i3 = i2;
  double i4 = 65.7;
  int i5 = i4;
  double i6 = 5294967295.9;
  int i7 = i6;
  long long i8 = i6;
  int i9 = 0x7fffffe0;//111111111111111111111111 1100000 = 1.11111111111111111111111 11*2^30=10.00000000000000000000000*2^30
  float i10 = i9;
  show_float(i10);
  printf("ii:%d,i2:%d,i3:%f,i4:%f,i5:%d,i6:%f,i7:%d,i8:%lld,i9:%d,i10:%f\n", ii, i2,i3,i4,i5,i6,i7,i8,i9,i10);
}

double float2(int x)
{
  return 1.0/x;
}

void test_float1()
{
  double a,b;

  a = float2(10);
  b = float2(10);

  printf("a:%.50f,b:%.50f\n", a,b);

  int j = 10;
  double* p = &j;
  printf("%f,%f\n", *p, (double)j);
}

int test_float2()
{
    float f_value = 1.0 / 3.0;
    double d_value = 1.0 / 3.0;

    printf("1.0 / 3.0 display 6 decimal places：\n");
    printf("f_value = %.6f\nd_value = %.6lf\n", f_value, d_value);
    printf("\n1.0 / 3.0 display 12 decimal places：\n");
    printf("f_value = %.12f\nd_value = %.12lf\n", f_value, d_value);
    printf("\n1.0 / 3.0 display 16 decimal places：\n");
    printf("f_value = %.16f\nd_value = %.16lf\n", f_value, d_value);
    printf("\nfloat and double maximum significant digits:\n");
    printf("FLT_DIG = %d, DBL_DIG = %d\n", FLT_DIG, DBL_DIG);//FLTDIG代表float有效位数,DBL_DIG代表double有效位数;

    return 0;
}

void test_float3()
{
  float big_float = 3.4e38;
  float big_float1 = big_float * 10;
  double big_float2 = big_float * 10;
  double big_float3 = (double)big_float * 10;
  float big_float4 = big_float3;
  printf("big_float: %e, %e, %e, %e, %e\n", big_float * 10, big_float1, big_float2, big_float3, big_float4);
}

float float_mov(float v1, float *src, float *dst)
{
    float v2 = *src;
    *dst = v1;
    return v2;
}

double float_cvt(int i, float *fp, double *dp, long *lp)
{
    float f = *fp; double d = *dp; long l = *lp;
    float f1 = d;
    *lp = (long)    d;
    *fp = (float)   i;
    *dp = (double)  l;
    return (double) f;
}

double funct(double a, float x, double b, int i)
{
    return a*x - b/i;
}

typedef enum {NEG, ZERO, POS, OTHER} range_t;

range_t find_range(float x)
{
    int result;
    if (x < 0)
  result = NEG;
    else if (x == 0)
  result = ZERO;
    else if (x > 0)
  result = POS;
    else
  result = OTHER;
    return result;
}

double circum(double radius)
{
    return 2.0 * M_PI * radius;
}

double area(double radius)
{
    return M_PI * radius * radius;
}

/* $begin 540-cel2fahr-c */
double cel2fahr(double temp)
{
    return 1.8 * temp + 32.0;
}

void test_sse()
{
 float src = 1.2;
 float dst = 0.0;
 float tmp = float_mov(1.0,&src,&dst);
 printf("tmp:%f\n", tmp);
 int range = find_range(0.0f/0.0f);
 printf("range:%d\n", range);
}

int main(int argc, char *argv[])
{
  test_float();
  test_float1();
  test_float2();
  test_float3();
  test_sse();

  return 0;
}
