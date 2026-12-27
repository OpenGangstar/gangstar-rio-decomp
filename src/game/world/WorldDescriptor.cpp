// FLAGS: -fno-strict-aliasing -fstack-protector
// Adapted from gangstar-mv-decomp and gangstar-wch-decomp,
// src/game/world/WorldDescriptor.cpp. A world descriptor is loaded from a
// resource id or a resource file name through a big-endian data stream. Rio
// holds its paths in strings instead of owned character arrays. Member names
// are placeholders.

void CustomFree(void *memory, int category);

namespace __gnu_cxx {
int __exchange_and_add(volatile int *value, int amount) throw();
}

template <class T> class GameAllocator;

namespace std {

template <class C> struct char_traits;

// The parts of the reference-counted libstdc++ string that this file inlines.
template <class C, class Traits, class Allocator> class basic_string {
    struct _Rep {
        static unsigned int _S_empty_rep_storage[];
        static _Rep &empty() { return *reinterpret_cast<_Rep *>(&_S_empty_rep_storage); }

        C *text() { return reinterpret_cast<C *>(this + 1); }
        void dispose()
        {
            if (__builtin_expect(this != &empty(), false) && __gnu_cxx::__exchange_and_add(&references, -1) <= 0)
                CustomFree(this, 0);
        }

        unsigned int length;
        unsigned int capacity;
        int references;
    };

    _Rep *rep() const { return reinterpret_cast<_Rep *>(data) - 1; }

    C *data;

public:
    basic_string() : data(_Rep::empty().text()) {}
    ~basic_string() { rep()->dispose(); }
};

}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

class Stream {
public:
    virtual ~Stream() {}
    virtual int Read(void* buffer, int size);
};

class ResStream : public Stream {
public:
    ResStream(int resourceId);
    ResStream(const char* fileName, int flags = 1);
    ~ResStream();

    unsigned char unknown_04[1052];
};

class DataStream : public Stream {
public:
    enum endian {
        LITTLE_ENDIAN_STREAM,
        BIG_ENDIAN_STREAM
    };

    DataStream(Stream& stream, endian order);
    virtual int Read(void* buffer, int size);
    int ReadInt();
    void ReadString(GameString& text);

    Stream* stream;
    int order;
    int unknownc;
};

namespace Structs {
struct WorldDescriptor {
    int flags;
    GameString objectsPath;  // +4
    GameString scenePath;    // +8
    GameString unknown12;    // +12
    int unknown16;
    GameString unknown20;    // +20

    void Read(DataStream& stream)
    {
        flags = stream.ReadInt();
        stream.ReadString(objectsPath);
        stream.ReadString(scenePath);
        stream.ReadString(unknown12);
        unknown16 = stream.ReadInt();
        stream.ReadString(unknown20);
    }
};
}

class WorldDescriptor : public Structs::WorldDescriptor {
public:
    WorldDescriptor();
    WorldDescriptor(const char* fileName);
    WorldDescriptor(int resourceId);
    ~WorldDescriptor();
};

WorldDescriptor::WorldDescriptor() {}

WorldDescriptor::WorldDescriptor(const char* fileName)
{
    ResStream resStream(fileName);
    DataStream dataStream(resStream, DataStream::BIG_ENDIAN_STREAM);
    Read(dataStream);
}

WorldDescriptor::WorldDescriptor(int resourceId)
{
    ResStream resStream(resourceId);
    DataStream dataStream(resStream, DataStream::BIG_ENDIAN_STREAM);
    Read(dataStream);
}

WorldDescriptor::~WorldDescriptor()
{
}
