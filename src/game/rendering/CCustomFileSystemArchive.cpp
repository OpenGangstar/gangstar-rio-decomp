// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
// CCustomFileSystem::addCustomPakArchive, apart from CCustomFileSystem.cpp because it expands the growth of the library's vector.
// The class views are partial, and members without a name in the binary are named after their use.

#define GAME_VECTOR_GROWTH
#include "../core/LibraryContainers.h"

void GlitchFree(void *memory);

void *operator new(size_t size, int hint, int unknown, const char *file, int line);

namespace glitch {
namespace memory {
enum E_MEMORY_HINT { EMH_DEFAULT };
}
}

void *GlitchAlloc(size_t size, glitch::memory::E_MEMORY_HINT hint);

namespace glitch {
class IReferenceCountedBase;
class IReferenceCounted;
void intrusive_ptr_add_ref(const IReferenceCountedBase *object);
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

inline void addReference(const IReferenceCounted *object)
{
    __sync_add_and_fetch(&object->counter.references, 1);
}

namespace core {
template <class T, memory::E_MEMORY_HINT Hint>
class SAllocator {
public:
    SAllocator() {}
    SAllocator(const SAllocator &) {}
    ~SAllocator() {}

    size_t max_size() const { return size_t(-1) / sizeof(T); }
    T *allocate(size_t count) { return static_cast<T *>(GlitchAlloc(count * sizeof(T), Hint)); }
    void deallocate(T *memory, size_t)
    {
        if (memory)
            GlitchFree(memory);
    }
    void construct(T *place, const T &value) { ::new (place) T(value); }
};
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
            glitch::addReference(object);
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
    operator bool() const { return object != 0; }

private:
    T *object;
};
}

typedef std::basic_string<char, std::char_traits<char>,
                          glitch::core::SAllocator<char, glitch::memory::EMH_DEFAULT> > GlitchString;

namespace glf {
class Fs;

class ReadWriteMutexLock {
public:
    int writeLock(unsigned int unknown);
    void writeUnlock();
};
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

private:
    unsigned char unknown_08[48 - 8];
};

// The library moves plain data as one block. This special form of copy_backward() is a stand-in for the library's own.
namespace std {
template <>
inline CCustomPakReader **copy_backward(CCustomPakReader **first, CCustomPakReader **last, CCustomPakReader **result)
{
    const int count = last - first;
    __builtin_memmove(result - count, first, sizeof(CCustomPakReader *) * count);
    return result - count;
}
}

typedef std::vector<CCustomPakReader *, glitch::core::SAllocator<CCustomPakReader *, glitch::memory::EMH_DEFAULT> > ArchiveList;

namespace std {
// The library asks a copy of the allocator. The copy leaves no code, but it ends a block, which decides the size of the
// expanded growth. Writing it here is a stand-in for the library's own max_size().
template <>
inline size_t ArchiveList::max_size() const
{
    return glitch::core::SAllocator<CCustomPakReader *, glitch::memory::EMH_DEFAULT>(this->_M_get_Tp_allocator()).max_size();
}
}

// The list with the two halves of push_back(). The class, append() and add() are inferred: retail has only their code, expanded.
// "used" on both is a stand-in that keeps GCC from expanding them before it estimates the branches.
struct ReaderList : ArchiveList {
    // Stores an element where there is room. "end() + 1" in place of "++_M_finish" is fitted: it leaves the second read of the end of
    // the list in the store, as in retail.
    __attribute__((used)) void append(CCustomPakReader **place, CCustomPakReader *const &value)
    {
        _M_impl.construct(place, value);
        _M_impl._M_finish = (end() + 1).base();
    }

    // The result is fitted and counts as the one branch hint of this function: nobody reads it. GCC takes a path that returns a
    // negative number and holds a call for unlikely (8.8 percent), and retail has the store behind the growth, in front of the failures.
    __attribute__((used)) int add(CCustomPakReader *const &value)
    {
        if (_M_impl._M_finish != _M_impl._M_end_of_storage) {
            append(_M_impl._M_finish, value);
            return -1;
        }
        _M_insert_aux(end(), value);
        return 0;
    }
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
    __attribute__((used)) static int createReader(const boost::intrusive_ptr<glitch::io::IReadFile> &file, bool ignoreCase, bool ignorePaths, CCustomPakReader *&reader);

private:
    ReaderList archives;                // 0x30
    std::vector<GlitchString> folders;  // 0x3c
};

// Creates the reader of an archive. Returns 0, or -1 when the file does not open. The function and its name are inferred: retail
// has only its code, expanded. "used" is a stand-in that delays the expansion.
inline int CCustomFileSystem::createReader(const boost::intrusive_ptr<glitch::io::IReadFile> &file, bool ignoreCase, bool ignorePaths, CCustomPakReader *&reader)
{
    if (file) {
        reader = new (0, 0, "e:\\HRP\\GangstarRio\\project_vs2008/../sources_spec/Game/GLitchExtensions/CCustomFileSystem.cpp",
                      182) CCustomPakReader(file, ignoreCase, ignorePaths);
        if (reader)
            return 0;
    }
    return -1;
}

// Returns the index of the new archive, or -1 when the file does not open.
int CCustomFileSystem::addCustomPakArchive(const char *name, bool ignoreCase, bool ignorePaths)
{
    boost::intrusive_ptr<glitch::io::IReadFile> file = createAndOpenFile(name);
    CCustomPakReader *reader;
    if (createReader(file, ignoreCase, ignorePaths, reader) < 0)
        return -1;
    archives.add(reader);
    return archives.size() - 1;
}
