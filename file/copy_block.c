#include <unistd.h>
#include <sys/stat.h>
#include <fcntl.h>
#include <stdlib.h>

int main()
{
    char block[1024]; 
    int in, out; 
    int nread;
    // Lab1,your code here
    // read all bytes from file.in and write to a new file file.out,
    // use open/read/write syscall only.
    // each read/write 1024 bytes.
    in = open("file.in", O_RDONLY); 
    out = open("file.out", O_WRONLY|O_CREAT, S_IRUSR|S_IWUSR);
    while((nread = read(in,block,sizeof(block))) > 0)
        write(out,block,nread);

    exit(0);
}

