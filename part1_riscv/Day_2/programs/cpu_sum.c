void main(void)
{
    volatile int n = 9;
    int sum = 0;

    for (int i = 1; i <= n; i++)
        sum += i;

    *(volatile unsigned int *)0x3fc = sum;

    while (1);
}
