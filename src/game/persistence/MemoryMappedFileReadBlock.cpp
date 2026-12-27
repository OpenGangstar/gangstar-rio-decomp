// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
// MemoryMappedFile::read(BlockString &), apart from the rest of the class because of the two explicit instances below.
extern "C" void *memcpy(void *destination, const void *source, unsigned int size);

template <class T> class GameAllocator {
public:
    GameAllocator() throw() {}
    GameAllocator(const GameAllocator &) throw() {}
    ~GameAllocator() throw() {}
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
    ~basic_string() { rep()->_M_dispose(get_allocator()); }

    basic_string &operator=(const basic_string &other) { return assign(other); }
    basic_string &assign(const basic_string &other)
    {
        if (rep() != other.rep()) {
            const Allocator allocator = get_allocator();
            T *const text = other.rep()->_M_grab(allocator, other.get_allocator());
            rep()->_M_dispose(allocator);
            data = text;
        }
        return *this;
    }
    Allocator get_allocator() const { return *reinterpret_cast<const Allocator *>(this); }

    const T *c_str() const { return data; }
    unsigned int size() const { return rep()->length; }

private:
    _Rep *rep() const { return &reinterpret_cast<_Rep *>(data)[-1]; }
    T *data;
};

}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

// GCC does not inline explicit instances early into their callers, which gives retail's registers.
template GameString &GameString::operator=(const GameString &);
template GameString::~basic_string();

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

bool MemoryMappedFile::read(Persistence::BlockString &block)
{
    Persistence::Block header;
    bool result = read(&header, sizeof(header));
    if (result) {
        block.id = header.id;
        unsigned int length;
        result = read(&length, sizeof(length));
        if (result) {
            char text[4096];
            unsigned int count = length + 1;
            if (count > sizeof(text))
                count = sizeof(text);
            result = read(text, count);
            if (result)
                block.text = GameString(text);
        }
    }
    return result;
}
