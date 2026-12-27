// FLAGS: -fno-strict-aliasing -fsigned-char
// Replaces every occurrence of a character and returns the number replaced.
int ReplaceChar(char *text, char from, char to)
{
    int count = 0;
    while (*text) {
        if (*text == from) {
            *text = to;
            ++count;
        }
        ++text;
    }
    return count;
}
