namespace glitch {
namespace memory {
enum E_MEMORY_HINT {
    EMH_DEFAULT
};
}
}

extern bool gTrackMem;

void *CustomAlloc(unsigned int size, const char *file, int line, int type);

void *MyGlitchAlloc(unsigned int size, glitch::memory::E_MEMORY_HINT, const char *file, int line)
{
    if (gTrackMem)
        return CustomAlloc(size, file, line, 0);
    return CustomAlloc(size, file, line, 0);
}
