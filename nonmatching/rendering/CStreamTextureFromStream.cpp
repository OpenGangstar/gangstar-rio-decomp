// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// NONMATCHING after six attempts: 1,340 bytes; retail has 1,344. All instructions agree except for two places:
// - inside reserve(), retail reuses the register of the loop start for the released memory and stores the three
//   pointers one by one; here a second register is used and two stores are combined;
// - retail puts the assertion of setData after the six other assertions, here it comes first.
// An inline helper around addTexture gives the retail stack slots of the string allocators.
// Tried later without gain: 60 forms of reserve(), its three stores, its loop and size(), and the conversion of the
// pointer to bool. Storing limit, last and first in this order gives 1,344 bytes, but not retail's registers.
// Round 11, one attempt: an explicit instance of operator->, which gives the same code. The cause of the first place: on
// the path without a destroy loop first and last are equal, and the second value range pass (vrp2) then replaces first
// by last as the released memory. Retail keeps first there.
// Round 14, five attempts, code unchanged. The original <vector> gives the same two places. A written constructor of
// GameAllocator, which the other functions of this class need, changes nothing as long as the vector does not construct
// an allocator; if it does, the block of reserve() loses its call prediction and moves (1,336 bytes). The assertion of
// setData stands in retail's place if it is written out in this function: its block then has a lower estimated frequency
// than the other six, which are expanded later. No natural form was found for that.
// Round 15, three attempts, code unchanged: 28 and 48 forms with setData() in a helper of its own (with constant flags,
// explicit instances and extern template) and 48 forms of the three stores, each with flags that switch off one pass.
// The helpers leave the assertion first. -fno-tree-vrp corrects the register of the released memory. With limit, last
// and first stored in this order the size is right, but then first is stored before the other two, and retail computes
// the new last in a register of its own.
// Round 21, six attempts (about 110 forms), 1,340 bytes. 1, 2: the released memory keeps its register when the destroy loop
// compares pointers of another type, because vrp2 then does not replace first by last. Adopted below; the type is fitted.
// 3, 6: as a diagnosis, a loop that GCC unrolls completely inside "while (size < 16)" (from two rounds on) lowers all estimates,
// and the new limit and last then get r1 and r2 as in retail, without the combined store. So retail's estimate of reserve() is
// lower than 182 of 10,000, against 204 here; 75 is low enough. Then only the three stores stand in another order (first
// before the sum for last) and the assertion of setData is still first. Not adopted, as no natural loop was found.
// 4: the length check of the library's reserve(), and reserve() expanded late: the assertion of setData moves from the first to the
// fourth place. 5: lock objects for the two mutexes: other rotations of the seven assertions, which all have the same estimate.
// A common factor on all frequencies does not change the order of the assertions in a replay of the heap.
// CStreamTexture::getTextureFromStream. Partial layouts; this file declares the forms of the pointers and
// strings that the function needs, so it does not use CStreamTexture.h. Members without a retail accessor have
// inferred names.
#include <stddef.h>

extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);
extern "C" void *memcpy(void *destination, const void *source, size_t size);

void *CustomAlloc(size_t size);
void *CustomAlloc(size_t size, const char *file, int line, int hint);
void CustomFree(void *memory, int unknown);
void atomicIncrement(volatile int *value, int amount);

#define SOURCE_FILE \
    "e:\\HRP\\GangstarRio\\project_vs2008/../sources_spec/Game/GLitchExtensions/CStreamTexture.cpp"

namespace glitch {
class IReferenceCountedBase {
public:
    mutable int volatile referenceCount;
};

class IReferenceCounted {
public:
    virtual ~IReferenceCounted();
};

inline void intrusive_ptr_add_ref(const IReferenceCountedBase *object)
{
    atomicIncrement(&object->referenceCount, 1);
}

namespace memory {
enum E_MEMORY_HINT { EMH_DEFAULT }; // the name of the enumerator is inferred
}
namespace core {
template <class T, memory::E_MEMORY_HINT Hint> class SAllocator {};
}
}

namespace boost {
template <class T> class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
    intrusive_ptr(T *object); // retail calls this function
    intrusive_ptr(const intrusive_ptr &other) : px(other.px)
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    ~intrusive_ptr();
    intrusive_ptr &operator=(const intrusive_ptr &other);
    intrusive_ptr &operator=(T *other);
    T *get() const { return px; }
    T *operator->() const
    {
        if (!(px != 0))
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__, "px != 0");
        return px;
    }

private:
    T *px;
};
}

template <class T> class GameAllocator {
public:
    T *allocate(size_t count) { return static_cast<T *>(CustomAlloc(count * sizeof(T))); }
    void deallocate(T *memory, size_t) { CustomFree(memory, 0); }
};

inline void *operator new(size_t, void *place) throw() { return place; }

namespace std {
template <class T> struct char_traits;

// The part of libstdc++'s shared string that this file uses. The functions without a body are the ones retail calls.
template <class T, class Traits, class Allocator> class basic_string {
    struct _Rep {
        T *_M_grab(const Allocator &first, const Allocator &second);
        void _M_dispose(const Allocator &allocator);

        size_t length;
        size_t capacity;
        int references;
    };

public:
    basic_string(const T *text, const Allocator &allocator = Allocator());
    basic_string(const basic_string &other) : data(other.rep()->_M_grab(Allocator(other.get_allocator()), other.get_allocator())) {}
    ~basic_string() { rep()->_M_dispose(this->get_allocator()); }
    Allocator get_allocator() const { return Allocator(); }
    const T *c_str() const { return data; }
    basic_string &append(const basic_string &other);

private:
    _Rep *rep() const { return reinterpret_cast<_Rep *>(data) - 1; }

    T *data;
};
}

namespace std {
template <class T, class Traits, class Allocator>
inline basic_string<T, Traits, Allocator> operator+(const basic_string<T, Traits, Allocator> &left,
                                                    const basic_string<T, Traits, Allocator> &right)
{
    basic_string<T, Traits, Allocator> result(left);
    result.append(right);
    return result;
}

// The part of libstdc++'s vector that this file uses.
template <class T, class Allocator> class vector {
public:
    // GCC made a copy of size() for the one vector of this file: it takes no argument.
    static size_t size() __attribute__((pure));
    size_t capacity() const { return size_t(limit - first); }
    void reserve(size_t count)
    {
        if (capacity() < count) {
            const size_t oldSize = size();
            T *const copy = allocateAndCopy(count, first, last);
            destroyAll(first, last);
            release(first, limit - first);
            first = copy;
            last = copy + oldSize;
            limit = first + count;
        }
    }

private:
    T *allocateAndCopy(size_t count, T *from, T *to)
    {
        T *const result = Allocator().allocate(count);
        T *current = result;
        for (; from != to; ++from, ++current)
            ::new (static_cast<void *>(current)) T(*from);
        return result;
    }
    static void destroyAll(T *from, T *to) { destroy(from, to); }
    void release(T *memory, size_t count)
    {
        if (memory)
            Allocator().deallocate(memory, count);
    }
    static void destroy(T *from, T *to)
    {
        // Fitted: see round 21 above.
        for (; reinterpret_cast<char *>(from) != reinterpret_cast<char *>(to); ++from)
            from->~T();
    }

    T *first;
    T *last;
    T *limit;
};
}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > String;
typedef std::basic_string<char, std::char_traits<char>, glitch::core::SAllocator<char, glitch::memory::EMH_DEFAULT> >
    GlitchString;

namespace glitch {
namespace video {
enum E_PIXEL_FORMAT { EPF_UNKNOWN = 49 }; // the name of the enumerator is inferred
enum E_TEXTURE_TYPE { ETT_2D = 1 };
enum E_TEXTURE_FILTER_TYPE { ETFT_LINEAR = 1, ETFT_LINEAR_MIPMAP_LINEAR = 5 };

namespace pixel_format {
unsigned int computeMipmapSizeInBytes(E_PIXEL_FORMAT format, unsigned int width, unsigned int height,
                                      unsigned char level, unsigned int unknown);
}

struct STextureDesc {
    STextureDesc()
        : type(ETT_2D), format(EPF_UNKNOWN), unknown_08(255), unknown_0c(0), width(0), height(0), depth(1),
          hasMipMaps(false), unknown_1d(false), unknown_1e(false)
    {
    }

    E_TEXTURE_TYPE type;
    E_PIXEL_FORMAT format;
    int unknown_08;
    int unknown_0c;
    int width;
    int height;
    int depth;
    bool hasMipMaps;
    bool unknown_1d;
    bool unknown_1e;
};

class ITexture : public IReferenceCounted, public IReferenceCountedBase {
public:
    virtual void setData(const void *data, bool takesOwnership, bool unknown); // inferred name
    void bind(unsigned int unit, unsigned int unknown);
    void setLODBias(float bias);
    void setMagFilter(E_TEXTURE_FILTER_TYPE filter);
    void setMinFilter(E_TEXTURE_FILTER_TYPE filter);
    void setAnisotropy(float anisotropy);
    unsigned short getId() const { return id; }

private:
    unsigned char unknown_08[44];
    unsigned short id;
};

class CTextureManager {
public:
    boost::intrusive_ptr<ITexture> addTexture(const char *name, const STextureDesc &description, bool unknown);
    void setTextureFileName(unsigned short id, const char *name);
};

class IVideoDriver {
public:
    unsigned char unknown_00[200];
    CTextureManager *textureManager;
};
}
}

typedef boost::intrusive_ptr<glitch::video::ITexture> TexturePointer;

glitch::video::IVideoDriver *GetVideoDriver();

namespace glf {
class Mutex {
public:
    Mutex();
    void Lock();
    void Unlock();

private:
    int unknown_00[12];
};
}

class MemoryMappedFileRead {
public:
    void close();
    const unsigned char *getData() const { return data; }
    unsigned int getSize() const { return size; }

private:
    const unsigned char *data;
    unsigned int size;
    int unknown_08;
};

// A texture whose data must stay in memory until it is bound; the name is inferred.
struct TextureToCheck {
    void *data;
    MemoryMappedFileRead *file;
    TexturePointer texture;
};

extern glf::Mutex gCreateImageMutex;
extern float g_texLODBias;
extern std::vector<TextureToCheck, GameAllocator<TextureToCheck> > gTexturesToCheckIfBinded;
extern glf::Mutex texturesToCheckMutex __attribute__((visibility("hidden"))); // not named in retail

static const int headerSizes[] = { 52, 52, 128, 128, 128 };

class CStreamTexture {
public:
    TexturePointer getTextureFromStream(MemoryMappedFileRead &file, const String &name, const String &suffix, int level,
                                        bool unknown);

private:
    unsigned char unknown_00[136];
    int mipMapCount;
    unsigned char unknown_08c[44];
    int format;
    int width;
    int height;
    glitch::video::E_PIXEL_FORMAT pixelFormat;
    int unknown_0c8;
    bool hasLowResTextures;
};

static inline TexturePointer addNamed(glitch::video::CTextureManager *manager, const String &name, const String &suffix,
                                      const glitch::video::STextureDesc &description)
{
    return manager->addTexture((name + suffix).c_str(), description, true);
}

TexturePointer CStreamTexture::getTextureFromStream(MemoryMappedFileRead &file, const String &name,
                                                    const String &suffix, int level, bool)
{
    gCreateImageMutex.Lock();
    // At least sixteen pixels remain.
    int levels = mipMapCount - level;
    int size = 1 << levels;
    while (size < 16) {
        --level;
        levels = mipMapCount - level;
        size = 1 << levels;
    }

    const unsigned char *const data = file.getData();
    int offset = headerSizes[format];
    for (int i = 0; i <= mipMapCount && i < level; ++i)
        offset += glitch::video::pixel_format::computeMipmapSizeInBytes(pixelFormat, width, height, i, 0);
    levels = mipMapCount - level;
    size = 1 << levels;

    glitch::video::STextureDesc description;
    description.height = size;
    description.width = size;
    description.format = pixelFormat;
    description.unknown_08 = unknown_0c8;
    description.hasMipMaps = levels > 0;

    glitch::video::CTextureManager *const manager = GetVideoDriver()->textureManager;
    TexturePointer texture = addNamed(manager, name, suffix, description);
    if (texture.get()) {
        const unsigned int length = file.getSize() - offset;
        void *const copy = CustomAlloc(length, SOURCE_FILE, 1289, 2);
        memcpy(copy, data + offset, length);
        file.close();
        texture->setData(copy, true, false);
        texture->bind(5, 0);
        manager->setTextureFileName(texture->getId(), suffix.c_str());
        texture->setLODBias(g_texLODBias);
        texture->setMagFilter(glitch::video::ETFT_LINEAR);
        texture->setMinFilter(description.hasMipMaps ? glitch::video::ETFT_LINEAR_MIPMAP_LINEAR
                                                     : glitch::video::ETFT_LINEAR);
        texture->setAnisotropy(4.0f);
        texturesToCheckMutex.Lock();
        gTexturesToCheckIfBinded.reserve(32);
        texturesToCheckMutex.Unlock();
    }
    gCreateImageMutex.Unlock();
    return texture;
}
