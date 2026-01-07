
extern int a;
void set_a();
void set_big();

void set_b();

int m = 2;
char m1 = 'a';
const char* str1 = "abcdef";
const char* str2 = "abcd";

int com_var = 0;
static int bss_var1;

int com_var2;

static int m2 = 7;

void set_main(){}

static void set_main1(){}

int main()
{
 int max = a;
 set_a();
 bss_var1 = 2;
 com_var = 3;
 char xx = *str1;

 set_b();

 set_main();
 set_main1();

 m = 3;
 m2 = 8;

 if (m2>0) {m = 4;m2=3;}
 else m = 1;

 //while(1) set_big();

 return 0;
}
