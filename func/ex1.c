#include <stdio.h>
#include <string.h>

/*
 *  编写一个程序,先提示用户输入姓,然后提示用户输入名。在一行打
    印用户输入的姓和名,下一行分别打印姓和名的字母数。字母数要与相应姓和名的结尾对齐,
    接下来,再打印相同的信息,但是字母个数与相应姓和名的开头对齐,
    提示:strlen(fname)//获取字符串长度
    例如:
    $ ./a.out
    Please enter your first name: adasdasdasdasdasd
    Please enter your last name: dasdasdd
    adasdasdasdasdasd dasdasdd
                   17        8
    adasdasdasdasdasd dasdasdd
    17                8
    $ ./a.out
    Please enter your first name: Chen
    Please enter your last name: Jiayi
    Chen Jiayi
       4     5
    Chen Jiayi
    4    5
 */

int main(void)
{
    int x, y;
    char fname[20], lname[20];

    printf("Please enter your first name: ");
    scanf("%19s", fname);
    printf("Please enter your last name: ");
    scanf("%19s", lname);
    x = strlen(fname);
    y = strlen(lname);
    printf("%s %s\n", fname, lname);
    printf("%*d %*d\n", x, x, y, y);
    printf("%s %s\n", fname, lname);
    printf("%-*d %-*d\n", x, x, y, y);

    return 0;
}
