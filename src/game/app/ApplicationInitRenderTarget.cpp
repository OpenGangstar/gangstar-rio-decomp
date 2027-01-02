// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Application::InitRenderTarget. Member names are inferred from use; unknown_ members and virtual
// functions are named after their offset.
#include <stddef.h>

extern "C" void __assert2(const char *file, int line, const char *function, const char *condition);

void *CustomAlloc(size_t size, const char *file, int line, int kind);
void CustomFree(void *memory);

inline void *operator new(size_t size, const char *file, int line)
{
    return CustomAlloc(size, file, line, 1);
}

namespace boost {

template <bool Condition, typename T = void>
struct enable_if_c {
    typedef T type;
};
template <typename T>
struct enable_if_c<false, T> {
};
template <typename Condition, typename T = void>
struct enable_if : enable_if_c<Condition::value, T> {
};

template <typename T>
class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
    intrusive_ptr(T *object) : px(object)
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
    intrusive_ptr &operator=(T *object)
    {
        intrusive_ptr(object).swap(*this);
        return *this;
    }
    void swap(intrusive_ptr &other)
    {
        T *object = px;
        px = other.px;
        other.px = object;
    }
    T *get() const { return px; }
    T *operator->() const
    {
        if (!px)
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__,
                      "px != 0");
        return px;
    }

private:
    T *px;
};

}

namespace glitch {

int atomicAdd(int *value, int amount);

class IReferenceCounted {
public:
    virtual ~IReferenceCounted();

    void grab() const { atomicAdd(&m_references, 1); }

private:
    mutable int m_references;
};

void intrusive_ptr_release(const IReferenceCounted *object);
inline void intrusive_ptr_add_ref(const IReferenceCounted *object) { object->grab(); }

template <typename T>
struct ISharedMemoryBlockHeader;

namespace core {

template <typename T>
struct dimension2d {
    dimension2d(T width, T height) : Width(width), Height(height) {}

    T Width;
    T Height;
};

template <typename T>
struct position2d {
    position2d(T x, T y) : X(x), Y(y) {}

    T X;
    T Y;
};

template <typename T>
struct rect {
    rect(T left, T top, T right, T bottom) : UpperLeftCorner(left, top), LowerRightCorner(right, bottom) {}

    position2d<T> UpperLeftCorner;
    position2d<T> LowerRightCorner;
};

}

namespace collada {
class CColladaFactory;
}

namespace scene {
class CSceneManager;
}

namespace video {

enum E_TEXTURE_TYPE { ETT_1 = 1 };
enum E_PIXEL_FORMAT { EPF_12 = 12, EPF_43 = 43 };
enum E_TEXTURE_FILTER_TYPE { ETFT_NEAREST };
enum E_TEXTURE_COORD { ETC_U, ETC_V, ETC_W };
enum E_TEXTURE_CLAMP { ETC_2 = 2 };
enum E_MATERIAL_TYPE { EMT_6 = 6 };
enum E_SHADER_PARAMETER_TYPE { ESPT_TEXTURE = 2 };

struct STextureDesc {
    STextureDesc(E_TEXTURE_TYPE type_, E_PIXEL_FORMAT format_, const core::dimension2d<unsigned int> &size_)
        : type(type_), format(format_), unknown_08(0), unknown_0c(0), size(size_), depth(1), unknown_1c(false),
          unknown_1d(true), unknown_1e(false)
    {
    }

    E_TEXTURE_TYPE type;
    E_PIXEL_FORMAT format;
    int unknown_08;
    int unknown_0c;
    core::dimension2d<unsigned int> size;
    unsigned int depth;
    bool unknown_1c;
    bool unknown_1d;
    bool unknown_1e;
};

class ITexture : public IReferenceCounted {
public:
    void setMinFilter(E_TEXTURE_FILTER_TYPE filter);
    void setMagFilter(E_TEXTURE_FILTER_TYPE filter);
    void setWrap(E_TEXTURE_COORD coordinate, E_TEXTURE_CLAMP clamp);
    void setWrap(E_TEXTURE_CLAMP clamp)
    {
        setWrap(ETC_U, clamp);
        setWrap(ETC_V, clamp);
        setWrap(ETC_W, clamp);
    }
};

class IRenderBuffer : public IReferenceCounted {
};

class IRenderTarget : public IReferenceCounted {
public:
    const core::dimension2d<unsigned int> &getSize() const { return m_size; }

private:
    int unknown_08;
    core::dimension2d<unsigned int> m_size;
};

class IMultipleRenderTarget : public IRenderTarget {
public:
    virtual void unknown_v008(); virtual void unknown_v00c(); virtual void unknown_v010();
    virtual void unknown_v014(); virtual void unknown_v018(); virtual void unknown_v01c();
    virtual bool setTarget(int attachment, const boost::intrusive_ptr<IRenderBuffer> &buffer);
    virtual bool setTarget(int attachment, const boost::intrusive_ptr<ITexture> &texture, int face, int level);
};

class CTextureManager {
public:
    boost::intrusive_ptr<ITexture> addTexture(const char *name, const STextureDesc &description, bool unknown);
};

class CMaterialRenderer {
public:
    unsigned short getParameterID(E_SHADER_PARAMETER_TYPE type, unsigned short start, bool unknown) const;

private:
    unsigned char unknown_00[4];
};

void intrusive_ptr_release(const CMaterialRenderer *renderer);

namespace detail {

template <typename T>
struct SIsValidSetMaterialParamaterOverload {
    enum { value = 1 };
};

template <typename Owner, typename Header>
class IMaterialParameters {
public:
    template <typename T>
    typename boost::enable_if<SIsValidSetMaterialParamaterOverload<T>, bool>::type
    setParameter(unsigned short id, unsigned int index, const T &value);
};

}

class ReferenceCounter {
public:
    void grab() const { atomicAdd(&m_references, 1); }

private:
    mutable int m_references;
};

class CMaterial : public ReferenceCounter,
                  public detail::IMaterialParameters<CMaterial, ISharedMemoryBlockHeader<CMaterial> > {
public:
    const boost::intrusive_ptr<CMaterialRenderer> &getRenderer() const { return m_renderer; }

private:
    boost::intrusive_ptr<CMaterialRenderer> m_renderer;
};

inline void intrusive_ptr_add_ref(const CMaterial *material) { material->grab(); }
void intrusive_ptr_release(const CMaterial *material);

class CMaterialRendererManager {
public:
    boost::intrusive_ptr<CMaterial> createMaterialInstance(E_MATERIAL_TYPE type, collada::CColladaFactory *factory);
};

class IVideoDriver : public IReferenceCounted {
public:
    virtual void unknown_v008(); virtual void unknown_v00c(); virtual void unknown_v010();
    virtual void unknown_v014(); virtual void unknown_v018(); virtual void unknown_v01c();
    virtual void unknown_v020(); virtual void unknown_v024(); virtual void unknown_v028();
    virtual void unknown_v02c(); virtual void unknown_v030(); virtual void unknown_v034();
    virtual void unknown_v038();
    virtual unsigned int getDriverType() const;
    virtual void unknown_v040();
    virtual void unknown_v044(); virtual void unknown_v048(); virtual void unknown_v04c();
    virtual void unknown_v050(); virtual void unknown_v054(); virtual void unknown_v058();
    virtual void unknown_v05c(); virtual void unknown_v060();
    virtual boost::intrusive_ptr<IRenderBuffer> createRenderBuffer(const core::dimension2d<unsigned int> &size,
                                                                 E_PIXEL_FORMAT format);
    virtual void unknown_v068();
    virtual boost::intrusive_ptr<IMultipleRenderTarget> createMultipleRenderTarget(int unknown);
    virtual void unknown_v070();
    virtual void unknown_v074(); virtual void unknown_v078(); virtual void unknown_v07c();
    virtual void unknown_v080();
    virtual void setOption(int option, bool enabled);

    bool getOption(unsigned int option) const { return (m_options & option) != 0; }
    const boost::intrusive_ptr<IRenderTarget> &getCurrentRenderTarget() const { return m_renderTargetsEnd[-1]; }
    CMaterialRendererManager *getMaterialRendererManager() const { return m_materialRendererManager; }
    CTextureManager *getTextureManager() const { return m_textureManager; }

private:
    unsigned char unknown_008[112];
    unsigned int m_options;
    unsigned char unknown_07c[56];
    boost::intrusive_ptr<IRenderTarget> *m_renderTargetsEnd;
    unsigned char unknown_0b8[12];
    CMaterialRendererManager *m_materialRendererManager;
    CTextureManager *m_textureManager;
};

}

class IDevice {
public:
    scene::CSceneManager *getSceneManager() const { return m_sceneManager; }

private:
    unsigned char unknown_00[24];
    scene::CSceneManager *m_sceneManager;
};

}

namespace boost {
template <>
intrusive_ptr<glitch::video::ITexture>::~intrusive_ptr();
template <>
intrusive_ptr<glitch::video::CMaterial>::~intrusive_ptr();
}

namespace glf {

class App {
public:
    virtual ~App();

private:
    unsigned char unknown_00004[96916];
};

class Console {
public:
    static void Println(const char *format, ...);
};

}

class PostEffects {
public:
    PostEffects(glitch::scene::CSceneManager *sceneManager, int height);
    virtual ~PostEffects();

private:
    unsigned char unknown_04[20];
};

extern unsigned char g_renderTargetId;
extern boost::intrusive_ptr<glitch::video::ITexture> g_colorTex[2];
extern boost::intrusive_ptr<glitch::video::IRenderBuffer> g_depthBuffer[2];
extern boost::intrusive_ptr<glitch::video::IMultipleRenderTarget> g_target[2];
extern boost::intrusive_ptr<glitch::video::CMaterial> g_material[2];
extern glitch::core::rect<int> g_colorDestRect;
extern glitch::core::rect<int> g_sourceRect;

template boost::intrusive_ptr<glitch::video::ITexture> &boost::intrusive_ptr<glitch::video::ITexture>::operator=(glitch::video::ITexture *);
template boost::intrusive_ptr<glitch::video::ITexture> &boost::intrusive_ptr<glitch::video::ITexture>::operator=(const boost::intrusive_ptr<glitch::video::ITexture> &);
template boost::intrusive_ptr<glitch::video::CMaterial> &boost::intrusive_ptr<glitch::video::CMaterial>::operator=(const boost::intrusive_ptr<glitch::video::CMaterial> &);
// Stand-in for uses elsewhere in the retail file: without it Application::InitRenderTarget does not match.
template glitch::video::CMaterialRenderer *boost::intrusive_ptr<glitch::video::CMaterialRenderer>::operator->() const;
// Retail keeps most of these out of line, which delays their expansion in InitRenderTarget.
template glitch::video::IRenderTarget *boost::intrusive_ptr<glitch::video::IRenderTarget>::operator->() const;
glitch::video::IVideoDriver *GetVideoDriver();
glitch::IDevice *GetDevice();

class Application : public glf::App {
public:
    void InitRenderTarget();

private:
    unsigned char unknown_17a98[128];
    PostEffects *m_postEffects;
};

#define APPLICATION_SOURCE "e:\\HRP\\GangstarRio\\project_vs2008/../sources_spec/Core/Application.cpp"

void Application::InitRenderTarget()
{
    glitch::video::IVideoDriver *driver = GetVideoDriver();
    const glitch::core::dimension2d<unsigned int> screen = driver->getCurrentRenderTarget()->getSize();
    const glitch::core::dimension2d<unsigned int> size(screen.Width, screen.Height);
    const bool option = driver->getOption(1);
    driver->setOption(1, false);

    g_renderTargetId = 0;
    const glitch::video::STextureDesc description(glitch::video::ETT_1, glitch::video::EPF_12, size);
    g_colorTex[0] = 0;
    g_colorTex[0] = driver->getTextureManager()->addTexture("MRTColorTarget0", description, true);
    g_colorTex[0]->setMinFilter(glitch::video::ETFT_NEAREST);
    g_colorTex[0]->setMagFilter(glitch::video::ETFT_NEAREST);
    g_colorTex[0]->setWrap(glitch::video::ETC_2);
    g_colorTex[1] = 0;
    g_colorTex[1] = driver->getTextureManager()->addTexture("MRTColorTarget1", description, true);
    g_colorTex[1]->setMinFilter(glitch::video::ETFT_NEAREST);
    g_colorTex[1]->setMagFilter(glitch::video::ETFT_NEAREST);
    g_colorTex[1]->setWrap(glitch::video::ETC_2);

    g_depthBuffer[0] = 0;
    g_depthBuffer[0] = driver->createRenderBuffer(size, glitch::video::EPF_43);
    g_depthBuffer[1] = 0;
    g_depthBuffer[1] = driver->createRenderBuffer(size, glitch::video::EPF_43);
    driver->setOption(1, option);

    for (int i = 0; i < 2; ++i) {
        g_target[i] = 0;
        g_target[i] = driver->createMultipleRenderTarget(-1);
        glitch::video::IMultipleRenderTarget *target = g_target[i].get();
        target->setTarget(0, g_colorTex[i], 0, 0);
        target->setTarget(1, g_depthBuffer[i]);
    }

    g_colorDestRect.UpperLeftCorner.X = 0;
    g_colorDestRect.UpperLeftCorner.Y = 0;
    g_colorDestRect.LowerRightCorner.X = screen.Width;
    g_colorDestRect.LowerRightCorner.Y = screen.Height;
    g_sourceRect.UpperLeftCorner.X = 0;
    g_sourceRect.UpperLeftCorner.Y = 0;
    g_sourceRect.LowerRightCorner.X = size.Width;
    g_sourceRect.LowerRightCorner.Y = size.Height;

    g_material[0] = 0;
    g_material[0] = driver->getMaterialRendererManager()->createMaterialInstance(glitch::video::EMT_6, 0);
    g_material[0]->setParameter(
        g_material[0]->getRenderer()->getParameterID(glitch::video::ESPT_TEXTURE, 0, false), 0, g_colorTex[0]);
    g_material[1] = 0;
    g_material[1] = driver->getMaterialRendererManager()->createMaterialInstance(glitch::video::EMT_6, 0);
    g_material[1]->setParameter(
        g_material[1]->getRenderer()->getParameterID(glitch::video::ESPT_TEXTURE, 0, false), 0, g_colorTex[1]);
    glf::Console::Println("RT created");

    if (driver->getDriverType() & 0xf8) {
        if (m_postEffects)
            delete m_postEffects;
        m_postEffects = 0;
        glitch::scene::CSceneManager *sceneManager = GetDevice()->getSceneManager();
        m_postEffects = new (APPLICATION_SOURCE, 2058) PostEffects(sceneManager, size.Height);
    }
}
