extern "C" unsigned int strlen(const char *);

void strRev(char *text)
{
    char *last = text + strlen(text) - 1;
    while (text < last) {
        char first = *text;
        *text++ = *last;
        *last-- = first;
    }
}
