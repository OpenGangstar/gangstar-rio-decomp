extern "C" long pthread_self();
extern "C" void free(void *memory);

class MemMgr;
MemMgr *GetMemMgr();

// The memory block that the owning thread currently allocates from. Member
// names are inferred from the range check below.
void CustomFree(void *memory, int category);

struct MemoryBlock {
    bool contains(const void *memory) const { return memory >= start && memory <= start + size; }
    void release(void *memory);

    int unknown_00;
    char *start;
    unsigned int size;
    unsigned char unknown_0c[12];
    long owner;
};

extern MemoryBlock *gCurrentBlock;
extern char gEmptyChar;

inline void MemoryBlock::release(void *memory)
{
    if (contains(memory))
        return;
    gCurrentBlock = 0;
    CustomFree(memory, 0);
    gCurrentBlock = this;
}

void CustomFree(void *memory, int)
{
    if (gCurrentBlock && gCurrentBlock->owner == pthread_self()) {
        gCurrentBlock->release(memory);
        return;
    }
    if (memory) {
        GetMemMgr();
        if (memory != &gEmptyChar)
            free(memory);
    }
}
