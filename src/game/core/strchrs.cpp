// FLAGS: -O3 -fsigned-char
extern "C" unsigned int strlen(const char *text);

// Returns the first character of text that also occurs in characters.
char *strchrs(char *text, const char *characters)
{
    int textLength = strlen(text);
    int characterCount = strlen(characters);
    for (int i = 0; i < textLength; ++i) {
        for (int j = 0; j < characterCount; ++j) {
            if (characters[j] == text[i])
                return text + i;
        }
    }
    return 0;
}
