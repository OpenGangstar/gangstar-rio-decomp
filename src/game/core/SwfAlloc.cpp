// FLAGS: -fno-strict-aliasing

namespace gameswf {
enum MemHint {
    MEM_HINT_DEFAULT = 0,
    MEM_HINT_PERSISTENT = 1 // Uncertain name; served from the memory block.
};
}

struct MemBlock {
    unsigned char unknown_00[8];
    char *base;
    unsigned int capacity;
};

struct MemMgr {
    MemBlock *block;
    int used;
};

MemMgr *GetMemMgr();
void *CustomAlloc(unsigned int size, const char *file, int line, int hint);

void *SwfAlloc(unsigned int size, gameswf::MemHint hint, const char *file, int line)
{
    if (hint == gameswf::MEM_HINT_PERSISTENT) {
        MemMgr *manager = GetMemMgr();
        if (manager->used < 0)
            manager->used = 0;
        if (size)
            size = (size + 3) & ~3;
        int offset = manager->used;
        if (offset + size < manager->block->capacity) {
            manager->used = offset + size;
            return manager->block->base + offset;
        }
    }
    return CustomAlloc(size, file, line, 0);
}

void *SwfAlloc(unsigned int size, gameswf::MemHint hint)
{
    return SwfAlloc(size, hint, "e:\\HRP\\GangstarRio\\project_vs2008/../sources_spec/Utils/Memory.cpp", 1467);
}
