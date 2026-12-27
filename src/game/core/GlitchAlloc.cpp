namespace glitch {
namespace memory {
// Only the two values below are observed; their names follow the tag strings.
enum E_MEMORY_HINT { EMH_BDAE = 1024, EMH_STREAMING = 3072 };
}
}

void *MyGlitchAlloc(unsigned int size, glitch::memory::E_MEMORY_HINT hint, const char *tag, int line);

void *GlitchAlloc(unsigned int size, glitch::memory::E_MEMORY_HINT hint, int, const char *file, int line)
{
    return MyGlitchAlloc(size, hint, file, line);
}

void *GlitchAlloc(unsigned int size, glitch::memory::E_MEMORY_HINT hint)
{
    if (hint == glitch::memory::EMH_BDAE)
        return MyGlitchAlloc(size, hint, "glitch bdae ", 0);
    if (hint == glitch::memory::EMH_STREAMING)
        return MyGlitchAlloc(size, hint, "glitch streaming ", 0);
    return MyGlitchAlloc(size, hint, "glitch internal_new ", 0);
}
