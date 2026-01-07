#include <unistd.h>
#include <stdio.h>
#include <stdlib.h>

int main()
{
	char *const ps_envp[] ={"PATH=/bin:/usr/bin","TERM=console", NULL};

    printf("Running showenv with execlp\n");
    execle("./showenv", "showenv", NULL,ps_envp);
    printf("Done.\n");
    exit(0);
}
