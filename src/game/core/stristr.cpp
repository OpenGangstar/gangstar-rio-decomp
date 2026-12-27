// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
extern "C" int tolower(int character);

// Case-insensitive strstr.
char *stristr(const char *text, const char *wanted)
{
    if (*wanted == '\0')
        return const_cast<char *>(text);

    for (; *text != '\0'; ++text) {
        const char *t = text;
        const char *w = wanted;
        while (*t != '\0' && *w != '\0' && tolower(*t) == tolower(*w)) {
            ++t;
            ++w;
        }
        if (*w == '\0')
            return const_cast<char *>(text);
    }
    return 0;
}
