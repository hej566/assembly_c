#include <stdio.h>

int a[64] = {1,2};
int b[64] = {1,4};
int c[64];

int main()
{
 for(int i=0;i<64;i++)
  c[i] = a[i]+b[i];
}
