// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param large-unit-insns=484 -fno-tree-copy-prop
// CCustomFileSystem::CreateAndOpenFile, apart from the other sources of the class because it
// expands the strings of the standard library.
//
// The limit is fitted (only 484 and 485 match) and stands for the size of the original file, where the inliner stopped after the
// second _M_clone in reserve and left _M_grab, reserve and _M_dispose of the last use as calls.
// -fno-tree-copy-prop decides the operand order of one comparison in _S_create.

typedef __SIZE_TYPE__ size_t;

extern "C" {
void *memcpy(void *destination, const void *source, size_t size);
char *strcpy(char *destination, const char *source);
char *strstr(const char *text, const char *pattern);
char *strrchr(const char *text, int character);
size_t strlen(const char *text);
}

void *CustomAlloc(size_t size, const char *file, int line, int hint);
void GlitchFree(void *memory);

inline void *operator new(size_t, void *place) throw() { return place; }
inline void *operator new(size_t size, const char *file, int line, int hint)
{
    return CustomAlloc(size, file, line, hint);
}
void *operator new(size_t size, int hint, int unknown, const char *file, int line);

namespace glitch {
namespace memory {
enum E_MEMORY_HINT { EMH_DEFAULT };
}
}

void *GlitchAlloc(size_t size, glitch::memory::E_MEMORY_HINT hint);

int atomicAdd(volatile int *counter, int amount);

namespace glitch {
class IReferenceCountedBase;
class IReferenceCounted;
void intrusive_ptr_release(const IReferenceCounted *object);

class IReferenceCountedBase {
public:
    mutable int references;
};

class IReferenceCounted {
public:
    virtual ~IReferenceCounted();
    virtual void onDelete();

    IReferenceCountedBase counter;
};

// Stand-in for callers elsewhere in the retail file: without used CCustomFileSystem::CreateAndOpenFile does not match.
__attribute__((used)) inline void intrusive_ptr_add_ref(const IReferenceCountedBase *object)
{
    atomicAdd(&object->references, 1);
}

namespace core {
template <class T, memory::E_MEMORY_HINT Hint>
class SAllocator {
public:
    template <class U>
    struct rebind {
        typedef SAllocator<U, Hint> other;
    };

    SAllocator() {}
    SAllocator(const SAllocator &) {}
    template <class U>
    SAllocator(const SAllocator<U, Hint> &) {}
    ~SAllocator() {}

    T *allocate(size_t count) { return static_cast<T *>(GlitchAlloc(count * sizeof(T), Hint)); }
    void deallocate(T *memory, size_t) { GlitchFree(memory); }
};

template <class T, memory::E_MEMORY_HINT Hint>
inline bool operator==(const SAllocator<T, Hint> &, const SAllocator<T, Hint> &)
{
    return true;
}
}
}

namespace boost {
template <class T>
class intrusive_ptr {
public:
    intrusive_ptr() : object(0) {}
    intrusive_ptr(T *pointer) : object(pointer)
    {
        if (object)
            glitch::intrusive_ptr_add_ref(&object->counter);
    }
    intrusive_ptr(const intrusive_ptr &other) : object(other.object)
    {
        if (object)
            glitch::intrusive_ptr_add_ref(&object->counter);
    }
    ~intrusive_ptr()
    {
        if (object)
            intrusive_ptr_release(object);
    }
    intrusive_ptr &operator=(const intrusive_ptr &other)
    {
        intrusive_ptr(other.object).swap(*this);
        return *this;
    }
    void swap(intrusive_ptr &other)
    {
        T *const pointer = object;
        object = other.object;
        other.object = pointer;
    }
    T *get() const { return object; }
    bool operator!() const { return object == 0; }
    typedef T *intrusive_ptr::*Boolean;
    operator Boolean() const { return object == 0 ? 0 : &intrusive_ptr::object; }

private:
    T *object;
};
}

// The atomic addition of the engine. Retail has no name for it (0x386c40); the name is inferred.
int atomicAdd(volatile int *counter, int amount);

namespace __gnu_cxx {
int __exchange_and_add(volatile int *counter, int amount);
void __atomic_add(volatile int *counter, int amount);

inline int __exchange_and_add_dispatch(int *counter, int amount) { return __exchange_and_add(counter, amount); }
inline void __atomic_add_dispatch(int *counter, int amount) { __atomic_add(counter, amount); }
}

namespace std {
void __throw_length_error(const char *message) __attribute__((noreturn));

template <class T>
class allocator {
public:
    allocator() {}
    allocator(const allocator &) {}
    ~allocator() {}
};

template <class Char>
struct char_traits {
    static size_t length(const Char *text) { return __builtin_strlen(text); }
    static void assign(Char &to, const Char &from) { to = from; }
    static Char *copy(Char *to, const Char *from, size_t count)
    {
        return static_cast<Char *>(__builtin_memcpy(to, from, count));
    }
};

// The parts of basic_string from libstdc++ 4.4.3 that operator+ needs.
template <class Char, class Traits, class Alloc>
class basic_string {
    struct _Rep_base {
        size_t _M_length;
        size_t _M_capacity;
        int _M_refcount;
    };

    struct _Rep : _Rep_base {
        static const size_t _S_max_size;
        static size_t _S_empty_rep_storage[];

        static _Rep &_S_empty_rep()
        {
            void *storage = reinterpret_cast<void *>(&_S_empty_rep_storage);
            return *reinterpret_cast<_Rep *>(storage);
        }
        bool _M_is_leaked() const { return this->_M_refcount < 0; }
        bool _M_is_shared() const { return this->_M_refcount > 0; }
        void _M_set_sharable() { this->_M_refcount = 0; }
        void _M_set_length_and_sharable(size_t length)
        {
            this->_M_set_sharable();
            this->_M_length = length;
            this->_M_refdata()[length] = Char();
        }
        Char *_M_refdata() throw() { return reinterpret_cast<Char *>(this + 1); }
        Char *_M_grab(const Alloc &first, const Alloc &second);
        // The body of _M_grab for the one call that retail expands.
        Char *expandedGrab(const Alloc &first, const Alloc &second)
        {
            return (!_M_is_leaked() && first == second) ? _M_refcopy() : _M_clone(first);
        }
        static _Rep *_S_create(size_t capacity, size_t oldCapacity, const Alloc &allocator);
        void _M_dispose(const Alloc &allocator)
        {
            if (__builtin_expect(this != &_S_empty_rep(), false))
                if (__gnu_cxx::__exchange_and_add_dispatch(&this->_M_refcount, -1) <= 0)
                    _M_destroy(allocator);
        }
        void _M_destroy(const Alloc &allocator) throw()
        {
            const size_t size = sizeof(_Rep_base) + (this->_M_capacity + 1) * sizeof(Char);
            typename Alloc::template rebind<char>::other(allocator).deallocate(reinterpret_cast<char *>(this), size);
        }
        Char *_M_refcopy() throw()
        {
            if (__builtin_expect(this != &_S_empty_rep(), false))
                __gnu_cxx::__atomic_add_dispatch(&this->_M_refcount, 1);
            return _M_refdata();
        }
        Char *_M_clone(const Alloc &allocator, size_t extra = 0);
    };

    struct _Alloc_hider : Alloc {
        _Alloc_hider(Char *text, const Alloc &allocator) : Alloc(allocator), _M_p(text) {}
        Char *_M_p;
    };

public:
    static const size_t npos = size_t(-1);

    basic_string(const basic_string &other)
        : _M_dataplus(other._M_rep()->_M_grab(Alloc(other.get_allocator()), other.get_allocator()),
                      other.get_allocator()) {}
    ~basic_string() { _M_rep()->_M_dispose(this->get_allocator()); }

    // operator+, but with the copy of this string expanded.
    basic_string joined(const Char *text) const
    {
        basic_string result(_M_rep()->expandedGrab(Alloc(this->get_allocator()), this->get_allocator()),
                            this->get_allocator());
        result.append(text);
        return result;
    }

    size_t size() const { return _M_rep()->_M_length; }
    size_t max_size() const { return _Rep::_S_max_size; }
    size_t capacity() const { return _M_rep()->_M_capacity; }
    void reserve(size_t wanted = 0);
    basic_string &append(const Char *text, size_t count);
    basic_string &append(const Char *text) { return this->append(text, Traits::length(text)); }
    const Char *c_str() const { return _M_data(); }
    Alloc get_allocator() const { return _M_dataplus; }

private:
    basic_string(Char *text, const Alloc &allocator) : _M_dataplus(text, allocator) {}
    Char *_M_data() const { return _M_dataplus._M_p; }
    Char *_M_data(Char *text) { return (_M_dataplus._M_p = text); }
    _Rep *_M_rep() const { return &((reinterpret_cast<_Rep *>(_M_data()))[-1]); }
    void _M_check_length(size_t oldCount, size_t newCount, const char *message) const
    {
        if (this->max_size() - (this->size() - oldCount) < newCount)
            __throw_length_error(message);
    }
    static bool before(const Char *left, const Char *right) { return left < right; }
    bool _M_disjunct(const Char *text) const
    {
        return before(text, _M_data()) || before(_M_data() + this->size(), text);
    }
    static void _M_copy(Char *to, const Char *from, size_t count)
    {
        if (count == 1)
            Traits::assign(*to, *from);
        else
            Traits::copy(to, from, count);
    }

    mutable _Alloc_hider _M_dataplus;
};

template <class Char, class Traits, class Alloc>
const size_t basic_string<Char, Traits, Alloc>::_Rep::_S_max_size = (((npos - sizeof(_Rep_base)) / sizeof(Char)) - 1) / 4;

template <class Char, class Traits, class Alloc>
typename basic_string<Char, Traits, Alloc>::_Rep *
basic_string<Char, Traits, Alloc>::_Rep::_S_create(size_t capacity, size_t oldCapacity, const Alloc &allocator)
{
    if (capacity > _S_max_size)
        __throw_length_error("basic_string::_S_create");
    const size_t pageSize = 4096;
    const size_t mallocHeaderSize = 4 * sizeof(void *);
    if (capacity > oldCapacity && capacity < 2 * oldCapacity)
        capacity = 2 * oldCapacity;
    size_t size = (capacity + 1) * sizeof(Char) + sizeof(_Rep);
    const size_t adjustedSize = size + mallocHeaderSize;
    if (adjustedSize > pageSize && capacity > oldCapacity) {
        const size_t extra = pageSize - adjustedSize % pageSize;
        capacity += extra / sizeof(Char);
        if (capacity > _S_max_size)
            capacity = _S_max_size;
        size = (capacity + 1) * sizeof(Char) + sizeof(_Rep);
    }
    void *const place = typename Alloc::template rebind<char>::other(allocator).allocate(size);
    _Rep *const rep = new (place) _Rep;
    rep->_M_capacity = capacity;
    rep->_M_set_sharable();
    return rep;
}

template <class Char, class Traits, class Alloc>
Char *basic_string<Char, Traits, Alloc>::_Rep::_M_clone(const Alloc &allocator, size_t extra)
{
    const size_t requested = this->_M_length + extra;
    _Rep *const rep = _Rep::_S_create(requested, this->_M_capacity, allocator);
    if (this->_M_length)
        _M_copy(rep->_M_refdata(), _M_refdata(), this->_M_length);
    rep->_M_set_length_and_sharable(this->_M_length);
    return rep->_M_refdata();
}

template <class Char, class Traits, class Alloc>
void basic_string<Char, Traits, Alloc>::reserve(size_t wanted)
{
    if (wanted != this->capacity() || _M_rep()->_M_is_shared()) {
        if (wanted < this->size())
            wanted = this->size();
        const Alloc allocator = this->get_allocator();
        Char *const text = _M_rep()->_M_clone(allocator, wanted - this->size());
        _M_rep()->_M_dispose(allocator);
        _M_data(text);
    }
}

template <class Char, class Traits, class Alloc>
basic_string<Char, Traits, Alloc> &basic_string<Char, Traits, Alloc>::append(const Char *text, size_t count)
{
    if (count) {
        _M_check_length(size_t(0), count, "basic_string::append");
        const size_t length = count + this->size();
        if (length > this->capacity() || _M_rep()->_M_is_shared()) {
            if (_M_disjunct(text)) {
                this->reserve(length);
            } else {
                const size_t offset = text - _M_data();
                this->reserve(length);
                text = _M_data() + offset;
            }
        }
        _M_copy(_M_data() + this->size(), text, count);
        _M_rep()->_M_set_length_and_sharable(length);
    }
    return *this;
}

template <class Char, class Traits, class Alloc>
inline basic_string<Char, Traits, Alloc> operator+(const basic_string<Char, Traits, Alloc> &left, const Char *right)
{
    basic_string<Char, Traits, Alloc> text(left);
    text.append(right);
    return text;
}

template <class T, class Alloc = allocator<T> >
class vector {
public:
    size_t size() const { return last - first; }
    T &operator[](size_t index) { return first[index]; }

private:
    T *first;
    T *last;
    T *limit;
};
}

typedef std::basic_string<char, std::char_traits<char>,
                          glitch::core::SAllocator<char, glitch::memory::EMH_DEFAULT> > GlitchString;

namespace glf {
class Fs;

namespace ios {
enum openflag {
    READ = 1,
    WRITE = 2,
    APPEND = 4,
    BINARY = 2048
};
inline openflag operator|(openflag a, openflag b) { return openflag(int(a) | int(b)); }
}

class Stream {
public:
    virtual ~Stream();
    bool IsOpened() const;
};

class FileStream : public Stream {
public:
    FileStream(const char *name, ios::openflag flags);

private:
    unsigned char unknown_04[1392 - 4];
};

class ReadWriteMutexLock {
public:
    // Retail schedules the calls of writeLock and NormalizePath as for functions with a result;
    // the type of the result is inferred.
    int writeLock(unsigned int unknown);
    void writeUnlock();
};

int Stricmp(const char *left, const char *right);
int NormalizePath(char *destination, unsigned int size, const char *path);
}

namespace glitch {
namespace io {
class IReadFile : public IReferenceCounted {
};
class IWriteFile;

class CGlfFileSystem : public IReferenceCounted {
public:
    CGlfFileSystem(glf::Fs &fs);
    virtual ~CGlfFileSystem();
    virtual boost::intrusive_ptr<IReadFile> createAndOpenFile(const char *name);
    virtual void createMemoryReadFile(void *memory, int size, const char *name, bool deleteMemory);
    virtual void createAndWriteFile(const char *name, bool append, bool unknown);
    virtual void createAndWriteTempFile();
    virtual int addZipFileArchive(const char *name, bool ignoreCase, bool ignorePaths, unsigned int unknown);
    virtual int addFolderFileArchive(const char *name, bool ignoreCase, bool ignorePaths);
    virtual int addPakFileArchive(const char *name, bool ignoreCase, bool ignorePaths);
    virtual int addObfuscationFileMap(const char *name, unsigned char key, const GlitchString &path);
    virtual bool removeFileArchive(const char *name);
    virtual const char *getWorkingDirectory() const;
    virtual bool changeWorkingDirectoryTo(const char *name);
    virtual GlitchString getAbsolutePath(const GlitchString &name) const;
    virtual GlitchString getFileDir(const GlitchString &name) const;
    virtual GlitchString getFileBasename(const GlitchString &name, bool keepExtension) const;
    virtual void createFileList() const;
    virtual bool existFile(const char *name) const;
    virtual bool existFile(const GlitchString &name) const;
    virtual void createXMLReader(const char *name);
    virtual void createXMLReader(const boost::intrusive_ptr<IReadFile> &file);
    virtual void createXMLReaderUTF8(const char *name);
    virtual void createXMLReaderUTF8(const boost::intrusive_ptr<IReadFile> &file);
    virtual void createXMLWriter(const char *name);
    virtual void createXMLWriter(const boost::intrusive_ptr<IWriteFile> &file);
    virtual void createEmptyAttributes(void *driver);
    virtual void clear();
    virtual void releaseUnusedPoolHandles();
    virtual void releaseUnusedPoolHandles(const char *name);

    static glf::ReadWriteMutexLock RWLock;

private:
    unsigned char unknown_08[48 - 8];
};
}
}

class CCustomPakReader : public glitch::IReferenceCounted {
public:
    CCustomPakReader(boost::intrusive_ptr<glitch::io::IReadFile> file, bool ignoreCase, bool ignorePaths);
    virtual boost::intrusive_ptr<glitch::io::IReadFile> openFile(const char *name); // the name is inferred

private:
    unsigned char unknown_08[48 - 8];
};

class CCustomFileSystem : public glitch::io::CGlfFileSystem {
public:
    CCustomFileSystem(glf::Fs &fs);
    virtual ~CCustomFileSystem();
    virtual boost::intrusive_ptr<glitch::io::IReadFile> createAndOpenFile(const char *name);
    virtual int addFolderFileArchive(const char *name, bool ignoreCase, bool ignorePaths);
    virtual GlitchString getAbsolutePath(const GlitchString &name) const;
    virtual boost::intrusive_ptr<glitch::io::IReadFile> CreateAndOpenFile(const char *name);
    virtual int addCustomPakArchive(const char *name, bool ignoreCase, bool ignorePaths);

    static glf::Stream *openFile(const char *name, const char *mode);

private:
    // Looks into the archives first; retail has it in line and without a name.
    boost::intrusive_ptr<glitch::io::IReadFile> findOrOpen(const char *name);
    std::vector<CCustomPakReader *, glitch::core::SAllocator<CCustomPakReader *, glitch::memory::EMH_DEFAULT> >
        archives;                       // 0x30
    std::vector<GlitchString> folders;  // 0x3c
};

// Stand-ins for uses elsewhere in the retail file: without them CCustomFileSystem::CreateAndOpenFile does not match.
template void GlitchString::_M_copy(char *, const char *, size_t);
template void GlitchString::_Rep::_M_dispose(const glitch::core::SAllocator<char, glitch::memory::EMH_DEFAULT> &);

// Stand-in for uses elsewhere in the retail file: without it CCustomFileSystem::CreateAndOpenFile does not match.
template size_t std::char_traits<char>::length(const char *);
inline GlitchString pathInFolder(const GlitchString &folder, const char *name)
{
    return folder.joined("/") + name;
}

// Holds the lock of the file system while a file is opened.
struct WriteLock {
    WriteLock() { glitch::io::CGlfFileSystem::RWLock.writeLock(0); }
    ~WriteLock() { glitch::io::CGlfFileSystem::RWLock.writeUnlock(); }
};

inline boost::intrusive_ptr<glitch::io::IReadFile> CCustomFileSystem::findOrOpen(const char *name)
{
    WriteLock lock;
    for (unsigned int i = 0; i < archives.size(); ++i) {
        boost::intrusive_ptr<glitch::io::IReadFile> file = archives[i]->openFile(name);
        if (file)
            return file;
        for (unsigned int j = 0; j < folders.size(); ++j) {
            GlitchString path = pathInFolder(folders[j], name);
            boost::intrusive_ptr<glitch::io::IReadFile> found = archives[i]->openFile(path.c_str());
            if (found)
                return found;
        }
    }
    return CGlfFileSystem::createAndOpenFile(name);
}

boost::intrusive_ptr<glitch::io::IReadFile> CCustomFileSystem::CreateAndOpenFile(const char *name)
{
    return findOrOpen(name);
}
