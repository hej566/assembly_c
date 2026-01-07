
int a = 5;
static int sta_a = 5;
int big = 5;
const int ac = 3;

int com_var;
static int bss_var1;
int bss_var = 0;
int com_var2;
static int bss_var2 = 0;

static int* p = &sta_a;

static int ad = 7;

extern int a1;
void set_a1();
extern int a2;
void set_a2();


void set_a()
{
  bss_var1 = 2;
  a = 5;
  a2 = 7;
  set_a2();
  a1 = 1;
  set_a1();
  set_a1();
  ad = 9;
  com_var = 2;
}

static void set_sta_a()
{
  sta_a = 5;
}

void set_big()
{
  big = 5;
  set_a();
  set_sta_a();
}


