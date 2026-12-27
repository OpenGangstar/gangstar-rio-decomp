// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// GS3DStuff::generateSpecLUT. The declarations are partial views of the classes
// it uses. It is in its own file because it needs the inline reference counting
// of CImage.
extern "C" {
float powf(float base, float exponent);
float sqrtf(float value);
void __assert2(const char *file, int line, const char *function, const char *expression);
}

void *operator new(unsigned int size, int hint, int unknown, const char *file, int line);

namespace boost {
template <class T> class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
    intrusive_ptr(T *pointer) : px(pointer)
    {
        if (px != 0)
            intrusive_ptr_add_ref(px);
    }
    intrusive_ptr(const intrusive_ptr &other) : px(other.px)
    {
        if (px != 0)
            intrusive_ptr_add_ref(px);
    }
    ~intrusive_ptr()
    {
        if (px != 0)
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
    void swap(intrusive_ptr &other)
    {
        T *const old = px;
        px = other.px;
        other.px = old;
    }
    T *operator->() const
    {
        if (!(px != 0))
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__, "px != 0");
        return px;
    }
    T *get() const { return px; }

private:
    T *px;
};
}

namespace glitch {
// One name of the shared function at 0x386c40; which name was used here is uncertain.
int atomicAdd(volatile int *value, int amount);

class IReferenceCounted {
public:
    virtual ~IReferenceCounted();
    void grab() const { atomicAdd(&references, 1); }

private:
    mutable volatile int references;
};

inline void intrusive_ptr_add_ref(const IReferenceCounted *object) { object->grab(); }
void intrusive_ptr_release(const IReferenceCounted *object);

namespace core {
template <class T> class dimension2d {
public:
    dimension2d(const T &width, const T &height) : Width(width), Height(height) {}

    T Width;
    T Height;
};

inline int min_(int a, int b) { return b < a ? b : a; }
template <class T> inline T max_(const T &a, const T &b) { return a > b ? a : b; }
}

namespace video {
enum E_PIXEL_FORMAT { EPF_2 = 2 };
enum E_TEXTURE_LAYOUT { ETL_0 = 0 };
enum E_TEXTURE_COORD { ETC_0 = 0, ETC_1 = 1, ETC_2 = 2 };
enum E_TEXTURE_CLAMP { ETCL_2 = 2 };
enum E_TEXTURE_FILTER_TYPE { ETFT_1 = 1 };
enum E_TEXTURE_CREATION_FLAG { ETCF_1 = 1 };

class SColor {
public:
    SColor(int red, int green, int blue, int alpha) : R(red), G(green), B(blue), A(alpha) {}

private:
    unsigned char R;
    unsigned char G;
    unsigned char B;
    unsigned char A;
};

class CImage : public IReferenceCounted {
public:
    CImage(E_PIXEL_FORMAT format, const core::dimension2d<int> &size);
    void setPixel(unsigned int x, unsigned int y, const SColor &color);

private:
    unsigned char unknown_08[36];
};

class ITexture : public IReferenceCounted {
public:
    void setWrap(E_TEXTURE_COORD coordinate, E_TEXTURE_CLAMP clamp);
    void setMagFilter(E_TEXTURE_FILTER_TYPE filter);
    void setMinFilter(E_TEXTURE_FILTER_TYPE filter);
};

class CTextureManager {
public:
    void removeTexture(ITexture *texture);
    boost::intrusive_ptr<ITexture> addTexture(const char *name, const boost::intrusive_ptr<CImage> &image,
                                              bool unknown, E_TEXTURE_LAYOUT layout);
};

class IVideoDriver {
public:
    virtual void slot00();
    virtual void slot04();
    virtual void slot08();
    virtual void slot0c();
    virtual void slot10();
    virtual void slot14();
    virtual void slot18();
    virtual void slot1c();
    virtual void slot20();
    virtual void slot24();
    virtual void slot28();
    virtual void slot2c();
    virtual void slot30();
    virtual void slot34();
    virtual void slot38();
    virtual void slot3c();
    virtual void slot40();
    virtual void slot44();
    virtual void slot48();
    virtual void slot4c();
    virtual void slot50();
    virtual void slot54();
    virtual void slot58();
    virtual void slot5c();
    virtual void slot60();
    virtual void slot64();
    virtual void slot68();
    virtual void slot6c();
    virtual void slot70();
    virtual void slot74();
    virtual void slot78();
    virtual void slot7c();
    virtual void slot80();
    // Name and arguments follow the Irrlicht function of the same purpose.
    virtual void setTextureCreationFlag(E_TEXTURE_CREATION_FLAG flag, bool enabled);

    CTextureManager *getTextureManager() { return textures; }

private:
    unsigned char unknown_04[196];
    CTextureManager *textures;
};
}
}

namespace boost {
// Retail calls this destructor out of line.
template <> intrusive_ptr<glitch::video::ITexture>::~intrusive_ptr();
}

// Other functions of the retail unit have this copy too. With it GCC repeats the calls after the assertions as retail does.
template glitch::video::ITexture *boost::intrusive_ptr<glitch::video::ITexture>::operator->() const;

glitch::video::IVideoDriver *GetVideoDriver();

class GS3DStuff {
public:
    static void generateSpecLUT(boost::intrusive_ptr<glitch::video::ITexture> &texture, int size, float power,
                         const char *name, bool isRadial);
};

// Builds the lookup texture of a specular highlight: a row of powers, or a
// square with the power of the distance from its centre.
void GS3DStuff::generateSpecLUT(boost::intrusive_ptr<glitch::video::ITexture> &texture, int size, float power,
                                const char *name, bool isRadial)
{
    using namespace glitch;

    video::ITexture *const previous = texture.get();
    if (previous) {
        GetVideoDriver()->getTextureManager()->removeTexture(previous);
        texture = 0;
    }

    boost::intrusive_ptr<video::CImage> image(
        new (0, 0, "e:\\HRP\\GangstarRio\\project_vs2008/../sources_spec/Game/States/GS3DStuff.cpp", 5804)
            video::CImage(video::EPF_2, core::dimension2d<int>(size, isRadial ? size : 1)));

    const float step = 1.0f / size;
    const float center = size / 2;
    if (isRadial) {
        for (int y = 0; y < size; ++y) {
            for (int x = 0; x < size; ++x) {
                const float dx = x - center;
                const float dy = y - center;
                const float value = core::max_(1.0f - sqrtf(dx * dx + dy * dy) / center, 0.0f);
                const int alpha = powf(value, power) * 255.0f;
                image->setPixel(x, y, video::SColor(0, 0, 0, core::min_(alpha, 255)));
            }
        }
    } else {
        float value = 0.0f;
        for (int x = 0; x < size; ++x) {
            const int alpha = powf(value, power) * 255.0f;
            image->setPixel(x, 0, video::SColor(0, 0, 0, core::min_(alpha, 255)));
            value += step;
        }
    }

    GetVideoDriver()->setTextureCreationFlag(video::ETCF_1, false);
    texture = GetVideoDriver()->getTextureManager()->addTexture(name, image, true, video::ETL_0);
    GetVideoDriver()->setTextureCreationFlag(video::ETCF_1, true);

    video::ITexture *const wrapped = texture.operator->();
    wrapped->setWrap(video::ETC_0, video::ETCL_2);
    wrapped->setWrap(video::ETC_1, video::ETCL_2);
    wrapped->setWrap(video::ETC_2, video::ETCL_2);
    texture->setMagFilter(video::ETFT_1);
    texture->setMinFilter(video::ETFT_1);
}
