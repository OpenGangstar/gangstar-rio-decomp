// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-tree-vrp
// Without -fno-tree-vrp GCC exchanges two registers in createImage. The flag is a matching aid.
// Adapted from gangstar-mv-decomp src/game/rendering/CCustomIrrFactory.cpp and, for the texture filters, from
// CLightFactory.cpp.

extern "C" char *strstr(const char *text, const char *part);
extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);
void operator delete(void *memory);

namespace boost {

// The assignment and the destructor are separate functions in retail.
template <class T> class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
    ~intrusive_ptr();
    intrusive_ptr &operator=(const intrusive_ptr &other);
    T *operator->() const
    {
        if (!px)
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__, "px != 0");
        return px;
    }
    T *get() const { return px; }
    typedef T *intrusive_ptr::*unspecified_bool_type;
    operator unspecified_bool_type() const { return px == 0 ? 0 : &intrusive_ptr::px; }

private:
    T *px;
};

}

namespace glf {
class Mutex {
public:
    void Lock();
    void Unlock();
};
}

namespace glitch {

namespace memory {
enum E_MEMORY_HINT { EMH_DEFAULT = 0 };
}

namespace core {
template <class T, memory::E_MEMORY_HINT Hint = memory::EMH_DEFAULT> class SAllocator {
public:
    SAllocator() {}
};
}

}

namespace std {
template <class T> struct char_traits;

// The part of the reference counted string that a temporary needs.
template <class T, class Traits, class Allocator> class basic_string {
    struct _Rep {
        unsigned int length;
        unsigned int capacity;
        int references;
        void _M_dispose(const Allocator &allocator);
    };

public:
    basic_string(const T *text, const Allocator &allocator = Allocator());
    ~basic_string() { (reinterpret_cast<_Rep *>(data) - 1)->_M_dispose(Allocator()); }

private:
    T *data;
};
}

typedef std::basic_string<char, std::char_traits<char>, glitch::core::SAllocator<char> > GlitchString;

namespace glitch {
namespace video {

class IVideoDriver;

enum E_TEXTURE_COORD { ETC_U, ETC_V, ETC_W };
enum E_TEXTURE_CLAMP { ETC_CLAMP_TO_EDGE = 2 }; // Name inferred.
enum E_TEXTURE_FILTER_TYPE { ETFT_LINEAR = 1, ETFT_LINEAR_MIPMAP_LINEAR = 5 };

class ITexture {
public:
    void setWrap(E_TEXTURE_COORD coordinate, E_TEXTURE_CLAMP clamp);
    void setMagFilter(E_TEXTURE_FILTER_TYPE filter);
    void setMinFilter(E_TEXTURE_FILTER_TYPE filter);
    void setAnisotropy(float anisotropy);
    void setWrap(E_TEXTURE_CLAMP clamp)
    {
        setWrap(ETC_U, clamp);
        setWrap(ETC_V, clamp);
        setWrap(ETC_W, clamp);
    }
    unsigned int getType() const { return flags & 7; }
    unsigned int getMipmapCount() const { return mipmapCount; }

private:
    unsigned char unknown_00[48];
    unsigned int flags; // The low three bits seem to be the texture type.
    unsigned char unknown_34[7];
    unsigned char mipmapCount; // Name inferred from the filter choice.
};

}

namespace collada {

class CColladaDatabase;

struct SImage {
    int unknown_00;
    int unknown_04;
    const char *fileName; // Name inferred.
};

class CColladaFactory {
public:
    virtual ~CColladaFactory();
    virtual boost::intrusive_ptr<video::ITexture> createImage(const CColladaDatabase &database,
                                                              video::IVideoDriver *driver, SImage *image);
};

}
}

class CStreamTextureManager {
public:
    static CStreamTextureManager *Get();
    boost::intrusive_ptr<glitch::video::ITexture> AddStreamedTexture(const GlitchString &directory,
                                                                     glitch::collada::SImage *image,
                                                                     const char *name, bool unknown);
    bool isEnabled() const { return enabled; }

private:
    unsigned char unknown_00[8];
    bool enabled; // Name inferred.
};

extern glf::Mutex gCreateImageMutex;

class CCustomResFactory : public glitch::collada::CColladaFactory {
public:
    __attribute__((used)) virtual ~CCustomResFactory() {}
    virtual boost::intrusive_ptr<glitch::video::ITexture> createImage(const glitch::collada::CColladaDatabase &database,
                                                                      glitch::video::IVideoDriver *driver,
                                                                      glitch::collada::SImage *image);
};

boost::intrusive_ptr<glitch::video::ITexture> CCustomResFactory::createImage(
    const glitch::collada::CColladaDatabase &database, glitch::video::IVideoDriver *driver,
    glitch::collada::SImage *image)
{
    boost::intrusive_ptr<glitch::video::ITexture> texture;
    gCreateImageMutex.Lock();
    const char *const name = image->fileName;
    const bool isBitmap = strstr(name, "Bitmaptexture") != 0;
    const bool isLightmap = strstr(name, "copacabana_lightmap") != 0;
    if (CStreamTextureManager::Get()->isEnabled() && (!isBitmap & isLightmap))
        texture = CStreamTextureManager::Get()->AddStreamedTexture(".", image, name, true);
    else
        texture = CColladaFactory::createImage(database, driver, image);
    if (texture && texture->getType() == 3) {
        texture->setWrap(glitch::video::ETC_CLAMP_TO_EDGE);
    }
    // get() instead of the conversion to bool: the difference decides the order of the two assertion blocks.
    if (texture.get() && texture->getMipmapCount() > 1) {
        texture->setMagFilter(glitch::video::ETFT_LINEAR);
        texture->setMinFilter(glitch::video::ETFT_LINEAR_MIPMAP_LINEAR);
        texture->setAnisotropy(4.0f);
    }
    gCreateImageMutex.Unlock();
    return texture;
}
