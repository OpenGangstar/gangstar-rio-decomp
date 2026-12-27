typedef unsigned int size_t;
extern "C" void *realloc(void *memory, size_t size);

class MemMgr;
MemMgr *GetMemMgr();

void *CustomRealloc(void *memory, size_t size, const char *, int)
{
    GetMemMgr();
    return realloc(memory, size);
}
