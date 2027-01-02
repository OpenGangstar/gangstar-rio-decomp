// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
// NONMATCHING: CStreamTexture::CStreamTexture, 0x475e8c and 0x476610, retail 1,924 bytes; 1,916 bytes here, the same
// difference in both. Registers, block order, calls and stack slots agree. One place is open, in the branch without low
// resolution textures: retail computes &lowResTexture before the call of getTextureFromStream() and keeps it in r8 (one
// move more), and that extra instruction keeps the two stores of the last arguments apart (here one stmib). GCC forwards
// an address into its only use in the same block, so retail uses it twice or in another block; no such form was found.
// equals() is a branch hint, the only one: retail treats the branch with low resolution textures as unlikely, and neither
// form of the plain if does. A switch on the flag in either order gives 1,920 and 1,932 bytes with other registers.
// Tried: getters for the skip value and for the texture, a named string, a named texture, references to the member in
// both branches or before the condition, and helpers for the assignment, for either branch and for loading a texture.
// Round 11, two attempts. An early return at the end of the branch with low resolution textures: 1,940 bytes and other
// registers. Two tests, if (flag) and then if (!flag): 1,916 bytes, and the first branch is unlikely without the hint,
// because GCC's call heuristic looks only at the first block of each arm and the other arm then begins without a call.
// But the address is still forwarded, and the code of previous() differs.
// Compared with a scratch copy against the original libstdc++ 4.4.3 headers: with the string constructor called, as in
// retail, the address is forwarded there too. With that constructor expanded, its blocks separate the address from its
// use and the address stays in a register over the call. So retail has a block boundary at this place, of unknown origin.
// The constructor of CStreamTexture. Partial layouts; this file declares the forms of the pointers and
// strings that the constructor needs, so it does not use CStreamTexture.h. Members without a retail accessor have
// inferred names.
#include <stddef.h>

extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);
extern "C" size_t strlen(const char *text);
extern "C" int sprintf(char *buffer, const char *format, ...);
extern "C" void *memcpy(void *destination, const void *source, size_t size);

namespace glitch {
class IReferenceCountedBase {
public:
    mutable int volatile referenceCount;
};

class IReferenceCounted {
public:
    virtual ~IReferenceCounted();
};

void intrusive_ptr_add_ref(const IReferenceCountedBase *object);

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

template <class T> class GameAllocator {};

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
        static size_t _S_empty_rep_storage[];
    };

public:
    basic_string() : data(reinterpret_cast<T *>(reinterpret_cast<_Rep *>(&_Rep::_S_empty_rep_storage) + 1)) {}
    basic_string(const T *text, const Allocator &allocator = Allocator());
    // The same constructor, where retail inlined it; the second parameter is inferred.
    basic_string(const T *text, bool, const Allocator &allocator = Allocator())
        : data(_S_construct(text, text ? text + strlen(text) : text + size_t(-1), allocator))
    {
    }
    // Retail has a separate copy of this constructor. "used" keeps one, which decides the stack slots of the allocators.
    __attribute__((used)) basic_string(const basic_string &other) : data(other.copy(Allocator())) {}
    T *copy(const Allocator &first) const { return rep()->_M_grab(Allocator(), first); }
    ~basic_string() { rep()->_M_dispose(Allocator()); }
    basic_string &operator=(const basic_string &other);
    const T *c_str() const { return data; }
    size_t size() const { return rep()->length; }
    size_t find(const T *text) const;
    size_t rfind(const T *text) const;
    basic_string &replace(size_t position, size_t count, const T *text);
    basic_string &erase(size_t position, size_t count)
    {
        _M_mutate(position, limit(position, count), 0);
        return *this;
    }

private:
    template <class Iterator> static T *_S_construct(Iterator first, Iterator last, const Allocator &allocator);
    size_t limit(size_t position, size_t count) const
    {
        const bool isWithin = count < size() - position;
        return isWithin ? count : size() - position;
    }
    void _M_mutate(size_t position, size_t oldCount, size_t newCount);
    _Rep *rep() const { return reinterpret_cast<_Rep *>(data) - 1; }

    T *data;
};
}

namespace std {
template <class T> class allocator {};

// The part of libstdc++'s vector that this file uses.
template <class T, class Allocator = allocator<T> > class vector {
public:
    vector() : first(0), last(0), limit(0) {}
    T &operator[](size_t index) { return *(first + index); }
    void push_back(const T &value);

private:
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
class ITexture : public IReferenceCounted, public IReferenceCountedBase {
public:
    int setAlphaTexture(const boost::intrusive_ptr<ITexture> &texture, int unknown);

    GlitchString name;
};

class CTextureManager;
}

namespace io {
class IReadFile;
}

namespace collada {
class CResFile;

struct SImage {
    unsigned char unknown_00[8];
    GlitchString path;
};
}
}

typedef boost::intrusive_ptr<glitch::video::ITexture> TexturePointer;

struct PhonePerf {
    unsigned char unknown_00[116];
    int lowResMipMapSkip;
};

extern PhonePerf *gPhonePerf;

namespace glf {
enum MutexType { MUTEX_DEFAULT }; // the name of the enumerator is inferred

class Mutex {
public:
    Mutex(MutexType type);

private:
    int unknown_00[12];
};

class Thread {
public:
    static bool sIsMain();
};
}

enum CompressedTextureFormat { FORMAT_PVR_0, FORMAT_PVR_1, FORMAT_DDS_2, FORMAT_DDS_3, FORMAT_DDS_4 };

struct PvrHeader {
    unsigned int size;
    unsigned int height;
    unsigned int width;
    unsigned int mipMapCount;
    unsigned int flags; // 512: the file contains mipmaps
    unsigned int unknown_14[8];
};

struct DdsPixelFormat {
    unsigned int size;
    unsigned int flags;
    unsigned int code;
    unsigned int unknown_0c[5];
};

struct DdsHeader {
    unsigned int magic;
    unsigned int size;
    unsigned int flags;
    unsigned int height;
    unsigned int width;
    unsigned int unknown_14[14];
    DdsPixelFormat pixelFormat;
    unsigned int unknown_6c[5];
};

// Not named in retail.
int getPvrPixelFormat(unsigned int flags);
int getDdsPixelFormat(const DdsPixelFormat &format);

static const int headerSizes[] = { 52, 52, 128, 128, 128 };

template <class T> inline bool equals(const T &left, const T &right) { return left == right; }

class MemoryMappedFileRead {
public:
    MemoryMappedFileRead();
    bool openAndMap(const char *path);
    const void *getData() const { return data; }

private:
    const void *data;
    int unknown_04[2];
};

class CStreamTextureManager {
public:
    static CStreamTextureManager *Get();

    bool unknown_000;
    unsigned char currentIndex;
};

struct ListNode {
    ListNode() : next(this), previous(this) {}

    ListNode *next;
    ListNode *previous;
};

class CStreamTexture {
public:
    CStreamTexture(const boost::intrusive_ptr<glitch::collada::CResFile> *file, const GlitchString &name,
                   const boost::intrusive_ptr<glitch::io::IReadFile> *stream, CompressedTextureFormat format,
                   glitch::video::CTextureManager *manager, glitch::collada::SImage *image, const char *directory,
                   bool hasLowResTextures);
    void findTexturePath(const String &directory, const GlitchString &name);
    TexturePointer getTextureFromStream(MemoryMappedFileRead &file, const String &name, const String &suffix, int level,
                                        bool unknown);

private:
    // The low resolution texture before the one at the index; there are four.
    static int previous(int index) { return index == 0 ? 3 : index - 1; }

    MemoryMappedFileRead files[6];
    glf::Mutex mutex;
    String texturePath;
    String imagePath;
    unsigned short unknown_080;
    int state;
    int mipMapCount;
    unsigned char additionalMipMapSkip;
    unsigned int memorySize;
    unsigned char currentIndex;
    bool unknown_095;
    TexturePointer lowResTexture;
    TexturePointer highResTexture;
    TexturePointer alphaTexture;
    std::vector<TexturePointer> lowResTextures;
    ListNode materials;
    CompressedTextureFormat format;
    int width;
    int height;
    int pixelFormat;
    int unknown_0c8;
    bool hasLowResTextures;
};

CStreamTexture::CStreamTexture(const boost::intrusive_ptr<glitch::collada::CResFile> *, const GlitchString &name,
                               const boost::intrusive_ptr<glitch::io::IReadFile> *, CompressedTextureFormat format,
                               glitch::video::CTextureManager *, glitch::collada::SImage *image, const char *directory,
                               bool hasLowResTextures)
    : mutex(glf::MUTEX_DEFAULT), imagePath(image->path.c_str(), true), unknown_080(0), state(-1), mipMapCount(0),
      memorySize(0), format(format), width(0), height(0), pixelFormat(49), unknown_0c8(255),
      hasLowResTextures(hasLowResTextures)
{
    findTexturePath(String(directory, true), name);
    files[0].openAndMap(texturePath.c_str());
    switch (this->format) {
    case FORMAT_PVR_0:
    case FORMAT_PVR_1: {
        PvrHeader header;
        memcpy(&header, files[0].getData(), headerSizes[this->format]);
        width = header.width;
        height = header.height;
        const unsigned int flags = header.flags;
        pixelFormat = getPvrPixelFormat(flags);
        unknown_0c8 = flags & 512 ? 3 : 0;
        break;
    }
    case FORMAT_DDS_2:
    case FORMAT_DDS_3:
    case FORMAT_DDS_4: {
        DdsHeader header;
        memcpy(&header, files[0].getData(), headerSizes[this->format]);
        width = header.width;
        height = header.height;
        pixelFormat = getDdsPixelFormat(header.pixelFormat);
        unknown_0c8 = 0;
        break;
    }
    }

    mipMapCount = 0;
    int size = width;
    while (size >>= 1)
        ++mipMapCount;

    if (equals(hasLowResTextures, true)) {
        currentIndex = CStreamTextureManager::Get()->currentIndex;
        unknown_095 = false;
        TexturePointer texture = getTextureFromStream(files[0], "( lowRes )", texturePath,
                                                      gPhonePerf->lowResMipMapSkip, glf::Thread::sIsMain());
        lowResTextures.push_back(texture);
        const size_t position = texturePath.rfind("lightmap");
        for (int i = 1; i < 4; ++i) {
            char part[12];
            sprintf(part, "%s%2.2d", "lightmap", i);
            String path(texturePath);
            path.replace(position, 10, part);
            if (files[i].openAndMap(path.c_str())) {
                TexturePointer other =
                    getTextureFromStream(files[i], "( lowRes )", path, gPhonePerf->lowResMipMapSkip, true);
                lowResTextures.push_back(other);
            } else {
                lowResTextures.push_back(texture);
            }
        }
        lowResTexture = lowResTextures[currentIndex];
        lowResTexture->setAlphaTexture(TexturePointer(lowResTextures[previous(currentIndex)].get()), 0);
    } else {
        lowResTexture = getTextureFromStream(files[0], "( lowRes )", texturePath, gPhonePerf->lowResMipMapSkip, true);
    }
}
