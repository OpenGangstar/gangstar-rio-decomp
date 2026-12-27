// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// NONMATCHING: 0x477c78, 1,252 bytes like retail. Every block agrees except for the order of the argument moves at 0x238
// (retail loads r2, r1, r0), and three of the eight cold blocks at the end stand in another order: the first assertion,
// the reload after the assertion at 0x450 and the call of GetAdditionalMipMapSkip().
// The tests of the pointers through their conversion to bool gave the order of the other cold blocks, and the separate
// copy of the string's copy constructor (used) gave the stack slots of its allocators.
// Tried: 30 forms of the choice of the mipmap level, of the name and of operator->, -fno-early-inlining and the limits of
// the inliner. A second name for operator-> at the assertion inside the alpha texture block moves the first assertion to
// its place, so retail's predictions for that assertion differ from the ones here; no natural form was found.
// CStreamTexture::loadHighResTextureFromStream. Partial layouts; this file declares the forms of the pointers and
// strings that the function needs, so it does not use CStreamTexture.h. Members without a retail accessor have
// inferred names.
#include <stddef.h>

extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);
extern "C" char *strstr(const char *text, const char *part);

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
    typedef T *intrusive_ptr::*unspecified_bool_type;
    operator unspecified_bool_type() const { return px == 0 ? 0 : &intrusive_ptr::px; }
    bool operator!() const { return px == 0; }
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
    };

public:
    basic_string(const T *text, const Allocator &allocator = Allocator());
    // "used" keeps a separate copy, as retail has one; without it the allocators take other stack slots.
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

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > String;
typedef std::basic_string<char, std::char_traits<char>, glitch::core::SAllocator<char, glitch::memory::EMH_DEFAULT> >
    GlitchString;

namespace glitch {
namespace video {
class ITexture : public IReferenceCounted, public IReferenceCountedBase {
public:
    void setAlphaTexture(const boost::intrusive_ptr<ITexture> &texture, int unknown);

    GlitchString name;
};

class CTextureManager {
public:
    boost::intrusive_ptr<ITexture> getTexture(const char *name, const char *alias);
};

class IVideoDriver {
public:
    unsigned char unknown_00[200];
    CTextureManager *textureManager;
};
}
}

typedef boost::intrusive_ptr<glitch::video::ITexture> TexturePointer;

// The part of libstdc++'s vector that this file uses.
class TextureVector {
public:
    TexturePointer &operator[](size_t index) { return *(first + index); }

private:
    TexturePointer *first;
    TexturePointer *last;
    TexturePointer *limit;
};

glitch::video::IVideoDriver *GetVideoDriver();
int CheckTexVram(glitch::video::ITexture *texture);

struct PhonePerf {
    unsigned char unknown_00[104];
    int alphaMipMapSkip;
    int mipMapSkip;
};

extern PhonePerf *gPhonePerf;
extern int s_useTexFormat;

class MemoryMappedFileRead {
public:
    bool openAndMap(const char *path);

private:
    int unknown_00[3];
};

class CStreamTextureManager {
public:
    static CStreamTextureManager *Get();
    int GetAdditionalMipMapSkip();

    bool unknown_000;
    unsigned char currentIndex;
    float unknown_004;
    unsigned char unknown_008[208];
    unsigned long long memoryUsage;
};

class CStreamTexture {
public:
    void updateMaterials(TexturePointer &texture);
    void loadHighResTextureFromStream();
    TexturePointer getTextureFromStream(MemoryMappedFileRead &file, const String &name, const String &suffix, int level,
                                        bool unknown);

private:
    // The low resolution texture before the one at the index; there are four.
    static int previous(int index) { return index == 0 ? 3 : index - 1; }

    MemoryMappedFileRead files[6];
    int mutex[12];
    String texturePath;
    String unknown_07c;
    unsigned short unknown_080;
    int state;
    int unknown_088;
    unsigned char additionalMipMapSkip;
    unsigned int memorySize;
    unsigned char currentIndex;
    bool unknown_095;
    TexturePointer lowResTexture;
    TexturePointer highResTexture;
    TexturePointer alphaTexture;
    TextureVector lowResTextures;
    int unknown_0b0[7];
    bool hasLowResTextures;
};

void CStreamTexture::loadHighResTextureFromStream()
{
    String &name = texturePath;
    if (hasLowResTextures) {
        currentIndex = CStreamTextureManager::Get()->currentIndex;
        name = String(lowResTextures[currentIndex]->name.c_str());
        name.erase(0, 10);
        if (highResTexture && highResTexture.get()->name.find(name.c_str()) != size_t(-1)) {
            alphaTexture = highResTexture.get();
            state = 1;
            unknown_095 = false;
            updateMaterials(highResTexture);
            return;
        }
    }

    if (files[0].openAndMap(name.c_str())) {
        int mipMapSkip = 0;
        const char *const path = name.c_str();
        if (!strstr(path, "interior") && !strstr(path, "safehouse")) {
            const PhonePerf &perf = *gPhonePerf;
            const bool isAlpha = strstr(path, "alpha");
            mipMapSkip = perf.mipMapSkip;
            if (isAlpha) {
                mipMapSkip = perf.alphaMipMapSkip;
                additionalMipMapSkip = 0;
            } else {
                additionalMipMapSkip = CStreamTextureManager::Get()->GetAdditionalMipMapSkip();
                mipMapSkip += additionalMipMapSkip;
            }
        }
        TexturePointer texture = getTextureFromStream(files[0], "( highRes )", name, mipMapSkip, false);
        if (highResTexture.get()) {
            CStreamTextureManager::Get()->memoryUsage -= memorySize;
            glitch::video::ITexture *const previousTexture = highResTexture.get();
            if (hasLowResTextures && CStreamTextureManager::Get()->unknown_004 > 0.0f) {
                alphaTexture = previousTexture;
                previousTexture->setAlphaTexture(TexturePointer(0), 0);
            }
            highResTexture = static_cast<glitch::video::ITexture *>(0);
        }
        highResTexture = texture;
        if (highResTexture && s_useTexFormat == 3 && strstr(name.c_str(), "_atlas_alpha_")) {
            const size_t extension = name.rfind(".tga");
            String alphaPath(name);
            alphaPath.replace(extension, 4, "_alpha.tga");
            TexturePointer alpha = GetVideoDriver()->textureManager->getTexture(alphaPath.c_str(), 0);
            if (alpha)
                highResTexture->setAlphaTexture(TexturePointer(alpha.get()), 0);
        }
        memorySize = CheckTexVram(texture.get());
        CStreamTextureManager::Get()->memoryUsage += memorySize;
    }

    if (hasLowResTextures) {
        if (!alphaTexture)
            alphaTexture = lowResTextures[previous(currentIndex)].get();
        highResTexture->setAlphaTexture(TexturePointer(alphaTexture), 0);
        unknown_095 = false;
        updateMaterials(highResTexture);
    }
    state = 1;
}
