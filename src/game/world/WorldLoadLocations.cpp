// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
//
// World::LoadLocations() alone: it is the only function of World.cpp with a
// buffer that the stack protector guards. Class views are partial; members
// with a number in their name have no known purpose.

void CustomFree(void *memory, int type);

int exchangeAndAdd(int *value, int change); // unnamed in retail

namespace std {

template<class T> struct char_traits;

// The parts of the reference-counted string that this file uses.
template<class C, class Traits, class Allocator> class basic_string {
    struct _Rep {
        unsigned int length;
        unsigned int capacity;
        int references;

        static unsigned int _S_empty_rep_storage[4];
        static _Rep &empty() { return *reinterpret_cast<_Rep *>(&_S_empty_rep_storage); }
        C *data() { return reinterpret_cast<C *>(this + 1); }
        void _M_dispose(const Allocator &)
        {
            if (__builtin_expect(this != &empty(), false))
                if (exchangeAndAdd(&references, -1) <= 0)
                    CustomFree(this, 0);
        }
    };

public:
    basic_string() : text(_Rep::empty().data()) {}
    ~basic_string() { rep()->_M_dispose(Allocator()); }

private:
    _Rep *rep() const { return reinterpret_cast<_Rep *>(text) - 1; }

    C *text;
};

template<class T, class Allocator> class vector {
public:
    void push_back(const T &value);

private:
    T *first;
    T *last;
    T *limit;
};

}

template<class T> class GameAllocator {
};

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

class Stream {
public:
    virtual ~Stream() {}
    void Close();
};

class BufferStream : public Stream {
public:
    void Close();
};

class ResStream : public BufferStream {
public:
    ResStream(const char *file, int mode);
    virtual ~ResStream();

private:
    unsigned char unknown_04[1052];
};

class DataStream : public Stream {
public:
    enum endian { ENDIAN_0 = 0 };

    DataStream(Stream &stream, endian order);
    bool ReadBoolean();
    int ReadInt();
    void ReadString(GameString &text);

private:
    int unknown_04[3];
};

namespace Structs {

struct Location {
    bool unknown_00;
    GameString name; // both text names are inferred
    bool unknown_08;
    int unknown_0c;
    int unknown_10;
    int unknown_14;
    int unknown_18;
    GameString text;
};

}

class World {
public:
    virtual ~World();
    void LoadLocations();

private:
    unsigned char unknown_04[32];
    std::vector<Structs::Location, GameAllocator<Structs::Location> > locations;
};

void World::LoadLocations()
{
    ResStream file("./Locations.gmap", 1);
    DataStream stream(file, DataStream::ENDIAN_0);
    const int count = stream.ReadInt();
    for (int i = 0; i < count; ++i) {
        Structs::Location location;
        location.unknown_00 = stream.ReadBoolean();
        stream.ReadString(location.name);
        location.unknown_08 = stream.ReadBoolean();
        location.unknown_0c = stream.ReadInt();
        location.unknown_10 = stream.ReadInt();
        location.unknown_14 = stream.ReadInt();
        location.unknown_18 = stream.ReadInt();
        stream.ReadString(location.text);
        locations.push_back(location);
    }
    stream.Close();
    file.Close();
}
