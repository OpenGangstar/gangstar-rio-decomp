// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
typedef __SIZE_TYPE__ size_t;

extern "C" {
size_t strlen(const char *text);
int strcmp(const char *left, const char *right);
void __assert2(const char *file, int line, const char *function, const char *expression);
}

void operator delete(void *memory);
void operator delete[](void *memory);
void *operator new[](size_t size);
void *operator new[](size_t size, int hint, int alignment, const char *file, int line);
void GlitchFree(void *memory);

namespace glitch {
class IReferenceCounted {
public:
    IReferenceCounted() : referenceCount(0) {}
    virtual ~IReferenceCounted() {}
    virtual void onDelete();
    void grab() const { __sync_add_and_fetch(&referenceCount, 1); }

private:
    mutable int referenceCount;
};

void intrusive_ptr_release(const IReferenceCounted *object);

inline void intrusive_ptr_add_ref(const IReferenceCounted *object)
{
    object->grab();
}
}

namespace boost {
template <class T> class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
    intrusive_ptr(T *pointer) : px(pointer)
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    intrusive_ptr(const intrusive_ptr &other) : px(other.px)
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    ~intrusive_ptr()
    {
        if (px)
            intrusive_ptr_release(px);
    }
    intrusive_ptr &operator=(const intrusive_ptr &other)
    {
        intrusive_ptr(other).swap(*this);
        return *this;
    }
    intrusive_ptr &operator=(T *pointer)
    {
        intrusive_ptr(pointer).swap(*this);
        return *this;
    }
    T *get() const { return px; }
    T *operator->() const
    {
        if (!(px != 0))
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__, "px != 0");
        return px;
    }
    void swap(intrusive_ptr &other)
    {
        T *pointer = px;
        px = other.px;
        other.px = pointer;
    }

private:
    T *px;
};
}

namespace glitch {
namespace io {
class IReadFile : public IReferenceCounted {
public:
    virtual int read(void *buffer, unsigned int size);
    virtual void unknownSlot10();
    virtual void unknownSlot14();
    virtual bool seek(long position, bool relative);
    virtual void unknownSlot1c();
    virtual long getSize() const;
};

typedef boost::intrusive_ptr<IReadFile> IReadFilePtr;

IReadFilePtr createReadFile(const char *name);
IReadFilePtr createLimitReadFile(const char *name, const IReadFilePtr &file, long size);
}

namespace core {
template <class T> void heapsort(T *array, int size);
}
}

struct SCustomPakFileEntry {
    enum { FLAG_EXTERNAL = 0x10000 }; // the entry holds the name of another file

    int offset;
    int size;
    const char *name;
    int flags;
};

// The parts of the entry container used here.
class SCustomPakFileList { // the name is inferred
public:
    SCustomPakFileList() : first(0), last(0), limit(0) {}
    ~SCustomPakFileList()
    {
        if (first)
            GlitchFree(first);
    }
    size_t size() const { return last - first; }
    SCustomPakFileEntry *begin() { return first; }
    SCustomPakFileEntry *end() { return last; }
    SCustomPakFileEntry &operator[](int index) { return first[index]; }
    const SCustomPakFileEntry &operator[](int index) const { return first[index]; }

private:
    SCustomPakFileEntry *first;
    SCustomPakFileEntry *last;
    SCustomPakFileEntry *limit;
};

// Reads the game's own archive format.
class CCustomPakReader : public glitch::IReferenceCounted {
public:
    CCustomPakReader(glitch::io::IReadFilePtr file, bool ignoreCase, bool ignorePaths);
    virtual ~CCustomPakReader();
    virtual glitch::io::IReadFilePtr openFile(const char *name);

    glitch::io::IReadFilePtr openFile(int index);
    int getFileCount();
    const SCustomPakFileEntry &getFileInfo(int index) const;
    int findFile(const char *name);

private:
    bool scanLocalHeader();

    glitch::io::IReadFilePtr file;
    int unknown_0c[4];
    char *names;
    SCustomPakFileList entries;
    bool ignoreCase;
    bool ignorePaths;
};

CCustomPakReader::CCustomPakReader(glitch::io::IReadFilePtr archive, bool ignoreCase, bool ignorePaths)
    : file(archive), names(0), ignoreCase(ignoreCase), ignorePaths(ignorePaths)
{
    if (file.get()) {
        scanLocalHeader();
        if (entries.size() > 1)
            glitch::core::heapsort(entries.begin(), entries.size());
    }
}

CCustomPakReader::~CCustomPakReader()
{
    delete[] names;
}

glitch::io::IReadFilePtr CCustomPakReader::openFile(const char *name)
{
    int index = findFile(name);
    if (index == -1)
        return 0;
    return openFile(index);
}

glitch::io::IReadFilePtr CCustomPakReader::openFile(int index)
{
    file->seek(entries[index].offset, false);
    if (entries[index].flags & SCustomPakFileEntry::FLAG_EXTERNAL) {
        short length;
        file->read(&length, sizeof(length));
        char *path = new char[length];
        file->read(path, length);
        glitch::io::IReadFilePtr external = glitch::io::createReadFile(path);
        glitch::io::IReadFilePtr result =
            glitch::io::createLimitReadFile(entries[index].name, external, external->getSize());
        delete[] path;
        return result;
    }
    return glitch::io::createLimitReadFile(entries[index].name, file, entries[index].size);
}

int CCustomPakReader::getFileCount()
{
    return entries.size();
}

const SCustomPakFileEntry &CCustomPakReader::getFileInfo(int index) const
{
    return entries[index];
}

// The lower bound search of the entry list.
static inline SCustomPakFileEntry *findLowerBound(SCustomPakFileEntry *first, SCustomPakFileEntry *last, const char *key)
{
    int count = last - first;
    while (count > 0) {
        int half = count >> 1;
        SCustomPakFileEntry *middle = first + half;
        if (strcmp(middle->name, key) < 0) {
            first = middle + 1;
            count = count - half - 1;
        } else {
            count = half;
        }
    }
    return first;
}

// Searches the sorted entries by name.
int CCustomPakReader::findFile(const char *name)
{
    if (!name)
        return -1;
    int length = strlen(name);
    const char *key = name;
    char *lowered = 0;
    if (ignoreCase) {
        lowered = new (0, 0,
                       "e:\\HRP\\GangstarRio\\project_vs2008/../sources_spec/Game/GLitchExtensions/CCustomPakReader.cpp",
                       205) char[length + 1];
        for (int i = 0; i <= length; ++i) {
            char letter = name[i];
            unsigned char value = letter;
            if (value >= 'A' && value <= 'Z')
                lowered[i] = value + 32;
            else
                lowered[i] = letter;
        }
        key = lowered;
    }
    if (ignorePaths) {
        const char *start = name;
        if (lowered)
            start = lowered;
        key = start + length;
        for (;; --key) {
            if (*key == '\\' || *key == '/') {
                if (start != key)
                    ++key;
                break;
            }
            if (start == key)
                break;
        }
    }
    int result = -1;
    if (entries.begin() != entries.end()) {
        SCustomPakFileEntry *position = findLowerBound(entries.begin(), entries.end(), key);
        if (position != entries.end() && strcmp(position->name, key) >= 0 && strcmp(key, position->name) >= 0)
            result = position - entries.begin();
    }
    if (lowered)
        delete[] lowered;
    return result;
}
