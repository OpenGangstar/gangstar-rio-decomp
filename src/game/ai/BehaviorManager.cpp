// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Structure adapted from the matched Miami Vindication BehaviorManager.cpp;
// Rio no longer looks up behaviors by name while loading.
#define BEHAVIOR_MANAGER_FILE "e:\\HRP\\GangstarRio\\project_vs2008/../sources/Game/AI/BehaviorManager.cpp"

void *CustomAlloc(unsigned int size, const char *file, int line, int tag);
void CustomFree(void *memory, int tag);
inline void *operator new(unsigned int, void *place) { return place; }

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

// Reference-counted string whose empty value is a shared static record.
template <class T> class GameAllocator {
};

namespace std {
template <class T> struct char_traits;

template <class T, class Traits, class Allocator> class basic_string {
public:
    struct _Rep {
        static unsigned int _S_empty_rep_storage[];
        T *text() { return reinterpret_cast<T *>(this + 1); }

        unsigned int length;
        unsigned int capacity;
        int references;
    };

    basic_string() : data(reinterpret_cast<_Rep *>(_Rep::_S_empty_rep_storage)->text()) {}

private:
    T *data;
};
}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

namespace Data {
// Generated behavior record. Only the members that the inline constructors
// clear are known here.
class IBehavior {
public:
    IBehavior() {}
    virtual ~IBehavior();
    virtual void finalize();
    virtual void read(IStreamBase *stream);

private:
    int unknown_04;
    GameString name;
};

class Behavior : public IBehavior {
public:
    Behavior() : unknown_10(0), unknown_1c(0), unknown_24(0) {}
    virtual ~Behavior();
    virtual void finalize();
    virtual void read(IStreamBase *stream);

private:
    int unknown_0c;
    int unknown_10;
    int unknown_14;
    int unknown_18;
    int unknown_1c;
    int unknown_20;
    int unknown_24;
    int unknown_28[3];
};
}

class Behavior {
public:
    Behavior(const Data::Behavior &data);
    ~Behavior();
    void resolveScripts();
    void resolveChildren();

private:
    unsigned char unknown_00[60];
};

class BehaviorManager {
public:
    BehaviorManager();
    ~BehaviorManager();

    static BehaviorManager *getInstance();
    static void setup();
    static void tearDown();
    Behavior *getBehavior(int index) const;
    void unload();
    bool load(const char *filename);
    Behavior *loadBehavior(IFileStream *stream);
    void resolveScripts();

private:
    static BehaviorManager *s_instance;

    int count;
    Behavior **behaviors;
};

BehaviorManager::BehaviorManager()
{
    count = 0;
    behaviors = 0;
}

BehaviorManager::~BehaviorManager()
{
    unload();
}

BehaviorManager *BehaviorManager::getInstance()
{
    return s_instance;
}

void BehaviorManager::setup()
{
    if (s_instance)
        return;
    s_instance = new (CustomAlloc(sizeof(BehaviorManager), BEHAVIOR_MANAGER_FILE, 41, 1)) BehaviorManager();
    s_instance->load("./Behaviors_pyarray.bin");
}

void BehaviorManager::resolveScripts()
{
    for (int i = 0; i < count; ++i)
        behaviors[i]->resolveScripts();
}

void BehaviorManager::tearDown()
{
    if (s_instance)
        delete s_instance;
    s_instance = 0;
}

bool BehaviorManager::load(const char *filename)
{
    FileSystemBase *fileSystem = FileSystemBase::s_fileSystemBase;
    IFileStream *stream = fileSystem->open(filename);
    ReadField(stream, count);
    if (count)
        behaviors = static_cast<Behavior **>(
            CustomAlloc(count * sizeof(Behavior *), BEHAVIOR_MANAGER_FILE, 69, 2));
    for (int i = 0; i < count; ++i)
        behaviors[i] = loadBehavior(stream);
    for (int i = 0; i < count; ++i)
        behaviors[i]->resolveChildren();
    fileSystem->close(stream);
    return true;
}

void BehaviorManager::unload()
{
    for (int i = 0; i < count; ++i)
        if (behaviors[i])
            delete behaviors[i];
    if (behaviors)
        delete[] behaviors;
    behaviors = 0;
}

Behavior *BehaviorManager::loadBehavior(IFileStream *stream)
{
    Data::Behavior data;
    data.read(stream);
    return new (CustomAlloc(sizeof(Behavior), BEHAVIOR_MANAGER_FILE, 100, 1)) Behavior(data);
}

Behavior *BehaviorManager::getBehavior(int index) const
{
    if (!behaviors || index < 0 || index >= count)
        return 0;
    return behaviors[index];
}
