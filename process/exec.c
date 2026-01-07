#include <unistd.h>
#include <stdio.h>
#include <stdlib.h>

int main()
{
    pid_t pid;
	char *message;
	int n;
	int exit_code;

	pid = fork();
	if (pid == -1) {
		return -1;
	}

	if (pid == 0) {
	    char *const ps_argv[] ={"ps", "-o","pid,ppid,pgrp,session,tpgid,comm", NULL};
	    char *const ps_envp[] ={"PATH=/bin:/usr/bin","TERM=console", NULL};
	//    execlp("ps", "ps", "ax", 0);
	//    execl("/bin/ps", "ps", "-o","pid,ppid,pgrp,session,tpgid,comm", NULL);
	//    execv("/bin/ps", ps_argv);execle("/bin/ps", "ps", "-o","pid,ppid,pgrp,session,tpgid,comm", NULL, ps_envp);
	    execve("/bin/ps", ps_argv, ps_envp);
	//    execlp("ps", "ps", "-o","pid,ppid,pgrp,session,tpgid,comm", NULL);
	//    execvp("ps", ps_argv);
	} else {
		int stat_val;
		pid_t child_pid;

		child_pid = wait(&stat_val);

		printf("Child has finished: PID = %d\n", child_pid);
		if(WIFEXITED(stat_val))
			printf("Child exited with code %d\n", WEXITSTATUS(stat_val));
		else
			printf("Child terminated abnormally\n");
	}
}
