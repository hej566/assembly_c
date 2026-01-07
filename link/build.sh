gcc -c main.c -o main.o -m32 -g -fno-pic

gcc -c b.c -o b.o -m32 -g -fno-pic
gcc -c b1.c -o b1.o -m32 -g -fno-pic

gcc -c a.c -o a.o -m32 -g -fno-pic
gcc -c a2.c -o a2.o -m32 -g -fno-pic
gcc -c a1.c -o a1.o -m32 -g -fno-pic

ld main.o a.o a2.o a1.o b.o b1.o -T user.ld -m elf_i386
#gcc main.o a.o a2.o a1.o b.o b1.o -m32 -no-pie






