#include <stdlib.h>
#include <sys/mman.h>
#include <fcntl.h>
int main(void) {
	char *p;
	int fd = open("draft1.txt", O_RDWR);
	if (fd < 0) {
		perror("open draft1.txt");
		exit(1);
	}
	p = mmap(NULL, 6, PROT_WRITE, MAP_SHARED, fd, 0);
	if (p == MAP_FAILED) {
		perror("mmap");
		exit(1);
	}
	close(fd);
	p[0] = 'a';p[1] = 'b';p[2] = 'c';p[3] = 'd';
	munmap(p, 6);
	return 0;
}
