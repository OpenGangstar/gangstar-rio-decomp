// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// The members of the block are named from their use.
extern "C" {
int printf(const char *format, ...);
typedef long pthread_t;
pthread_t pthread_self();
}

void *CustomAlloc(unsigned int size, const char *file, int line, int type);

class MemoryMappedFile {
public:
    char *getData() const { return data; }
    unsigned int getSize() const { return size; }

private:
    unsigned char unknown_00[8];
    char *data;
    unsigned int size;
};

struct MemBlock {
    const char *name;
    char *data;
    unsigned int size;
    unsigned int used;
    unsigned char unknown_10[8];
    pthread_t thread;
    bool ownsData;
};

extern int gNumBlocks;
extern MemBlock gBlocks[];
extern int gBlockDepth;
extern MemBlock *gCurrentBlock;
extern MemBlock *gStackBlocks[];

class MemBlockScope {
public:
    MemBlockScope(const char *name, unsigned int size, char *data);
    MemBlockScope(const char *name, MemoryMappedFile &file);
    ~MemBlockScope();

private:
    static MemBlock *allocate() { return &gBlocks[gNumBlocks++]; }
    static void push(MemBlock *block, const char *name, unsigned int size, char *data)
    {
        block->name = name;
        block->ownsData = data ? false : true;
        if (data)
            block->data = data;
        else
            block->data = static_cast<char *>(CustomAlloc(size, name, 0, 2));
        block->size = size;
        block->used = 0;
        block->thread = pthread_self();
        gCurrentBlock = block;
        gStackBlocks[gBlockDepth++] = block;
    }
};

MemBlockScope::MemBlockScope(const char *name, unsigned int size, char *data)
{
    MemBlock *const block = allocate();
    push(block, name, size, data);
}

MemBlockScope::MemBlockScope(const char *name, MemoryMappedFile &file)
{
    MemBlock *const block = allocate();
    push(block, name, file.getSize(), file.getData());
}

MemBlockScope::~MemBlockScope()
{
    printf("wasted block size %s -> %d\n", gCurrentBlock->name, gCurrentBlock->size - gCurrentBlock->used);
    if (--gBlockDepth > 0)
        gCurrentBlock = gStackBlocks[gBlockDepth];
    else
        gCurrentBlock = 0;
}
