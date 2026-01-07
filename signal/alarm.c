#include <errno.h>
#include <signal.h>
#include <unistd.h>
#include <stdlib.h>
#include <stdio.h>

void handler(int sig)
{
  static int beeps = 0;

  printf("BEEP\n");
  if (++beeps < 5)
    alarm(1); /* Next SIGALRM will be delivered in 1 second */
  else {
    alarm(0);
    printf("BOOM!\n");
    exit(0);
  }
}

int main()
{
  signal(SIGALRM, handler); /* Install SIGALRM handler */
  alarm(1); /* Next SIGALRM will be delivered in 1s */

  while (1) {
    ; /* Signal handler returns control here each time */
  }
  exit(0);
}
/* $end alarm */
