// FLAGS: -O3 -fstack-protector -fno-strict-aliasing -fsigned-char
#include <stddef.h>

namespace glf {
namespace fs {
unsigned int GetAlternateDataDirCount();
const char *GetAlternateDataDir(unsigned int index);
}
void VJoinPath(char *destination, unsigned int size, unsigned int count, ...);
}

namespace glitch {
class IReferenceCounted;
void intrusive_ptr_release(const IReferenceCounted *object);
}

class FileStream {
public:
    static void *Load(const char *path, int *size);
};

class MemoryMappedFileRead {
public:
    MemoryMappedFileRead();
    ~MemoryMappedFileRead();
    bool openAndMap(const char *path);
    bool open(const char *path);
    void close();
    bool isOpened() const;

private:
    void *data;
    int size;
    glitch::IReferenceCounted *file;
};

MemoryMappedFileRead::MemoryMappedFileRead() : file(NULL)
{
    data = NULL;
    size = 0;
}

MemoryMappedFileRead::~MemoryMappedFileRead()
{
    close();
    if (file)
        glitch::intrusive_ptr_release(file);
}

bool MemoryMappedFileRead::openAndMap(const char *path)
{
    data = FileStream::Load(path, &size);
    return data != NULL;
}

bool MemoryMappedFileRead::open(const char *path)
{
    close();
    // The signed index against the unsigned count decides the operand order.
    for (int i = 0; i < glf::fs::GetAlternateDataDirCount(); ++i) {
        char candidate[1024];
        glf::VJoinPath(candidate, sizeof(candidate), 2, glf::fs::GetAlternateDataDir(i), path);
    }
    return false;
}

void MemoryMappedFileRead::close()
{
}

bool MemoryMappedFileRead::isOpened() const
{
    return data != NULL;
}
