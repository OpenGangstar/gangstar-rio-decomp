// FLAGS: -O3 -fstack-protector -fno-strict-aliasing -fsigned-char
// Adapted from gangstar-mv-decomp src/game/persistence/FileManager.cpp.
// The unused member at +4 of ResourceState and FileManager has no observed role.

extern "C" {
__SIZE_TYPE__ strlen(const char*) __attribute__((pure));
int strcmp(const char*, const char*) __attribute__((pure));
int strncmp(const char*, const char*, __SIZE_TYPE__) __attribute__((pure));
int strcasecmp(const char*, const char*) __attribute__((pure));
int strncasecmp(const char*, const char*, __SIZE_TYPE__) __attribute__((pure));
char* strchr(const char*, int) __attribute__((pure));
char* strcpy(char*, const char*);
}

// The parts of the reference-counted libstdc++ string that this file uses.
void CustomFree(void* memory, int hint);

template <class T> class GameAllocator {};

namespace std {
template <class Char> struct char_traits;

template <class Char, class Traits, class Alloc>
class basic_string {
    struct _Rep {
        __SIZE_TYPE__ length;
        __SIZE_TYPE__ capacity;
        int references;

        static __SIZE_TYPE__ _S_empty_rep_storage[];
        static _Rep& empty() { return *reinterpret_cast<_Rep*>(&_S_empty_rep_storage); }
        Char* text() { return reinterpret_cast<Char*>(this + 1); }
        void _M_dispose(const Alloc& allocator);
    };

public:
    basic_string() : data(_Rep::empty().text()) {}
    ~basic_string() { rep()->_M_dispose(Alloc()); }
    const Char* c_str() const { return data; }

private:
    _Rep* rep() const { return reinterpret_cast<_Rep*>(data) - 1; }

    Char* data;
};
}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > String;

class Stream {
public:
    virtual ~Stream() {}
    virtual void Close();
    virtual int Read(void* destination, int size) = 0;
    virtual int Write(const void* source, int size) = 0;
    virtual void Seek(int offset, int origin) = 0;
    virtual int Tell() const = 0;
    virtual void Write(Stream& source, int size);
    virtual int Peek(void* destination, int size);

protected:
    bool isOpen;
};

class BufferStream : public Stream {
public:
    BufferStream(int mode, int size, void* buffer);
    virtual ~BufferStream();
    virtual void Close();
    virtual int Read(void* destination, int size);
    virtual int Write(const void* source, int size);
    virtual void Seek(int offset, int origin);
    virtual int Tell() const;
    virtual void Write(Stream& source, int size);

private:
    char localBuffer[1024];
    int mode;
    char* data;
    int size;
    int capacity;
    int position;
    bool ownsBuffer;
};

class DataStream : public Stream {
public:
    enum endian { LittleEndian, BigEndian };

    DataStream(Stream& stream, endian order);
    virtual ~DataStream() {}
    virtual int Read(void* destination, int size);
    virtual int Write(const void* source, int size);
    virtual void Seek(int offset, int origin);
    virtual int Tell() const;

    int ReadInt();
    void ReadString(String& text);

private:
    Stream* stream;
    bool swapBytes;
};

typedef char BufferStreamStackSize[sizeof(BufferStream) == 0x420 ? 1 : -1];
typedef char DataStreamStackSize[sizeof(DataStream) == 0x10 ? 1 : -1];

namespace Structs {
struct FileEntry {
    String dvdName; // +0
    String name;    // +4

    void Read(DataStream& stream)
    {
        stream.ReadString(dvdName);
        stream.ReadString(name);
    }
};
}

void* CustomAlloc(unsigned int size, const char* file, int line, int type);

inline void* operator new(unsigned int size, const char* file, int line, int type)
{
    return CustomAlloc(size, file, line, type);
}

inline void* operator new[](unsigned int size, const char* file, int line, int type)
{
    return CustomAlloc(size, file, line, type);
}

class FileStream {
public:
    static void* Load(const char* name, int* size);
    static void Unload(void* memory);
};

class FileManager {
public:
    FileManager(bool argMapping);
    ~FileManager();

    static void Init();
    static void InitArgMapping();
    static void Destroy();

    static FileManager* s_mgr;

    int _GetNumMappings();
    Structs::FileEntry* _GetMapping(int id);
    int _GetFileSize(int id);
    const char* _GetDvdName(int id);
    const char* _GetName(int id);
    static void StringToShortName(char* text, int length);
    static void StringToBaseName(char* text, int length);
    static void StringToBaseName(char* text);
    static void StringToShortName(char* text);
    void _Debug_ClearLoadedRessources();
    int _Debug_GetLoadedRessourcesCount();
    int _Debug_GetLoadedRessources(int* ids);
    int _Debug_GetMaxFileCount();
    int _GetIdFromDvdName(const char* name);
    int _GetResIdsFromDvdFolder(const char* folder, int* ids, int capacity);
    int _GetNamesFromPrefix(const char* prefix, char (*names)[256]);
    void* _Load(int id, int* size);
    void _Unload(void* memory);
    void _Unload(int id);
    int _GetFirstIdFromPrefix(const char* prefix);
    int _GetId(const char* name);

private:
    struct MappingIndex {
        int size() const { return count; }
        Structs::FileEntry& operator[](int i) { return entries[i]; }

        int count;
        Structs::FileEntry* entries;
    };
    struct ResourceState {
        ResourceState() : references(0), data(0), size(0), loaded(false) {}

        int references; // +0
        void* data;     // +4
        int size;       // +8
        bool loaded;    // +12
    };
    MappingIndex* index;      // +0
    void* unknown4;           // +4
    ResourceState* resources; // +8
};

int FileManager::_GetNumMappings()
{
    return index->count;
}

Structs::FileEntry* FileManager::_GetMapping(int id) { return &index->entries[id]; }
int FileManager::_GetFileSize(int id) { return resources[id].size; }

const char* FileManager::_GetDvdName(int id)
{
    return index->entries[id].dvdName.c_str();
}

const char* FileManager::_GetName(int id) { return index->entries[id].name.c_str(); }

void FileManager::StringToShortName(char* text, int length)
{
    for (int i = 0; i < length - 1; ++i) {
        if (text[i] == '.') text[i] = '_';
        else if (text[i] >= 'A' && text[i] <= 'Z') text[i] += 'a' - 'A';
    }
}

void FileManager::StringToBaseName(char* text, int length)
{
    for (int i = length - 1; i >= 0; --i) {
        if (text[i] == '_') text[i] = 0;
    }
}

void FileManager::_Debug_ClearLoadedRessources()
{
    for (int i = 0; i < index->count; ++i) resources[i].loaded = false;
}

int FileManager::_Debug_GetLoadedRessourcesCount()
{
    int count = 0;
    for (int i = 0; i < index->size(); ++i) {
        ResourceState& resource = resources[i];
        if (resource.loaded) ++count;
    }
    return count;
}

int FileManager::_Debug_GetLoadedRessources(int* ids)
{
    int count = 0;
    for (int i = 0; i < index->count; ++i) {
        if (resources[i].loaded) ids[count++] = i;
    }
    return count;
}

int FileManager::_Debug_GetMaxFileCount()
{
    return index->count;
}

void FileManager::StringToBaseName(char* text)
{
    StringToBaseName(text, strlen(text));
}

void FileManager::StringToShortName(char* text)
{
    StringToShortName(text, strlen(text));
}

int FileManager::_GetIdFromDvdName(const char* name)
{
    for (int i = 0; i < index->count; ++i) {
        if (!strcasecmp(index->entries[i].dvdName.c_str(), name)) return i;
    }
    return -1;
}

int FileManager::_GetResIdsFromDvdFolder(const char* folder, int* ids, int)
{
    int length = strlen(folder);
    int count = 0;
    for (int i = 0; i < index->count; ++i) {
        const char* name = index->entries[i].dvdName.c_str();
        if (!strncasecmp(name, folder, length)) {
            name += length;
            if (*name == '/') ++name;
            if (!strchr(name, '/')) {
                if (ids) ids[count] = i;
                ++count;
            }
        }
    }
    return count;
}

int FileManager::_GetNamesFromPrefix(const char* prefix, char (*names)[256])
{
    int length = strlen(prefix);
    int count = 0;
    for (int i = 0; i < index->count; ++i) {
        const char* name = index->entries[i].name.c_str();
        if (!strncasecmp(name, prefix, length)) {
            strcpy(names[count], name);
            ++count;
        }
    }
    return count;
}

void* FileManager::_Load(int id, int* size)
{
    ResourceState& resource = resources[id];
    if (resource.references > 0) {
        ++resource.references;
        if (size) *size = resource.size;
        return resource.data;
    }
    const char* name = index->entries[id].dvdName.c_str();
    resource.references = 1;
    resource.data = FileStream::Load(name, &resource.size);
    if (size) *size = resource.size;
    resource.loaded = true;
    return resource.data;
}

void FileManager::_Unload(void* memory)
{
    if (!memory) return;
    for (int i = 0; i < index->count; ++i) {
        ResourceState& resource = resources[i];
        if (resource.data == memory) {
            if (--resource.references == 0) {
                FileStream::Unload(memory);
                resource.data = 0;
            }
            return;
        }
    }
}

void FileManager::_Unload(int id)
{
    ResourceState& resource = resources[id];
    if (--resource.references == 0) {
        FileStream::Unload(resource.data);
        resource.data = 0;
    }
}

int FileManager::_GetId(const char* name)
{
    for (int i = 0; i < index->count; ++i) {
        const char* entry = index->entries[i].name.c_str();
        if (!strcmp(entry, name) || !strcasecmp(entry, name)) return i;
    }
    return -1;
}

#define FILE_MANAGER_SOURCE "e:\\HRP\\GangstarRio\\project_vs2008/../sources/Utils/Res/FileManager.cpp"

FileManager::FileManager(bool) : index(0)
{
    int size;
    void* memory = FileStream::Load("./Res.array", &size);
    BufferStream input(1, size, memory);
    DataStream stream(input, DataStream::BigEndian);

    index = new (FILE_MANAGER_SOURCE, 89, 1) MappingIndex;
    index->count = stream.ReadInt();
    index->entries = new (FILE_MANAGER_SOURCE, 91, 2) Structs::FileEntry[index->count];
    for (int i = 0; i < index->count; ++i)
        index->entries[i].Read(stream);

    stream.Stream::Close();
    input.BufferStream::Close();
    FileStream::Unload(memory);
    resources = new (FILE_MANAGER_SOURCE, 99, 2) ResourceState[index->count];
}

template <class T> void SafeDeleteArray(T*& array);

FileManager::~FileManager()
{
    SafeDeleteArray(index->entries);
    ::operator delete(index);

    delete[] resources;
    resources = 0;
}

// The singleton is allocated through the game's tagged allocator; the bool
// constructor argument selects argument mapping.
void FileManager::InitArgMapping()
{
    s_mgr = new (FILE_MANAGER_SOURCE, 53, 1) FileManager(true);
}

void FileManager::Init()
{
    s_mgr = new (FILE_MANAGER_SOURCE, 48, 1) FileManager(false);
}

void FileManager::Destroy()
{
    delete s_mgr;
    s_mgr = 0;
}

int FileManager::_GetFirstIdFromPrefix(const char* prefix)
{
    for (int i = 0; i < index->count; ++i) {
        const char* name = index->entries[i].name.c_str();
        if (!strncmp(name, prefix, strlen(prefix)) || !strncasecmp(name, prefix, strlen(prefix))) return i;
    }
    return -1;
}
