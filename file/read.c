#include <unistd.h>
#include <sys/stat.h>
#include <fcntl.h>
#include <stdlib.h>
#include <stdio.h>

int main(int argc, char* argv[])
{
    char block[1024] = {0};
    int in, out; 
    int nread;

    if (argc != 2) {
      write(2, "Usage: ./read file_name\n", 26);
      return 0;
    }
    
    in = open(argv[1], O_RDONLY);

    nread = read(in,block,1024);
    printf("%d\n", nread);
    printf("%s\n", block);
    printf("%d\n", strlen(block));
    
    close(in);
    exit(0);
}

