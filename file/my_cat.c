#include <unistd.h>
#include <sys/stat.h>
#include <fcntl.h>
#include <stdlib.h>

int main(int argc, char* argv[])
{
    char block[1024]; 
    int in, out; 
    int nread;

    if (argc != 2) {
      write(2, "Usage: ./my_cat file_name\n", 26);
      return 0;
    }
        
    // Lab1,your code here
    // read all bytes from file of argv[1] and write to stdout,
    // use open/read/write syscall only.
    in = open(argv[1], O_RDONLY);
    //if (lseek(in, 20, SEEK_CUR) == -1)
	//write(2, "can not seek\n", 13);
    while((nread = read(in,block,sizeof(block))) > 0)
        write(1,block,nread);
    
    close(in);
    exit(0);
}

