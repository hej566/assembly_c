//gcc -c -DMACHINE=8086 macro.c

#if MACHINE == 68000
    int x1;
#elif MACHINE == 8086
    long x2;
#else    /* all others */
    int x3;
#endif

#define X 3  /* X is 3 */

#ifdef X
#undef X
#define X 2 /* X is 2 */
#endif

//#define x
#define y 0
#define VERSION  2
#if defined x || y || VERSION < 2
    int z;
#endif

#if defined x && y && VERSION < 2
    int z;
#endif

#if 0
    int z;
#endif

#define MUL(a, b) a*b
#define MUL1(a, b) (a)*(b)

#define device_init_wakeup(dev,val) \
        do { \
                device_can_wakeup(dev) = !!(val); \
                device_set_wakeup_enable(dev,val); \
        } while(0)

//#define device_init_wakeup(dev,val) \
//                device_can_wakeup(dev) = !!(val); \
//                device_set_wakeup_enable(dev,val);


//#define device_init_wakeup(dev,val) \
//                { device_can_wakeup(dev) = !!(val); \
//                device_set_wakeup_enable(dev,val); }


#define SUM 2
#define STR(s) #s
#define CONCAT(a, b) a##b
#define CONCAT1(b) a##b
#define sh(x) printf("n" #x "=%d, or %d\n",n##x,alt[x])
#define sub_z  26
#define showlist(...) printf(__VA_ARGS__)
#define showlist1(...) printf(#__VA_ARGS__)
#define report(test, ...) ((test)?printf(#test):\
  printf(__VA_ARGS__))

#define FOO() foo
#define FOO1(a) foo##a
#define FOO2(a, b, c) a##b##c
#define FOO3(a, ...) a##__VA_ARGS__
#define DEBUGP(format, ...) printk(format, ## __VA_ARGS__)

int main()
{
  int k = X;
  float d = SUM;
  k = MUL(a,b);
  k = MUL(a+b,a-b);

  if (k > 0)
    device_init_wakeup(d, v);
  else
    k = 2;

  STR(hello          world);

  CONCAT(con, cat);
  CONCAT1(cat);

  sh(sub_z);

  showlist("x is %d but y is %d", x, y);
  showlist1(The first, second, and third items.);
  report(x>y, "x is %d but y is %d", x, y);

  FOO();
  FOO1(bar);
  FOO1();
  FOO2(1,2,3);
  FOO2(1,2,);
  FOO2(1,,3);
  FOO2(,,3);
  FOO3(1);
  FOO3(1,2,3);

  DEBUGP("info no. %d", 1);
  DEBUGP("info");

  printf("%s,%s,%d\n", __func__,__FILE__,__LINE__);

  return 0;
}

