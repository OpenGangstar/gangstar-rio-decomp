// FLAGS: -fsigned-char
extern "C" unsigned int strlen(const char *text);

extern "C" int tolower(int character);

char *StrToLower(char *text)
{
    int length = strlen(text);
    for (int i = 0; i < length; i++)
        text[i] = tolower(text[i]);
    return text;
}
