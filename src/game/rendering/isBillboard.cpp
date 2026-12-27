// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
char *stristr(const char *text, const char *wanted);

// Some assets carry the misspelt name.
bool isBillboard(const char *name)
{
    return stristr(name, "billboard") || stristr(name, "bilboard");
}
