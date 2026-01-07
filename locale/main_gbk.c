#include <stdio.h>
#include <locale.h>
#include <string.h>
#include <stdlib.h>
#include <stddef.h>
#include <wchar.h>
#include <assert.h>

char* hello2 = "你好";

void test_acsii()
{
  printf("test_acsii():%c,%c,%c,%c,%s,\t%s\n", 128, 43, '\x2b', '\053', "\x61\x62\x63", "\141\142\143");
}

void test_utf8()
{
  printf("test_utf8():%s, %s, %s,%lu\n", "你好", "\344\275\240\345\245\275","\xe4\xbd\xa0\xe5\xa5\xbd",strlen("你好"));
}

//wchar_t h = L'你';
//wchar_t* hello = L"好的\n";
//wchar_t hello1[] = {L'你', L'好', L'\n', 0};
//
//void test_wchar()
//{
//  if (!setlocale(LC_CTYPE, "")) {
//    fprintf(stderr, "Can't set the specified locale! Check LANG, LC_CTYPE, LC_ALL.\n");
//    return;
//  }
//
//  printf("test_wchar LC_CTYPE:%s\n", setlocale(LC_CTYPE, NULL));
//
//  printf("test_wchar:%lc,%ls,%ls,%ls,%lu\n", h, L"你好\n",hello,hello1,wcslen(hello));
//}

void test_locale()
{
  char* p = setlocale(LC_ALL, NULL);
  printf("test_locale:%s\n", p);
}


int main(int argc, char *argv[])
{
  test_acsii();
  test_utf8();
  test_locale();
  //test_wchar();

 return 0;
}
