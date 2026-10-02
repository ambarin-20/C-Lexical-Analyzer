#include <stdio.h>
#include <math.h>

int main()
{
    int a = 10;
    float b = 20.5;
    char ch = 'A';

    printf("Hello World");

    if (a >= 10 && b != 0)
    {
        a = a + 5;
        b = b * 2;

        a += 2;
        a++;

        a = a & 1;
        a = a | 2;

        a = a << 1;
        a = a >> 1;
    }

    a = (a > 5) ? 100 : 50;

    return 0;
}
