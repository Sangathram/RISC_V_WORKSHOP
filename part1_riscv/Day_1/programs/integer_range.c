#include <stdio.h>
#include <limits.h>

int main()
{
    printf("Signed 64-bit minimum: %lld\n", LLONG_MIN);
    printf("Signed 64-bit maximum: %lld\n", LLONG_MAX);
    printf("Unsigned 64-bit maximum: %llu\n", ULLONG_MAX);
    return 0;
}
