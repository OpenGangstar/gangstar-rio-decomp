// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
#include <stddef.h>

// Members without a retail symbol are named after their use.

void *CustomAlloc(unsigned int size, const char *file, int line, int category);
void CustomFree(void *memory, int category);
void operator delete(void *memory) throw();

extern "C" size_t strlen(const char *text);
extern "C" void *memset(void *memory, int value, size_t size);

// The Android layout.
struct statfs {
    unsigned int f_type;
    unsigned int f_bsize;
    unsigned long long f_blocks;
    unsigned long long f_bfree;
    unsigned long long f_bavail;
    unsigned long long f_files;
    unsigned long long f_ffree;
    int f_fsid[2];
    unsigned int f_namelen;
    unsigned int f_frsize;
    unsigned int f_spare[5];
};
extern "C" int statfs(const char *path, struct statfs *status);

inline void *operator new(size_t size, const char *file, int line, int category)
{
    return CustomAlloc(size, file, line, category);
}
inline void *operator new(size_t, void *memory) throw() { return memory; }

namespace __gnu_cxx {
int __exchange_and_add(volatile int *value, int change);

template <class Iterator, class Container> class __normal_iterator {
public:
    explicit __normal_iterator(const Iterator &iterator) : current(iterator) {}
    Iterator operator->() const { return current; }
    __normal_iterator &operator++()
    {
        ++current;
        return *this;
    }
    const Iterator &base() const { return current; }

private:
    Iterator current;
};
template <class Iterator, class Container>
inline bool operator!=(const __normal_iterator<Iterator, Container> &a, const __normal_iterator<Iterator, Container> &b)
{
    return a.base() != b.base();
}
} // namespace __gnu_cxx

template <class T> class GameAllocator {};

namespace std {
template <class T> class allocator {
public:
    allocator() {}
    allocator(const allocator &) {}
    ~allocator() {}
};
template <class T> struct char_traits;

// The parts of the copy-on-write string that are used here.
template <class Char, class Traits, class Allocator> class basic_string {
public:
    basic_string(const Char *text, const Allocator &allocator = Allocator());
    basic_string(const basic_string &other);
    ~basic_string() { rep()->_M_dispose(Allocator()); }
    basic_string &operator=(const Char *text) { return assign(text, strlen(text)); }
    basic_string &assign(const Char *text, size_t length);
    const Char *c_str() const { return data; }

private:
    struct _Rep {
        size_t length;
        size_t capacity;
        int references;

        static size_t _S_empty_rep_storage[];
        static _Rep &empty() { return *reinterpret_cast<_Rep *>(&_S_empty_rep_storage); }
        // Retail does not inline this function here.
        __attribute__((noinline)) void _M_dispose(const Allocator &allocator)
        {
            if (__builtin_expect(this != &empty(), false))
                if (__gnu_cxx::__exchange_and_add(&references, -1) <= 0)
                    _M_destroy(allocator);
        }
        void _M_destroy(const Allocator &allocator) throw();
    };
    _Rep *rep() const { return reinterpret_cast<_Rep *>(data) - 1; }

    Char *data;
};
typedef basic_string<char, char_traits<char>, allocator<char> > string;
// Stand-in for the same declaration in the library's header: without it GameDataFilesMgr::GameDataFilesMgr and 1 more do not match.
extern template class basic_string<char, char_traits<char>, allocator<char> >;

template <class T, class Allocator> class vector {
public:
    typedef __gnu_cxx::__normal_iterator<T *, vector> iterator;

    typedef __gnu_cxx::__normal_iterator<const T *, vector> const_iterator;

    vector() : start(0), finish(0), limit(0) {}
    ~vector()
    {
        for (T *element = start, *end = finish; element != end; ++element)
            element->~T();
        if (start)
            CustomFree(start, 0);
    }
    iterator begin() { return iterator(start); }
    const_iterator begin() const { return const_iterator(start); }
    const_iterator end() const { return const_iterator(finish); }
    iterator end() { return iterator(finish); }
    void push_back(const T &value);

private:
    T *start;
    T *finish;
    T *limit;
};
} // namespace std

namespace glf {
namespace fs {
const char *GetHomeDir();
}
char *VJoinPath(char *path, unsigned int size, unsigned int count, ...);

class SingletonDeleteTrick {
public:
    SingletonDeleteTrick() : isDeleted(false) {}
    virtual ~SingletonDeleteTrick() { isDeleted = true; }

private:
    bool isDeleted;
};
} // namespace glf

class Preferences {
public:
    static const char *GetDefaultFilename();
};

class SaveGame {
public:
    static const char *GetDefaultFilename();
    static const char *GetDefaultScriptsFilename();
};

class MemoryMappedFile {
public:
    enum CreationMode { MODE_NONE, MODE_1, MODE_NOT_MAPPED, MODE_3 }; // Names inferred.

    MemoryMappedFile();
    ~MemoryMappedFile();
    bool createAndMap(const char *path, unsigned int size, CreationMode mode);
    void clear() { memset(data, 0, size); }

private:
    int unknown_00[2];
    void *data;
    unsigned int size;
    int unknown_10[2];
};

// Creates the writable files of the game and keeps those that are memory mapped.
class GameDataFilesMgr : public glf::SingletonDeleteTrick {
public:
    enum mmfID { ID_NONE = -1, ID_PHYSICS, ID_1, ID_PREFERENCES, ID_SAVE_GAME, ID_SAVE_GAME_SCRIPTS };

    struct FileInfo {
        FileInfo();

        mmfID id;
        std::string name;
        int size; // In KiB.
        MemoryMappedFile::CreationMode mode;
        MemoryMappedFile *file;
    };

    GameDataFilesMgr();
    virtual ~GameDataFilesMgr();
    bool init();
    MemoryMappedFile *getFile(mmfID id);
    unsigned long long getFreeSpace() const;
    unsigned long long getSpaceRequiredForGameFiles() const;
    bool deleteFile(mmfID id);

private:
    typedef std::vector<FileInfo, GameAllocator<FileInfo> > FileList;

    bool initialized;
    FileList files;
    bool isSpaceMissing;
};

GameDataFilesMgr::FileInfo::FileInfo() : id(ID_NONE), name("")
{
    size = 0;
    mode = MemoryMappedFile::MODE_NONE;
    file = 0;
}

GameDataFilesMgr::GameDataFilesMgr() : initialized(false), isSpaceMissing(false)
{
    {
        FileInfo info;
        info.id = ID_PREFERENCES;
        info.name = Preferences::GetDefaultFilename();
        info.size = 1;
        info.mode = MemoryMappedFile::MODE_NOT_MAPPED;
        files.push_back(info);
    }
    {
        FileInfo info;
        info.id = ID_SAVE_GAME;
        info.name = SaveGame::GetDefaultFilename();
        info.size = 4;
        info.mode = MemoryMappedFile::MODE_NOT_MAPPED;
        files.push_back(info);
    }
    {
        FileInfo info;
        info.id = ID_SAVE_GAME_SCRIPTS;
        info.name = SaveGame::GetDefaultScriptsFilename();
        info.size = 1;
        info.mode = MemoryMappedFile::MODE_NOT_MAPPED;
        files.push_back(info);
    }
    {
        FileInfo info;
        info.id = ID_PHYSICS;
        info.name = "physic.bin";
        info.size = 18432;
        info.mode = MemoryMappedFile::MODE_3;
        files.push_back(info);
    }
}

bool GameDataFilesMgr::init()
{
    if (!initialized) {
        initialized = true;
        isSpaceMissing = false;
        for (FileList::iterator info = files.begin(); info != files.end(); ++info) {
            const unsigned int size = info->size * 1024;
            if (size <= getFreeSpace()) {
                if (info->mode != MemoryMappedFile::MODE_NOT_MAPPED) {
                    info->file = new ("e:\\HRP\\GangstarRio\\project_vs2008/../sources_spec/Utils/GameDataFilesMgr.cpp", 130, 1)
                        MemoryMappedFile;
                    if (!info->file)
                        return false;
                    if (!info->file->createAndMap(info->name.c_str(), size, info->mode))
                        return false;
                }
            } else {
                isSpaceMissing = true;
            }
        }
    }
    return true;
}

MemoryMappedFile *GameDataFilesMgr::getFile(mmfID id)
{
    if (initialized) {
        for (FileList::iterator info = files.begin(); info != files.end(); ++info) {
            if (info->id == id)
                return info->file;
        }
    }
    return 0;
}

unsigned long long GameDataFilesMgr::getFreeSpace() const
{
    char path[1024];
    struct statfs status;
    glf::VJoinPath(path, sizeof(path), 2, glf::fs::GetHomeDir(), ".");
    statfs(path, &status);
    return status.f_bavail * status.f_bsize;
}

unsigned long long GameDataFilesMgr::getSpaceRequiredForGameFiles() const
{
    unsigned long long total = 0;
    for (FileList::const_iterator info = files.begin(); info != files.end(); ++info)
        total += static_cast<unsigned int>(info->size * 1024);
    return total;
}

// Clears the mapped contents; the result is always false.
bool GameDataFilesMgr::deleteFile(mmfID id)
{
    MemoryMappedFile *file = getFile(id);
    if (file)
        file->clear();
    return false;
}
