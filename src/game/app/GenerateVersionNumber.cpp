// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
extern "C" int sprintf(char *destination, const char *format, ...);

char *GenerateVersionNumber(char *version)
{
    sprintf(version, "%d.%d.%d", 1, 1, 5);
    return version;
}
