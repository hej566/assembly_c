#include "stdio.h"

enum week{ Mon=1, Tues, Wed, Thurs, Fri, Sat, Sun };

void switch_week(enum week day)
{
  switch(day){
      case Mon: puts("Monday"); break;
      case Tues: puts("Tuesday"); break;
      case Wed: puts("Wednesday"); break;
      case Thurs: puts("Thursday"); break;
      case Fri: puts("Friday"); break;
      case Sat: puts("Saturday"); break;
      case Sun: puts("Sunday"); break;
      default: puts("Error!");
  }
}

int main()
{
  enum week day = Fri;
  switch_week(day);
  int a = day;
  day = 20;
  int b = Sat;
  switch_week(day);
  printf("%d,%d,%d\n", day, a, b);

  return 0;
}


