#include <signal.h>
#include <unistd.h>
#include <stdio.h>
#include <string.h>

__sighandler_t mysignal(int __sig, __sighandler_t __handler)
{
  struct sigaction act = { __handler, 0, 0, 0 };
  sigaction(__sig, &act, 0);
  return __handler;
}

void write_file(char* str)
{
  FILE *fp;
  long pid = (long) getpid();
  char file[125] = {0};
  sprintf(file, "%ld.txt",pid);
  if( (fp=fopen(file, "w+")) == NULL ){
      puts("Fail to open file!");
      return;
  }

  fwrite(str, 1, strlen(str), fp);

  fclose(fp);
}

void sigcb(int signo) {
    switch (signo) {
    case SIGHUP:
        printf("Get a signal -- SIGHUP pid:%ld\n", (long) getpid());
        write_file("Get a signal -- SIGHUP");
        break;
    case SIGINT:
        printf("Get a signal -- SIGINT pid:%ld\n", (long) getpid());
        //sleep(5);
        write_file("Get a signal -- SIGINT");
        break;
    case SIGQUIT:
        printf("Get a signal -- SIGQUIT pid:%ld\n", (long) getpid());
        break;
    }
    return;
}

int main() {
//    signal(SIGHUP, sigcb);
//    mysignal(SIGQUIT, sigcb);
//
//    sigset_t mask_all;
//    sigfillset(&mask_all);
//    struct sigaction act;
//    act.sa_handler = sigcb;//SIG_IGN
//    sigemptyset(&act.sa_mask);
//    act.sa_flags = 0;
//    //act.sa_mask = mask_all;
//    sigaction(SIGINT, &act, 0);

    for (;;) {
      //printf("sleep:%d\n",sleep(2));
    }
}
