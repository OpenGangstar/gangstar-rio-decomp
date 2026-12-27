// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
//
// Vehicle::DoorsAndSeats loads the seat layouts and animation names shared by all vehicles, and
// Vehicle::LightNodeInfo starts without nodes. The names of the record members come from their use.

void *CustomAlloc(unsigned int size, const char *file, int line, int pool);
void CustomFree(void *pointer, int pool);
void operator delete(void *memory);
void operator delete[](void *memory);

#define VEHICLE_FILE "../../project_vs2008/../sources_spec/Game/Gangstar/Vehicle/Vehicle.cpp"

inline void *operator new(unsigned int size, const char *file, int line) { return CustomAlloc(size, file, line, 1); }
inline void *operator new[](unsigned int size, const char *file, int line) { return CustomAlloc(size, file, line, 2); }

template <class T> class GameAllocator {
public:
    GameAllocator() throw() {}
    GameAllocator(const GameAllocator &) throw() {}
    ~GameAllocator() throw() {}
    void destroy(T *object) { object->~T(); }
    void deallocate(T *memory, unsigned int) { CustomFree(memory, 0); }
};

namespace __gnu_cxx {
int __exchange_and_add(volatile int *value, int amount);  // unnamed in retail
}

namespace std {
template <class T> struct char_traits;

template <class T, class Traits, class Allocator> class basic_string {
    struct _Rep {
        unsigned int length;
        unsigned int capacity;
        int references;

        static unsigned int _S_empty_rep_storage[];
        static _Rep &_S_empty_rep() { return *reinterpret_cast<_Rep *>(&_S_empty_rep_storage); }

        void _M_destroy(const Allocator &) throw() { CustomFree(this, 0); }
        void _M_dispose(const Allocator &allocator)
        {
            if (__builtin_expect(this != &_S_empty_rep(), false)) {
                if (__gnu_cxx::__exchange_and_add(&references, -1) <= 0)
                    _M_destroy(allocator);
            }
        }
    };

public:
    basic_string() : data(reinterpret_cast<T *>(&_Rep::_S_empty_rep() + 1)) {}
    ~basic_string() { (&reinterpret_cast<_Rep *>(data)[-1])->_M_dispose(Allocator()); }

private:
    T *data;
};

// The loop also runs over integers; GCC removes it, but it counts in the block frequencies.
template <class T, class Allocator> inline void _Destroy(T *first, T *last, Allocator &allocator)
{
    for (; first != last; ++first)
        allocator.destroy(first);
}

template <class T, class Allocator> class _Vector_base {
public:
    _Vector_base() : start(0), finish(0), limit(0) {}
    ~_Vector_base()
    {
        if (start)
            Allocator().deallocate(start, limit - start);
    }

protected:
    T *start;
    T *finish;
    T *limit;
};

template <class T, class Allocator> class vector : protected _Vector_base<T, Allocator> {
public:
    ~vector()
    {
        Allocator allocator;
        _Destroy(this->start, this->finish, allocator);
    }
};
}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;
typedef std::vector<GameString, GameAllocator<GameString> > StringList;
typedef std::vector<int, GameAllocator<int> > IntegerList;

class Stream {
public:
    virtual ~Stream() {}
    virtual void Close();
    virtual int Read(void *destination, int size) = 0;
    virtual int Write(const void *source, int size) = 0;
    virtual void Seek(int offset, int origin) = 0;
    virtual int Tell() const = 0;
    virtual void Write(Stream &source, int size);
    virtual int Peek(void *destination, int size);

protected:
    bool isOpen;
};

class BufferStream : public Stream {
public:
    virtual ~BufferStream();
    virtual void Close();
    virtual int Read(void *destination, int size);
    virtual int Write(const void *source, int size);
    virtual void Seek(int offset, int origin);
    virtual int Tell() const;
    virtual void Write(Stream &source, int size);

private:
    char localBuffer[1024];
    int mode;
    char *data;
    int size;
    int capacity;
    int position;
    bool ownsBuffer;
};

class ResStream : public BufferStream {
public:
    ResStream(const char *filename, int mode);
    virtual ~ResStream();

private:
    bool unknown_41d;
};

class DataStream : public Stream {
public:
    enum endian { LittleEndian, BigEndian };

    DataStream(Stream &stream, endian order);
    virtual ~DataStream() {}
    virtual int Read(void *destination, int size);
    virtual int Write(const void *source, int size);
    virtual void Seek(int offset, int origin);
    virtual int Tell() const;
    int ReadInt();

private:
    Stream *stream;
    bool swapBytes;
};

namespace Structs {
struct DoorsAndSeats {
    void Read(DataStream &stream);

    StringList animationFiles;
    GameString closeSoundName;
    StringList doorDummies;
    GameString openSoundName;
    std::vector<IntegerList, GameAllocator<IntegerList> > unknown_20;
    GameString unknown_2c;
    std::vector<IntegerList, GameAllocator<IntegerList> > unknown_30;
    StringList seatDummies;
};
}

namespace glitch {
namespace scene {
class ISceneNode;
}
}
using glitch::scene::ISceneNode;

// Only the two nested classes of this file.
class Vehicle {
public:
    class DoorsAndSeats {
    public:
        DoorsAndSeats();
        ~DoorsAndSeats();

    private:
        int configurationCount;
        Structs::DoorsAndSeats **configurations;
    };

    struct LightNodeInfo {
        LightNodeInfo();

        int pool;
        ISceneNode *scene;
        const char *firstDummyName;
        ISceneNode *firstNode;
        ISceneNode *firstDummy;
        const char *secondDummyName;
        ISceneNode *secondNode;
        ISceneNode *secondDummy;
        bool flickerOff;
        bool on;
        int timer;
        int side;
        int shift;
    };
};

Vehicle::DoorsAndSeats::DoorsAndSeats()
{
    ResStream resource("./VehicleDoorsAndSeats.gmap", 1);
    DataStream data(resource, DataStream::LittleEndian);
    configurationCount = data.ReadInt();
    configurations = new (VEHICLE_FILE, 291) Structs::DoorsAndSeats *[configurationCount];
    for (int i = 0; i < configurationCount; ++i) {
        Structs::DoorsAndSeats *configuration = new (VEHICLE_FILE, 295) Structs::DoorsAndSeats;
        configuration->Read(data);
        configurations[i] = configuration;
    }
    data.Close();
    resource.Close();
}

// The retail store order needs this statement order.
Vehicle::LightNodeInfo::LightNodeInfo()
{
    flickerOff = false;
    timer = 0;
    side = -1;
    scene = 0;
    shift = 4;
    firstNode = 0;
    pool = -1;
    firstDummy = 0;
    firstDummyName = 0;
    secondNode = 0;
    secondDummy = 0;
    secondDummyName = 0;
    on = true;
}

Vehicle::DoorsAndSeats::~DoorsAndSeats()
{
    for (int i = 0; i < configurationCount; ++i)
        delete configurations[i];
    delete[] configurations;
    configurations = 0;
}
