// FLAGS: -O3 -fno-strict-aliasing -fsigned-char

typedef unsigned int size_t;
extern "C" long pthread_self();
extern "C" void *malloc(size_t size);

class MemMgr;
MemMgr *GetMemMgr();

namespace glf {
template <class T>
inline T RoundUp(T value, T step)
{
    return value ? (value + step - 1) & ~(step - 1) : 0;
}
}

void *CustomAlloc(size_t size, const char *file, int line, int hint);

struct MemBlock {
    int unknown_00;
    char *base;
    unsigned int capacity;
    unsigned int used;
    unsigned int overflow; // bytes requested after the block was full
    int unknown_14;
    long thread;

    void *Alloc(size_t size, const char *file, int line, int hint);
};

extern MemBlock *gCurrentBlock;

inline void *MemBlock::Alloc(size_t size, const char *file, int line, int)
{
    void *result;
    if (size + used >= capacity) {
        overflow += size;
        gCurrentBlock = 0;
        result = CustomAlloc(size, file, line, 0);
        gCurrentBlock = this;
    } else {
        result = base + used;
        used += glf::RoundUp<unsigned int>(size, 4);
    }
    return result;
}

void *CustomAlloc(size_t size, const char *file, int line, int hint)
{
    if (gCurrentBlock && gCurrentBlock->thread == pthread_self())
        return gCurrentBlock->Alloc(size, file, line, hint);
    if (!size)
        return 0;
    GetMemMgr();
    return malloc(size);
}

void *CustomAlloc(size_t size)
{
    return CustomAlloc(size, "untrapped alloc memory.cpp", 1137, 0);
}
