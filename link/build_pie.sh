gcc -c main.c -o main.o -g -fPIE

gcc -c b.c -o b.o -g -fPIE
gcc -c b1.c -o b1.o -g -fPIE
ar -rc libb.a b.o b1.o

gcc -c a.c -o a.o -g -fPIE
gcc -c a2.c -o a2.o -g -fPIE
gcc -c a1.c -o a1.o -g -fPIE
ar -rc liba.a a.o a2.o a1.o

gcc -fPIC -shared b1.c -o libb1.so -g
gcc -fPIC -shared b.c -o libb.so -g libb1.so
gcc -fPIC -shared a1.c -o liba1.so -g libb1.so
gcc -fPIC -shared a.c a2.c -o liba.so -g liba1.so

export LD_LIBRARY_PATH=.
gcc main.o a.o a2.o a1.o b.o b1.o -pie
#gcc main.o libb.a liba.a libb.a -o aa.out
gcc main.o liba.so libb.so -o aso.out -g -pie



#-fno-pic   -fno-PIE    -no-pie






