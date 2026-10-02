int arr[5];
int x = 20;
int y = 4;

x -= y;
x *= y;
x /= y;
x %= y;

x &= y;
x |= y;
x ^= y;

x <<= 1;
x >>= 1;

if (x <= y || x == 0)
{
    x--;
    y = ~y;
    x = x ^ y;
    continue;
}