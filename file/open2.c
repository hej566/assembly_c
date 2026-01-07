#include <unistd.h>
#include <sys/stat.h>
#include <fcntl.h>
#include <stdlib.h>
#include <stdio.h>

int main(int argc, char* argv[])
{
    char block[1024] = {0};
    char block1[1024] = {0};
    int fd, fd1;

    if (argc != 2) {
      write(2, "Usage: ./open2 file_name\n", 26);
      return 0;
    }
    
    fd = open(argv[1], O_RDONLY);
    fd1 = open(argv[1], O_RDONLY);

    read(fd,block,4);
    printf("%s\n", block);
    read(fd1,block1,4);
    printf("%s\n", block1);
    
    close(fd);
    close(fd1);
    exit(0);
}

