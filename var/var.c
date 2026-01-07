
int hour = 23,min = 0xa2;
short a = 0b1010110;  //二进制数字
int b = 02713;  //八进制数字
long c = 0X1DAB83;  //十六进制数字
int se_bss;
int se_b = 0;
const int const_var = 3;
char letter = 't';
char letter2 = 't'+2;
unsigned char letter3 = 3;
long time = 234556;
long long time1 = 234556678;
short date = 2;
unsigned day = 25;
float price = 2.5;
double num = 3.456;
int num1 = 5*3;
unsigned char num3 = 6+5;

// int 1x = 1; //error
// int char = 2; //error
// int _ab$ = 2; //error

//unsigned char num2 = num1+2; // error
//hour = 2; // error

extern int local_var;
extern int global_var;

int main()
{
  //const_var = 3; //error

  //local_var = 3; //error
  global_var = 4;

  //fb = 5; //error

  return 0;
}

int fb = 2;
void funcx() {
	fb = 3;
}


