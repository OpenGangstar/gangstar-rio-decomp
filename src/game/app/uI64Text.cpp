// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector

// Decimal text of 64-bit numbers.

typedef unsigned int size_t;
extern "C" {
void *memset(void *memory, int value, size_t size);
char *strcpy(char *to, const char *from);
double pow(double base, double exponent);
}

extern "C" void uI64ToChar(char *text, size_t size, unsigned long long value)
{
    memset(text, 0, size);
    char *digits = (char *)__builtin_alloca(size);
    if (value == 0) {
        *text = '0';
        return;
    }
    while (value != 0) {
        strcpy(digits, text);
        *text = value % 10 + '0';
        strcpy(text + 1, digits);
        value /= 10;
    }
}

extern "C" void charToUI64(unsigned long long *value, int length, const char *text)
{
    *value = 0;
    for (int i = 0; i < length; ++i)
        *value += (text[i] - '0') * pow(10.0, length - 1 - i);
}
