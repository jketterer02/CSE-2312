#include <stdlib.h>   // EXIT_ macro
#include <stdio.h>    // printf
#include <stdint.h>   // C99 uintX_t and intX_t types

extern void binToString(char str[], int32_t x);

int main(void)
{
    char str[33];
    int32_t convertMe = -981342591;
    int32_t tryagain = 0x3F0F0F42;

    binToString(str, convertMe);
    printf("The binary string is: %s\n", str);
    binToString(str, tryagain);
    printf("The binary string is: %s\n", str);

}
