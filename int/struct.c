#include "stdio.h"

int xxx = 9;

char yyy = 'b';
short zzz = 5;

struct Animal {
  int x, y;
  char* i;
};
struct {
  int x, y;
  char i;
  char j[10];
} z1, z2;

struct Animal1 { int x, y; } z3;

struct Animal1 zz;

struct Animal z4 = { 3, 4 ,"xxss"};
//const int x = 3;
//struct Animal z5 = { x, 4, }; /* z5.x=3, z5.y=4 */
struct Animal z6 = { 3, }; /* z6.x=3, z6.y=0 */
struct Animal z7 = { 0 }; /* z7.x=0, z7.y=0 */
struct Animal z8 = { .y = 4 }; /* z8.x=0, z8.y=4 */
struct Animal z9 = { 3, 4 };

typedef struct Animal _Animal;
typedef struct {
  int x, y;
  char* i;
} _Animal2;

struct {
  char a;
  short b;
  int c;
  char d;
} st = {'a',2,4,'b'};

struct {
  char d;
  char a;
  short b;
  int c;
} st1 = {'b','a',2,4};

struct {
  char a;
  short b;
  int c;
  char d;
} __attribute__((packed)) st2 = {'a',2,4,'b'};

struct {
  char a;
  short b;
  int c;
  char d;
} st3 = {'a',2,4,'b'};

struct bit_type{
  unsigned int one:1;
  unsigned int two:3;
  unsigned int three:10;
  unsigned int four:5;
  unsigned int five:8;
  unsigned int six:8;
};
struct bit_type sbit = { 1, 5, 513, 17, 129, 0x81 };
//                                  10000001   10000001     10001   1000000001   101 1
//                                  10000001 00000100 00001100 01100000 00011011


struct Animal func_struct(struct Animal cs)
{
 printf("func_struct:%d,%d,%s\n",cs.x,cs.y,cs.i);
 cs.x = 6;
 cs.y = 7;
 cs.i = "xxx";
 return cs;
}

void func_struct1(struct Animal* cs)
{
  printf("func_struct:%d,%d,%s\n",cs->x,cs->y,cs->i);
}

void packed_struct()
{
  printf("st.c:%d,", st.c);
  printf("st2.c:%d,", st2.c);
  printf("size st:%d,st1:%d,st2:%d\n", sizeof(st), sizeof(st1), sizeof(st2));

}

void test_bit_field()
{
  printf("sizeof sbit = %u\n",sizeof(sbit));
  printf("values: s=%u,%u,%u,%u,%u,%u\n", sbit.one, sbit.two, sbit.three, sbit.four, sbit.five, sbit.six);
  struct bit_type sbit2 = { 2, 5, 13, 17, 129, 0x81 };
  printf("sizeof sbit2 = %u\n",sizeof(sbit2));
  printf("values2: s=%u,%u,%u,%u,%u,%u\n", sbit2.one, sbit2.two, sbit2.three, sbit2.four, sbit2.five, sbit2.six);
}


int main()
{
  const int x = 3;
  struct Animal z5 = { x, 4, }; /* z5.x=3, z5.y=4 */

  struct Animal z10 = z9;
  z5 = z10;

  _Animal z11;
  //z11 = { 3, 4 }; // erro

  struct segment {
    struct Animal start;
    struct Animal end;
  };

  struct segment s1 = {{ 1, 2 }, { 4, 6 }};
  struct segment s2 = { 1, 2, 4, 6 };

  struct segment s = { .start.x = 1, .end.x = 2 };
  s.start.x = 1;
  s.start.y = 2;

  struct Animal* z12 = &z11;
  z12->x = 2;
  z12->y = 4;

  z11 = func_struct(z11);
  func_struct1(z12);

  printf("size struct:%d,%d\n", sizeof(z5), sizeof(struct Animal));
  packed_struct();
  test_bit_field();

  return 0;
}


