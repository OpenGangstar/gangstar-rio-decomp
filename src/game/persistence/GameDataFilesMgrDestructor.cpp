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
    __normal_iterator() : current(Iterator()) {}
    explicit __normal_iterator(const Iterator &iterator) : current(iterator) {}
    Iterator operator->() const { return current; }
    __typeof__(**(Iterator *)0) &operator*() const { return *current; }
    __normal_iterator operator++(int) { return __normal_iterator(current++); }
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
inline bool operator==(const __normal_iterator<Iterator, Container> &a, const __normal_iterator<Iterator, Container> &b)
{
    return a.base() == b.base();
}
template <class Iterator, class Container>
inline bool operator!=(const __normal_iterator<Iterator, Container> &a, const __normal_iterator<Iterator, Container> &b)
{
    return a.base() != b.base();
}
} // namespace __gnu_cxx

template <class T> class GameAllocator {
public:
    GameAllocator() throw() {}
    GameAllocator(const GameAllocator &) throw() {}
    ~GameAllocator() throw() {}
    void deallocate(T *memory, size_t) { CustomFree(memory, 0); }
    void destroy(T *object) { object->~T(); }
};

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
        void _M_dispose(const Allocator &allocator)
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
extern template class basic_string<char, char_traits<char>, allocator<char> >;

template <class Iterator, class Allocator> inline void _Destroy(Iterator first, Iterator last, Allocator &allocator)
{
    for (; first != last; ++first)
        allocator.destroy(&*first);
}

template <class T, class Allocator> struct _Vector_base {
    struct _Vector_impl : Allocator {
        T *_M_start;
        T *_M_finish;
        T *_M_end_of_storage;

        _Vector_impl() : Allocator(), _M_start(0), _M_finish(0), _M_end_of_storage(0) {}
    };

    Allocator &_M_get_Tp_allocator() { return *static_cast<Allocator *>(&this->_M_impl); }

    _Vector_base() : _M_impl() {}
    ~_Vector_base()
    {
        _M_deallocate(this->_M_impl._M_start, this->_M_impl._M_end_of_storage - this->_M_impl._M_start);
    }
    void _M_deallocate(T *memory, size_t count)
    {
        if (memory)
            _M_impl.deallocate(memory, count);
    }

    _Vector_impl _M_impl;
};

template <class T, class Allocator> class vector : protected _Vector_base<T, Allocator> {
public:
    typedef __gnu_cxx::__normal_iterator<T *, vector> iterator;
    typedef __gnu_cxx::__normal_iterator<const T *, vector> const_iterator;

    vector() {}
    ~vector() { std::_Destroy(this->_M_impl._M_start, this->_M_impl._M_finish, this->_M_get_Tp_allocator()); }
    iterator begin() { return iterator(this->_M_impl._M_start); }
    const_iterator begin() const { return const_iterator(this->_M_impl._M_start); }
    const_iterator end() const { return const_iterator(this->_M_impl._M_finish); }
    iterator end() { return iterator(this->_M_impl._M_finish); }
    size_t size() const { return size_t(end() - begin()); }
    T &operator[](size_t index) { return *(this->_M_impl._M_start + index); }
    void push_back(const T &value);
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

GameDataFilesMgr::~GameDataFilesMgr()
{
    for (FileList::iterator info = files.begin(); info != files.end(); ++info)
        delete info->file;
}
