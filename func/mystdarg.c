#include <stdio.h>
#include <stdarg.h>

void myprintf(const char *format, ...)
{
  va_list ap;
  char c;

  va_start(ap, format);
  while (c = *format++) {
    switch (c) {
    case 'd': {
      int l = va_arg(ap, int);
      fprintf(stdout,"%d",l);
      break;
    }
    case 's': {
      char *p = va_arg(ap, char*);
      fputs(p, stdout);
      break;
    }
    case '%':
    break;
    default:
      putchar(c);
    }
  }
  va_end(ap);
}

int main()
{
  myprintf("%s,%s,%d\n", __func__,__FILE__,__LINE__);
  return 0;
}

