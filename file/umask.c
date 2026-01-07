#include <unistd.h>
#include <sys/stat.h>
#include <fcntl.h>
#include <stdlib.h>

int main()
{
    int out;

    out = open("file.out", O_WRONLY|O_CREAT, 0777);


    exit(0);
}

