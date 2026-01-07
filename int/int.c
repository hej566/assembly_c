#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <limits.h>
#include <math.h>

typedef unsigned char *byte_pointer;

void show_bytes(byte_pointer start, int len)
{
  int i;
  for (i = len - 1; i >= 0; i--)
    printf(" %.2x", start[i]);
  printf("\n");
}


void show_long(long long x)
{
  show_bytes((byte_pointer) &x, sizeof(long long));
}
void show_int(int x)
{
  show_bytes((byte_pointer) &x, sizeof(int));
}

void show_float(float x)
{
  show_bytes((byte_pointer) &x, sizeof(float));
}

void show_pointer(void *x)
{
  show_bytes((byte_pointer) &x, sizeof(void*));
}

void show_address(byte_pointer start, int len)
{
  int i;
  for (i = len - 1; i >= 0; i--)
    printf("%p: %.2x\n", start + i, start[i]);
}

void check_endian()
{
  union NUM
  {
    int a;
    char b;
  } num;
  num.a = 0x12345678;

  show_address((byte_pointer) &num, sizeof(int));

  if (num.b == 0x12)
    printf("Big Endian\n");
  else
    printf("Little Endian\n");
  printf("num.b = 0x%x\n", num.b);
}

int signed_int_add_overflow(signed int a, signed int b)
{
    return ((b > 0) && (a > (INT_MAX - b))) || ((b < 0) && (a < (INT_MIN - b)));
}

int unsigned_int_add_overflow(unsigned int a, unsigned int b)
{
    unsigned int sum = a + b;
    return (sum < a) && (sum < b);
}

int unsigned_int_multiply_overflow(unsigned int a, unsigned int b)
{
    if (a == 0 && b == 0) {
        return 0;
    }
    unsigned int product = a * b; // 无符号溢出是合法的
    return (a != 0) ? product / a != b : product / b != a;
}

int signed_int_multiply_overflow(signed int a, signed int b)
{
    // a 和 b 可能为负，也可能为正，需要考虑 4 种情况
    if (a > 0) {     // a is positive
        if (b > 0) { // a and b are positive
            if (a > (INT_MAX / b)) {
                return 1;
            }
        } else { // a positive, b nonpositive
            if (b < (INT_MIN / a)) {
                return 1;
            }
        }            // a positive, b nonpositive
    } else {         // a is nonpositive
        if (b > 0) { // a is nonpositive, b is positive
            if (a < (INT_MIN / b)) {
                return 1;
            }
        } else { // a and b are nonpositive
            if ((a != 0) && (b < (INT_MAX / a))) {
                return 1;
            }
        } // End if a and b are nonpositive
    }     // End if a is nonpositive
    return 0;
}

unsigned int temp_u1 = 4294967168;
int temp_i1 = -128;
unsigned int temp_u2 = -128;

void test_int()
{
  printf("test_int():\n");
  unsigned int u1 = 4294967168;
  int i1 = -128;
  unsigned int u2 = -128;
  int i2 = 4294967168;
  printf("%d:", -128);show_int(-128);
  printf("u1:%u:", u1);show_int(u1);
  printf("i1:%d:", i1);show_int(i1);
  printf("u2:%u:", u2);show_int(u2);
  printf("i2:%d,%u:", i2, i2);show_int(i2);
  printf("%u:", -1);show_int(-1);
  printf("%d:", 127);show_int(127);
  printf("The max/min int data is %ld,%ld.\n", INT_MAX, INT_MIN);
}

void test_cmp()
{
  printf("test_cmp():\n");
  int a = -1;
  if (a < 2)printf("-1 < 0\n");
  if ((unsigned)a < 2)printf("-1u < 2\n");

}

void test_add_sub()
{
  printf("test_add_sub():\n");
  unsigned int u1 = 4294967168;
  int i1 = -128;
  unsigned int u2 = -128;

  int a1 = i1 + 1;
  int a2 = u1 + 1u;
  printf("a1:%d,%u", a1, a1);show_int(a1);
  printf("a2:%d,%u", a2, a2);show_int(a2);
  int a3 = i1 - 1;
  int a4 = u1 - 1u;
  printf("a3:%d,%u", a3, a3);show_int(a3);
  printf("a4:%d,%u", a4, a4);show_int(a4);

  long long a5 = 7294967168;
  long long a6 = a5 + 7294967161;
  printf("a5:%lld,%llu", a5, a5);show_long(a5);
  printf("a6:%lld,%llu", a6, a6);show_long(a6);

  int a7 = i1 + 10000;
  int a8 = u1 + 10000;
  long long a9 = u1 + 10000;
  long long a10 = (long long)u1 + 10000;
  printf("a7:%d,%u", a7, a7);show_int(a7);
  printf("a8:%d,%u", a8, a8);show_int(a8);
  printf("a9:%lld,%llu", a9, a9);show_long(a9);
  printf("a10:%lld,%llu", a10, a10);show_long(a10);

  printf("u1 + 10000u is overflow %d\n", unsigned_int_add_overflow(u1, 10000u));
  printf("u1 + 1u is overflow %d\n", unsigned_int_add_overflow(u1, 1u));
  printf("i1 + 10000 is overflow %d\n", signed_int_add_overflow(i1, 10000));

}

void test_mul_div()
{
  printf("test_mul_div():\n");
  unsigned int u3 = 4294967166;
  printf("u3:%d\n", u3);
  int i3 = -130;
  int u4 = 2;

  int a1 = i3 * u4;
  printf("a1:%d,%u", a1, a1);show_int(a1);
  unsigned int a2 = u3 * (unsigned int)u4;
  printf("a2:%d,%u", a2, a2);show_int(a2);
  long long al3 = (long long)u3 * u4;
  printf("al3:%lld", al3);show_long(al3);

  printf("-2147483643 * 2 is overflow %d\n", signed_int_multiply_overflow(-2147483643, 2));
  printf("i3 * u4 is overflow %d\n", signed_int_multiply_overflow(i3, u4));
  printf("u3 * u4 is overflow %d\n", unsigned_int_multiply_overflow(u3, u4));
  printf("429496716u * 2u is overflow %d\n", unsigned_int_multiply_overflow(429496716u, 2u));

  int a = 5;
  int b = 3;
  printf("a/b:%d\n", a/b);

  int a3 = i3 / u4;
  unsigned int a4 = u3 / u4;
  printf("a3:%d,%u", a3, a3);show_int(a3);
  printf("a4:%d,%u", a4, a4);show_int(a4);
  long long a5 = 8589934332;
  long long a6 = a5/u4;
  printf("a5:%lld,%llu", a5, a5);show_long(a5);
  printf("a6:%lld,%llu", a6, a6);show_long(a6);

}

void test_mul_long()
{
  printf("test_mul_long():\n");
  long long i3 = -100147483644;
  show_long(i3);
  int u4 = 3;

  long long a2 = i3 * u4;
  printf("a2:%lld,%llu,0x%llx\n", a2, a2, a2);
  printf("i3:0x%x,%x\n", -24,-1363235836);
  //esi = -24*3;
  //ecx=0*-1363235836
  //ecx=ecx+esi=
  //eax=3*-1363235836
  //ecx=ecx+%edx
}

void test_mul_div1()
{
  printf("test_mul_div1():\n");
  int i = 3;
  int a = i * 5;
  printf("a:%d\n", a);
  i = 7;
  int b = i / 4;
  i = -14;
  int c = i / 4;
  printf("b:%d,c:%d\n", b, c);

}

void test_cast()
{
  printf("test_cast():\n");
  int i = 4294967295;
  int j = 4;
  int aa = i*j;
  long long a = i*j;
  long long b = (long long)i*j;
  long long c = 4294967295U*4;
  long long d = 4294967295*4;
  printf("aa:%d", aa);show_int(aa);
  printf("a:%lld", a);show_long(a);
  printf("b:%lld", b);show_long(b);
  printf("c:%lld", c);show_long(c);
  printf("d:%lld", d);show_long(d);
  if(-1 < 0) puts("-1 < 0");
  if(-1 < 0u) puts("-1 < 0u");
  if((long)-1 < (unsigned int)0) puts("(long)-1 < (unsigned int)0");
  if (2147483647 > (int)2147483648U) puts("2147483647 > (int) 2147483648U");
  int dd = -2147483648;
  printf("%d,%d,%d\n", dd, -2147483648,7);
  printf("%d,%d,%d\n", dd, -2147483647-1,dd);

  unsigned char e = 255;
  unsigned char f = 5;
  int g = e+f;
  printf("g:%d", g);show_int(g);
  unsigned int a1 = 1;
  signed int b1 = -2;
  if(a1 + b1 > 0)
      puts("a1 + b1 is larger than 0");
  unsigned short a2 = 1;
  signed short b2 = -2;
  if(a2 + b2 > 0)
      puts("a2 + b2 is larger than 0"); // will not print

  int i1 = 32768;
  short si = (short) i1;
  int j1 = si;
  show_int(i1);
  printf("i1:%d,si:%hd,0x%hx,j1:%d,0x%x\n", i1, si, si, j1, j1);

}

int main(int argc, char *argv[])
{
  check_endian();
  test_int();
  test_cmp();
  test_add_sub();
  test_mul_div();
  test_mul_long();
  test_mul_div1();
  test_cast();

  return 0;
}
