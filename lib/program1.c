#include <stdlib.h>
#include <stdio.h>
#include <dlfcn.h>
#define DLL_PATH "./libfoo.so"
typedef void (*func)(int);
typedef void (*func1)();

void set_main()
{
  printf("set_main\n");
}

void dlopen_set_main()
{
  void *dlhandler;
  char *error;
  func1 func = NULL;
  dlhandler = dlopen(0,RTLD_LAZY);
  if(dlhandler == NULL){
      fprintf(stderr,"%s\n",dlerror());
      exit(-1);
  }
  dlerror();
  func = dlsym(dlhandler,"set_main");
  func();
  dlclose(dlhandler);
}

int main()
{
  dlopen_set_main();
  void *dlhandler;
  char *error;
  func func = NULL;
  dlhandler = dlopen(DLL_PATH,RTLD_LAZY);
  if(dlhandler == NULL){
      fprintf(stderr,"%s\n",dlerror());
      exit(-1);
  }
  dlerror();
  func = dlsym(dlhandler,"fred");
  func(7);
  dlclose(dlhandler);
  return 0;
}
