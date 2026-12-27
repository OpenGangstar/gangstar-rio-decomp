namespace glitch {
namespace memory {
enum E_MEMORY_HINT {
    EMH_DEFAULT
};
}
}

void *CustomRealloc(void *block, unsigned int size, const char *file, int line);

void *GlitchRealloc(void *block, unsigned int size, glitch::memory::E_MEMORY_HINT, int,
                    const char *file, int line)
{
    return CustomRealloc(block, size, file, line);
}

void *GlitchRealloc(void *block, unsigned int size, glitch::memory::E_MEMORY_HINT hint)
{
    return GlitchRealloc(block, size, hint, 0,
                         "e:\\HRP\\GangstarRio\\project_vs2008/../sources_spec/Utils/Memory.cpp", 1334);
}
