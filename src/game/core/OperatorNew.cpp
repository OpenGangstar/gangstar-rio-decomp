// FLAGS: -O3 -fno-strict-aliasing -fsigned-char

// The global allocation functions, all of which use the game's memory manager.

typedef unsigned int size_t;

namespace glitch {
namespace memory {
enum E_MEMORY_HINT { EMH_DEFAULT = 0 };
}
}

void *GlitchAlloc(size_t size, glitch::memory::E_MEMORY_HINT hint, int category, const char *file, int line);
void GlitchFree(void *memory);
void *CustomAlloc(size_t size);
void CustomFree(void *memory, int hint);

void *operator new(size_t size, int hint, int category, const char *file, int line)
{
    return GlitchAlloc(size, (glitch::memory::E_MEMORY_HINT)hint, category, file, line);
}

void *operator new[](size_t size, int hint, int category, const char *file, int line)
{
    return GlitchAlloc(size, (glitch::memory::E_MEMORY_HINT)hint, category, file, line);
}

void operator delete(void *memory, int, int, const char *, int)
{
    GlitchFree(memory);
}

void operator delete[](void *memory, int, int, const char *, int)
{
    GlitchFree(memory);
}

void *operator new(size_t size)
{
    return CustomAlloc(size);
}

void *operator new[](size_t size)
{
    return CustomAlloc(size);
}

void operator delete(void *memory)
{
    CustomFree(memory, 0);
}

void operator delete[](void *memory)
{
    CustomFree(memory, 0);
}
