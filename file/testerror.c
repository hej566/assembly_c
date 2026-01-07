#include <unistd.h>
#include <sys/stat.h>
#include <fcntl.h>
#include <wait.h>
#include <stdlib.h>
#include <stdio.h>
#include <string.h>
#include <errno.h>

int
main(int argc, char *argv[])
{
  fprintf(stderr, "EACCES: %s\n", strerror(EACCES));
  errno = ENOENT;
  perror(argv[0]);

  int fd = open("draft1.txt", O_RDWR);
  if (fd < 0) {
    perror("open draft1.txt");
    exit(1);
  }

  exit(0);
}
