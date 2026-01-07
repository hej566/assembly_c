#include <stdio.h>
#include <unistd.h>
#include <stdlib.h>
#include <string.h>
#include <signal.h>
#include <pthread.h>
#include <sys/syscall.h>

char message[] = "Hello World";

pid_t gettid()
{
  return syscall(SYS_gettid);
}

static void pr_ids(char* name)
{
  printf("%s: pid = %ld ,tid = %ld, ppid = %ld, pgrp = %ld\n", name, (long) getpid(), (long)gettid(), (long) getppid(),
      (long) getpgrp());
  fflush(stdout);
}

void sigcb(int signo) {
    switch (signo) {
    case SIGHUP:
        pr_ids("Get a signal -- SIGHUP");
        break;
    case SIGINT:
        pr_ids("Get a signal -- SIGINT");
        break;
    case SIGQUIT:
        pr_ids("Get a signal -- SIGQUIT");
        break;
    }
    return;
}

void *thread_function(void *arg) {
//  struct sigaction act;
//  act.sa_handler = sigcb;
//  sigemptyset(&act.sa_mask);
//  act.sa_flags = 0;
//  sigaction(SIGQUIT, &act, 0);

//  sigset_t mask_one;
//  sigemptyset(&mask_one);
//  sigaddset(&mask_one, SIGINT);
//  sigprocmask(SIG_BLOCK, &mask_one, NULL);

    pr_ids("thread_function is running.");
    while(1) sleep(3);
    strcpy(message, "Bye!");
    pthread_exit("Thank you for the CPU time");
}


int main() {

  struct sigaction act;
  act.sa_handler = sigcb;
  sigemptyset(&act.sa_mask);
  act.sa_flags = 0;
  sigaction(SIGINT, &act, 0);

  if (fork() == 0) {
    struct sigaction act;
    act.sa_handler = sigcb;
    sigemptyset(&act.sa_mask);
    act.sa_flags = 0;
    sigaction(SIGHUP, &act, 0);
    pr_ids("child...");
    while(1) sleep(3);
    exit(0);
  }


    int res;
    pthread_t a_thread;
    void *thread_result;
    res = pthread_create(&a_thread, NULL, thread_function, (void *)message);
    if (res != 0) {
        perror("Thread creation failed");
        exit(EXIT_FAILURE);
    }
    pr_ids("Waiting for thread to finish...");

//    sigset_t mask_one;
//    sigemptyset(&mask_one);
//    sigaddset(&mask_one, SIGINT);
//    sigprocmask(SIG_BLOCK, &mask_one, NULL);

    res = pthread_join(a_thread, &thread_result);
    if (res != 0) {
        perror("Thread join failed");
        exit(EXIT_FAILURE);
    }
    printf("Thread joined, it returned %s\n", (char *)thread_result);
    printf("Message is now %s\n", message);
    exit(EXIT_SUCCESS);
}


