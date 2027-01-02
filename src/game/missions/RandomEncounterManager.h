#ifndef RIO_MISSIONS_RANDOMENCOUNTERMANAGER_H
#define RIO_MISSIONS_RANDOMENCOUNTERMANAGER_H

// Partial declarations for the functions of RandomEncounterManager that use the
// record vector, the lists of objects or the inlined ScriptManager::getInstance().
// Members without a name in the binary are named after their use.

typedef unsigned int size_t;

extern "C" long lrand48();
void CustomFree(void *memory, int unknown);
void *CustomAlloc(size_t size, const char *file, int line, int category);

inline void *operator new(size_t size, const char *file, int line, int category)
{
    return CustomAlloc(size, file, line, category);
}

template <typename T>
class GameAllocator {
};

namespace __gnu_cxx {
template <typename Iterator, typename Container>
class __normal_iterator {
public:
    explicit __normal_iterator(const Iterator &position) : current(position) {}

private:
    Iterator current;
};
}

namespace std {
template <typename T, typename Alloc>
class vector : private Alloc {
public:
    typedef __gnu_cxx::__normal_iterator<T *, vector> iterator;

    vector() : start(0), finish(0), endOfStorage(0) {}
    ~vector()
    {
        if (start)
            CustomFree(start, 0);
    }
    size_t size() const { return finish - start; }
    iterator end() { return iterator(finish); }
    T &operator[](size_t index) { return start[index]; }
    const T &operator[](size_t index) const { return start[index]; }
    void push_back(const T &value);
    void resize(size_t count, T value = T())
    {
        if (count < size())
            finish = start + count;
        else
            _M_fill_insert(end(), count - size(), value);
    }

private:
    void _M_fill_insert(iterator position, size_t count, const T &value);

    T *start;
    T *finish;
    T *endOfStorage;
};
}

namespace glf {
class Console {
public:
    static void Println(const char *format, ...);
};
}

class IStreamBase {
public:
    virtual ~IStreamBase();
    virtual unsigned long long size() const = 0;
    virtual bool canRead() const = 0;
    virtual bool canWrite() const = 0;
    virtual unsigned long long read(void *destination, unsigned long long size) = 0;
};

class IFileStream : public IStreamBase {
};

template <class T> inline void FromLittleEndian(T &value)
{
    int probe = 1;
    if (*reinterpret_cast<unsigned char *>(&probe) == 0) {
        unsigned char *first = reinterpret_cast<unsigned char *>(&value);
        unsigned char *last = first + sizeof(T) - 1;
        while (first < last) {
            *first ^= *last;
            *last ^= *first;
            *first ^= *last;
            ++first;
            --last;
        }
    }
}

template <class T> inline void ReadField(IStreamBase *stream, T &value)
{
    stream->read(&value, sizeof(T));
    FromLittleEndian(value);
}

class FileSystemBase {
public:
    static FileSystemBase *s_fileSystemBase;

    virtual void unknownSlot00();
    virtual void unknownSlot04();
    virtual void unknownSlot08();
    virtual void unknownSlot0c();
    virtual void unknownSlot10();
    virtual void close(IFileStream *&stream);
    virtual void unknownSlot18();
    virtual IFileStream *open(const char *filename);
};

class ScriptManager {
public:
    static ScriptManager *getInstance()
    {
        static ScriptManager s_scriptManager;
        return &s_scriptManager;
    }
    const char *getScriptNameFromID(int id) const;

private:
    ScriptManager();
    ~ScriptManager();
};

struct MetatypeInfo {
    unsigned char unknown_00[16];
    int type;
    unsigned char unknown_14[56 - 20];
};

// Partial view of the placed objects: offsets come from the retail loads.
class LevelObject {
public:
    int getType() const { return metatypeInfo->type; }
    int getMetatype() const { return metatype; }

    unsigned char unknown_00[20];
    LevelObject *next;
    unsigned char unknown_18[24];
    const char *name;
    unsigned char unknown_34[24];
    MetatypeInfo *metatypeInfo;
    int metatype;
};

class GameObjectManager {
public:
    static GameObjectManager sGom;

    LevelObject *GetFirst(int list) const;
    void Add(LevelObject *object, int actions);
    LevelObject *Remove(LevelObject *object);
    int getType(int metatype) const { return metatypes[metatype].type; }

private:
    unsigned char unknown_00[16];
    MetatypeInfo *metatypes;
};

class ParentMarker : public LevelObject {
public:
    void setupChildren();
};

class RandomEncountersTweaks {
public:
    RandomEncountersTweaks();

private:
    unsigned char unknown_00[128];
};

extern bool gDebugRandomEncounter;
extern bool gDebugRESpot;
extern RandomEncountersTweaks *gRandomEncountersTweaks;

namespace Data {
class RandomEncounter {
public:
    virtual void read(IStreamBase *stream);
    virtual void finalize();

    int cars;
    int others;
    int people;
    int parentMarker;
    int spot;
    int script;
};
}

namespace glitch {
namespace core {
template <typename T>
class vector3d;
}
}

class RandomEncounterManager {
public:
    struct RandomEncounter {
        int unknown_00;
        Data::RandomEncounter data;
    };

    static RandomEncounterManager *getInstance();
    virtual ~RandomEncounterManager();
    void init();
    void load(const char *filename);
    LevelObject *findClosestRandomEncounterSpot(const glitch::core::vector3d<float> &position, int metatype) const;
    void debug() const;

private:
    int timer;
    int count;
    int lastParentMarker;
    bool isStopped;
    bool isReserved;
    std::vector<RandomEncounter, GameAllocator<RandomEncounter> > encounters;
    LevelObject *spot;
    LevelObject *parentMarker;
    RandomEncounter *encounter;

    RandomEncounterManager();
};

#endif
