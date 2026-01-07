#include <unistd.h>
#include <sys/stat.h>
#include <fcntl.h>
#include <wait.h>
#include <stdlib.h>
#include <stdio.h>

int main(int argc, char* argv[])
{
    char block[1024] = {0};
    char block1[1024] = {0};
    int fd;

    if (argc != 2) {
      write(2, "Usage: ./dup file_name\n", 26);
      return 0;
    }
    
    fd = open(argv[1], O_RDONLY);
    if (fork()==0) {
        read(fd,block,4);
        printf("%s\n", block);
        exit(0);
    }

    wait(NULL);
    read(fd,block1,4);
    printf("%s\n", block1);
    
    close(fd);
    exit(0);
}

