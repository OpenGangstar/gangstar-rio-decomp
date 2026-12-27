// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param hot-bb-frequency-fraction=500
// CCustomPakReader::scanLocalHeader, apart from CCustomPakReader.cpp because it needs a whole vector type.
// 1256 bytes at 0x468af0, as retail; 14 words differ, the first at +0x338, all of them registers in the first loop that
// copies the entries to the new storage (retail keeps the old start in r8, here it is in lr).
// The parameter is a last resort: without it GCC computes the byte size of the new storage before the test for an empty
// allocation (1260 bytes). Retail computes it only when it allocates, because the path that clamps the length counts as
// cold there. Here that path has an estimated frequency of 18 of 10000 and the growth itself 35; without the parameter
// GCC takes a block for cold below 10, so retail had the first below 10 and the second not.
// Tried without a better result: other forms of allocate, insertGrown, _M_check_len and findFileName, a flat _M_insert_aux, the
// vector of src/game/core/LibraryContainers.h, explicit instances of each helper, -O2, and
// comparisons through references for the length, the allocation and the free place.
// Also 16 forms of the copy loop, of the position and of the fields of the entry, all with the same 14 words, and
// 26 forms of findFileName without the parameter. A loop condition of "no separator && name != path" with a second test of the
// separator after the loop gives 1256 bytes without it, but another loop and still the early byte size.
typedef __SIZE_TYPE__ size_t;

extern "C" {
size_t strlen(const char *text);
void *memmove(void *destination, const void *source, size_t size);
void __assert2(const char *file, int line, const char *function, const char *expression);
}

void operator delete(void *memory);
void *operator new[](size_t size);
void *operator new[](size_t size, int hint, int alignment, const char *file, int line);
inline void *operator new(size_t, void *place) throw() { return place; }

namespace glitch {
namespace memory {
enum E_MEMORY_HINT { EMH_DEFAULT = 0 }; // the enumerator name is inferred
}
}

void *GlitchAlloc(size_t size, glitch::memory::E_MEMORY_HINT hint);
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
}

namespace core {
template <class T, memory::E_MEMORY_HINT Hint> class SAllocator {
public:
    T *allocate(size_t count) { return static_cast<T *>(GlitchAlloc(count * sizeof(T), Hint)); }
    void deallocate(T *memory, size_t) { GlitchFree(memory); }
};
}
}

namespace std {
void throwLengthError(const char *message) __attribute__((noreturn)); // unnamed in retail

template<class T> class Iterator {
public:
    explicit Iterator(T *const &current) : current(current) {}
    T *const &base() const { return current; }
    T &operator*() const { return *current; }
    Iterator &operator++()
    {
        ++current;
        return *this;
    }
    bool operator!=(const Iterator &other) const { return current != other.current; }

private:
    T *current;
};

template <class T>
inline int operator-(const Iterator<T> &left, const Iterator<T> &right) { return left.base() - right.base(); }

inline const unsigned int &maximum(const unsigned int &a, const unsigned int &b) { return a < b ? b : a; }

template <class T, class Alloc>
struct _Vector_base {
    struct _Vector_impl : public Alloc {
        _Vector_impl() : start(0), finish(0), endOfStorage(0) {}
        void deallocate(T *memory, size_t) { Alloc::deallocate(memory, 0); }
        void destroy(T *place) { place->~T(); }

        T *start;
        T *finish;
        T *endOfStorage;
    } impl;

    ~_Vector_base() { release(impl.start, impl.endOfStorage - impl.start); }
    void release(T *memory, size_t count)
    {
        if (memory)
            impl.deallocate(memory, count);
    }
    void destroy(T *first, T *last)
    {
        for (; first != last; ++first)
            impl.destroy(&*first);
    }
    static void construct(T *place, const T &value) { new (static_cast<void *>(place)) T(value); }
    static T *copy(T *first, T *last, T *result)
    {
        for (; first != last; ++first, ++result)
            construct(result, *first);
        return result;
    }
    T *allocate(size_t count)
    {
        return count != 0 ? impl.allocate(count) : 0;
    }
    // The end of _M_insert_aux: moves the elements to new storage.
    void insertGrown(T *const &position, const T &value, size_t length, size_t before)
    {
        T *newStart = allocate(length);
        construct(newStart + before, value);
        T *newFinish = copy(impl.start, position, newStart);
        ++newFinish;
        newFinish = copy(position, impl.finish, newFinish);
        destroy(impl.start, impl.finish);
        release(impl.start, impl.endOfStorage - impl.start);
        impl.start = newStart;
        impl.finish = newFinish;
        impl.endOfStorage = newStart + length;
    }
};

template <class T, class Allocator>
class vector : protected _Vector_base<T, Allocator> {
    typedef _Vector_base<T, Allocator> Base;
    using Base::destroy;
    using Base::impl;

public:
    vector() {}
    ~vector() { destroy(impl.start, impl.finish); }
    size_t size() const;
    void clear() { impl.finish = impl.start; }
    Iterator<T> begin() { return Iterator<T>(impl.start); }
    Iterator<T> end() { return Iterator<T>(impl.finish); }
    void push_back(const T &value)
    {
        if (impl.finish != impl.endOfStorage) {
            this->construct(impl.finish, value);
            ++impl.finish;
        } else {
            _M_insert_aux(Iterator<T>(impl.finish), value);
        }
    }

private:
    unsigned int max_size() const { return size_t(-1) / sizeof(T); }
    unsigned int _M_check_len(unsigned int count, const char *message) const
    {
        if (max_size() - size() < count)
            throwLengthError(message);
        const unsigned int length = size() + maximum(size(), count);
        return length < size() || length > max_size() ? max_size() : length;
    }
    void _M_insert_aux(Iterator<T> position, const T &value)
    {
        if (impl.finish != impl.endOfStorage) {
            this->construct(impl.finish, *(impl.finish - 1));
            ++impl.finish;
            const T copied = value;
            memmove(position.base() + 1, position.base(), (impl.finish - 2 - position.base()) * sizeof(T));
            *position = copied;
            return;
        }
        const unsigned int length = _M_check_len(1, "vector::_M_insert_aux");
        const unsigned int before = position - Iterator<T>(impl.start);
        this->insertGrown(position.base(), value, length, before);
    }
};

}

class CByteStream {
public:
    CByteStream(const void *data, unsigned int size, bool ownsData);
    ~CByteStream();
    int ReadInt();

private:
    unsigned char unknown_00[56];
};

struct SCustomPakFileEntry {
    int offset;
    int size;
    const char *name;
    int flags;
};

typedef std::vector<SCustomPakFileEntry,
                    glitch::core::SAllocator<SCustomPakFileEntry, glitch::memory::EMH_DEFAULT> > SCustomPakFileList;

// Reads the game's own archive format. The names of the members of the header are inferred.
class CCustomPakReader : public glitch::IReferenceCounted {
private:
    bool scanLocalHeader();

    glitch::io::IReadFilePtr file;
    int unknown_0c;
    int entriesEnd;
    int namesStart;
    int entryCount;
    char *names;
    SCustomPakFileList entries;
    bool ignoreCase;
    bool ignorePaths;
};

// Finds the part of a path after the last separator.
static inline const char *findFileName(const char *path)
{
    const size_t length = strlen(path);
    const char *name = path + length;
    if (length) {
        for (;; --name) {
            if (*name == '/' || *name == '\\') {
                ++name;
                break;
            }
            if (name == path)
                break;
        }
    }
    return name;
}

// Reads the list of the entries and the names of the files.
bool CCustomPakReader::scanLocalHeader()
{
    const int headerSize = 4 * sizeof(int);
    char *const header = new char[headerSize];
    file->read(header, headerSize);
    CByteStream headerStream(header, headerSize, true);
    unknown_0c = headerStream.ReadInt();
    entriesEnd = headerStream.ReadInt();
    namesStart = headerStream.ReadInt();
    entryCount = headerStream.ReadInt();
    if (entryCount <= 0)
        return false;

    const int listSize = entryCount * sizeof(SCustomPakFileEntry);
    char *const list = new char[listSize];
    file->read(list, listSize);
    CByteStream listStream(list, listSize, true);
    const int namesSize = entriesEnd - namesStart;
    if (namesSize > 0) {
        names = new (0, 0,
                     "e:\\HRP\\GangstarRio\\project_vs2008/../sources_spec/Game/GLitchExtensions/CCustomPakReader.cpp",
                     76) char[namesSize];
        file->read(names, namesSize);
    }
    for (int i = 0; i < entryCount; ++i) {
        SCustomPakFileEntry entry;
        entry.offset = listStream.ReadInt();
        entry.size = listStream.ReadInt();
        const int nameOffset = listStream.ReadInt();
        entry.flags = listStream.ReadInt();
        entry.name = names + nameOffset;
        if (ignorePaths)
            entry.name = findFileName(entry.name);
        entries.push_back(entry);
    }
    if (ignoreCase) {
        for (int i = 0; i < namesSize; ++i) {
            if (names[i] >= 'A' && names[i] <= 'Z')
                names[i] += 'a' - 'A';
        }
    }
    return true;
}
