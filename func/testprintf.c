#include <stdio.h>

int hour = 23;
short a = 34;
unsigned int b = 33;
long c = 11;
long long m = 2324;
char letter = 't';
float price = 2.5;
double num = 123.45622;
char* p = "adbdsdf";

void printfx()
{
    printf("printfx-----------\n");
//  a.打印一个字段宽度与位数相同的十进制整数 %d
//  b.打印一个形如8A、字段宽度为4的十六进制整数 %4X
//  c.打印一个形如232.346、字段宽度为10的浮点数 %10.3f
//  d.打印一个形如2.33e+002、字段宽度为12的浮点数 %12.2e
//  e.打印一个字段宽度为30、左对齐的字符串 %-30s
    printf("%d,%4X,%10.3f,%12.2e,%-30s\n",100,0x8A,232.346,2.33e+002, "abcde");
//  a.打印字段宽度为15的unsigned long类型的整数 %15lu
//  b.打印一个形如0x8a、字段宽度为4的十六进制整数 %#4x
//  c.打印一个形如2.33E+02、字段宽度为12、左对齐的浮点数 %-12.2E
//  d.打印一个形如+232.346、字段宽度为10的浮点数 %+10.3f
//  e.打印一个字段宽度为8的字符串的前8个字符 %8.8s
    printf("%15lu,%#4x,%-12.2E,%+10.3f,%8.8s\n",100lu,0x8A,2.33E+02,+232.346, "abcdefghijk");
//  a.打印一个字段宽度为6、最少有4位数字的十进制整数 %6.4d
//  b.打印一个在参数列表中给定字段宽度的八进制整数 %*o
//  c.打印一个字段宽度为2的字符 %2c
//  d.打印一个形如+3.13、字段宽度等于数字中字符数的浮点数 %+0.2f
//  e.打印一个字段宽度为7、左对齐字符串中的前5个字符 %-7.5s
    printf("%6.4d,%*o,%2c,%+0.2f,%-7.5s\n",100,20,012,'a',+3.13, "abcdefghijk");
}

void scanfx()
{
  printf("scanfx-----------\n");
  int dalmations;
  scanf("%d", &dalmations);//101
  float kgs, share;
  scanf("%f%f", &kgs, &share);//22.32 8.34E−09234
  char pasta[20];
  scanf("%s", pasta);//linguini
  char action[20];
  int value;
  scanf("%s %d", action, &value);//catch 22
  scanf("%*s %d", &value);//catch 22 (但是跳过catch)
}

int main()
{
  printf("func_test sizeof_int:%u,sizeof_char:%u,sizeof_short:%u,sizeof_int:%u,sizeof_long:%u,sizeof_float:%u,sizeof_double:%u\n"
, sizeof(hour), sizeof(char), sizeof(short), sizeof(int), sizeof(long), sizeof(float), sizeof(double));

  printf("func_test int:%d,char:%c,short:%hd,long:%ld,longlong:%lld,float:%f,double:%f,point:%p,string:%s\n"
, hour, letter, a, c, m, price, num, p, p);

  printf("a=%ho, b=%o, b=%#o, c=%lo\n", a, b, b, c);  //以八进制形似输出
  printf("a=%hd, b=%d, c=%ld\n", a, b, c);  //以十进制形式输出
  printf("a=%hx, b=%x, b=%#x, c=0x%lx\n", a, b, b, c);  //以十六进制形式输出（字母小写）
  printf("a=%hX, b=%X, c=%lX\n", a, b, c);  //以十六进制形式输出（字母大写）

  printf("%5d,%1d\n", a, a); //设置宽度
  printf("%05d\n", a); //设置宽度0填充
  printf("%.5d\n", a); //设置精度
  printf("%-5d\n", a);  //设置空格在右边
  printf("%f,%11f,%11.3f,%011.3f,%.2f\n", price, price, price, price, price);  //设置宽度精度
  printf("%s,%10s,%3s,%.3s,%10.3s\n", p,p,p,p,p);
  printf("%*.*f\n", 12,3, num);//参数设置宽度精度
  printf("%*.*f\n", 2,1, num);
  printf("%*.2f\n", 2, num);

  printfx();
  scanfx();

  return 0;
}


