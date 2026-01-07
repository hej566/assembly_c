LD_LIBRARY_PATH=.
gcc -shared -fPIC -o libfoo.so fred.c bill.c
gcc -shared -fPIC -o libboo.so bill.c
gcc -shared -fPIC -o libfoo.so.1.0.2 fred.c -Wl,-soname,libfoo.so.1
gcc -o program program.c -lfoo -Wl,-rpath,/home/linux/wind_linuxc/lib -L.
gcc -o program program.c libfoo.so
gcc -rdynamic -o program1 program1.c -ldl
