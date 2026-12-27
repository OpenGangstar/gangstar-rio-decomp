// FLAGS: -O3 -fno-strict-aliasing
extern "C" unsigned int strlen(const char *text);
extern "C" char *strcpy(char *destination, const char *source);

class ScopedCStr {
public:
    ScopedCStr(const char *source);
    ~ScopedCStr();

private:
    char *text;
};

ScopedCStr::ScopedCStr(const char *source) : text(0)
{
    text = new char[strlen(source) + 1];
    strcpy(text, source);
}

ScopedCStr::~ScopedCStr()
{
    if (text)
        delete[] text;
    text = 0;
}
