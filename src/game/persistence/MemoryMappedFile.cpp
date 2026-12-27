// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
extern "C" void *memcpy(void *destination, const void *source, unsigned int size);

template <class T> class GameAllocator {
};

namespace std {

template <class T> struct char_traits;

// Only the parts of the reference-counted libstdc++ string that this file uses.
template <class T, class Traits, class Allocator> class basic_string {
    struct _Rep {
        unsigned int length;
        unsigned int capacity;
        int references;

        void _M_dispose(const Allocator &allocator);
        T *_M_grab(const Allocator &first, const Allocator &second);
    };

public:
    basic_string(const T *text, const Allocator &allocator = Allocator());
    ~basic_string() { rep()->_M_dispose(Allocator()); }

    basic_string &operator=(const basic_string &other)
    {
        if (rep() != other.rep()) {
            const Allocator allocator = Allocator();
            T *text = other.rep()->_M_grab(allocator, Allocator());
            rep()->_M_dispose(allocator);
            data = text;
        }
        return *this;
    }

    const T *c_str() const { return data; }
    unsigned int size() const { return rep()->length; }

private:
    _Rep *rep() const { return &reinterpret_cast<_Rep *>(data)[-1]; }
    T *data;
};

}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

namespace glitch {
class IReferenceCounted;
void intrusive_ptr_release(const IReferenceCounted *object);
}

namespace glf {
int VJoinPath(char *path, unsigned int size, unsigned int count, ...);
namespace fs {
const char *GetHomeDir();
bool DoesFileExist(const char *name);
}
}

class FileStream {
public:
    static void *Load(const char *name, int *size);
};

class DataStream;

class Persistence {
public:
    struct Block {
        Block() {}
        Block(int id) : id(id) {}
        virtual ~Block() {}
        virtual void Read(DataStream *stream);
        virtual void Write(DataStream *stream) const;
        virtual int Size() const;

        int id;
        int unknown_08;
    };

    struct BlockString : public Block {
        BlockString();
        virtual ~BlockString();
        virtual void Read(DataStream *stream);
        virtual void Write(DataStream *stream) const;
        virtual int Size() const;

        GameString text;
    };
};

// A whole file held in memory. Rio never maps or creates the file itself.
class MemoryMappedFile {
public:
    enum CreationMode { CREATE_0 = 0, CREATE_1 = 1 };

    MemoryMappedFile();
    ~MemoryMappedFile();
    bool createFile(const char *name, unsigned int size, CreationMode mode);
    bool createAndMap(const char *name, unsigned int size, CreationMode mode);
    void close();
    void flush(int offset, int size);
    void flushAll();
    bool write(const void *source, unsigned int size);
    bool write(const Persistence::BlockString &block);
    bool read(void *destination, unsigned int size);
    bool read(Persistence::BlockString &block);
    bool peek(void *destination, unsigned int size) const;

private:
    // Releases the object that the file holds; its type is not known.
    struct Reference {
        Reference() : object(0) {}
        ~Reference()
        {
            if (object)
                glitch::intrusive_ptr_release(object);
        }

        const glitch::IReferenceCounted *object;
    };

    unsigned int writePosition;
    unsigned int readPosition;
    char *memory;
    int size;
    int unknown_10;
    Reference reference;
};

MemoryMappedFile::MemoryMappedFile() : writePosition(0), readPosition(0)
{
    memory = 0;
    size = 0;
}

MemoryMappedFile::~MemoryMappedFile()
{
    close();
}

void MemoryMappedFile::close()
{
}

void MemoryMappedFile::flush(int, int)
{
}

void MemoryMappedFile::flushAll()
{
    flush(0, size);
}

bool MemoryMappedFile::createFile(const char *name, unsigned int, CreationMode mode)
{
    char path[1024];
    glf::VJoinPath(path, sizeof(path), 2, glf::fs::GetHomeDir(), name);
    if (mode == CREATE_1)
        glf::fs::DoesFileExist(path);
    return false;
}

bool MemoryMappedFile::createAndMap(const char *name, unsigned int, CreationMode)
{
    memory = static_cast<char *>(FileStream::Load(name, &size));
    return memory != 0;
}

bool MemoryMappedFile::write(const void *source, unsigned int count)
{
    if (writePosition + count > static_cast<unsigned int>(size))
        return false;
    memcpy(memory + writePosition, source, count);
    writePosition += count;
    return true;
}

bool MemoryMappedFile::write(const Persistence::BlockString &block)
{
    Persistence::Block header(block.id);
    unsigned int length = block.text.size();
    bool result = write(&header, sizeof(header));
    if (result) {
        result = write(&length, sizeof(length));
        if (result)
            result = write(block.text.c_str(), length + 1);
    }
    return result;
}

bool MemoryMappedFile::read(void *destination, unsigned int count)
{
    if (readPosition + count > static_cast<unsigned int>(size))
        return false;
    memcpy(destination, memory + readPosition, count);
    readPosition += count;
    return true;
}

bool MemoryMappedFile::peek(void *destination, unsigned int count) const
{
    if (readPosition + count > static_cast<unsigned int>(size))
        return false;
    memcpy(destination, memory + readPosition, count);
    return true;
}
