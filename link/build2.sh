gcc -c main.c -o main.o -m32 -g -fno-pic

gcc -c b.c -o b.o -m32 -g -fno-pic
gcc -c b1.c -o b1.o -m32 -g -fno-pic
ar -rc libb.a b.o b1.o

gcc -c a.c -o a.o -m32 -g -fno-pic
gcc -c a2.c -o a2.o -m32 -g -fno-pic
gcc -c a1.c -o a1.o -m32 -g -fno-pic
ar -rc liba.a a.o a2.o a1.o

gcc-7 -fPIC -shared b1.c -o libb1.so -g -m32
gcc-7 -fPIC -shared b.c -o libb.so -g libb1.so -m32
gcc-7 -fPIC -shared a1.c -o liba1.so -g libb1.so -m32
gcc-7 -fPIC -shared a.c a2.c -o liba.so -g liba1.so -m32

ld main.o a.o a2.o a1.o b.o b1.o -T user.ld -m elf_i386
#gcc main.o a.o a2.o a1.o b.o b1.o -m32
gcc-7 main.o libb.a liba.a libb.a -o aa.out -m32
gcc-7 main.c liba.so libb.so -o aso.out -m32 -g -L .

#export LD_LIBRARY_PATH=.

#-fno-pic   -fno-PIE    -no-pie






