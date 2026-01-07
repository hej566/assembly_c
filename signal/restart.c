#include <setjmp.h>
#include <errno.h>
#include <signal.h>
#include <unistd.h>
#include <stdlib.h>
#include <stdio.h>

sigjmp_buf buf;

void handler(int sig)
{
  siglongjmp(buf, 1);
}

int main()
{
  if (!sigsetjmp(buf, 1)) {
    signal(SIGINT, handler);
    printf("starting\n");
  } else
    printf("restarting\n");

  while (1) {
    sleep(1);
    printf("processing...\n");
  }
  exit(0); /* Control never reaches here */
}

