// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Drawing part of PostEffects. PostEffects.cpp holds the parameters; it needs only small parts of this layout.
// Partial layouts; members named unknown_ and most other member names are inferred.
#include <stddef.h>

void operator delete(void *memory) throw();
void *CustomAlloc(unsigned int size, const char *file, int line, int type);
inline void *operator new(size_t size, const char *file, int line, int type) { return CustomAlloc(size, file, line, type); }
extern "C" void __assert2(const char *file, int line, const char *function, const char *condition);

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
        intrusive_ptr copy(other);
        T *const previous = px;
        px = copy.px;
        copy.px = previous;
        return *this;
    }

    T *get() const { return px; }
    T *operator->() const
    {
        if (!px)
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__, "px != 0");
        return px;
    }

private:
    T *px;
};

}

namespace glitch {

class ReferenceCounter {
public:
    int references;
};

// Unnamed in retail: change a counter and return its new value.
int raiseReferences(const ReferenceCounter *counter, int amount);
int lowerReferences(const ReferenceCounter *counter, int amount);

template <typename T>
struct ISharedMemoryBlockHeader;

namespace core {
template <typename T>
class vector3d {
public:
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d &operator=(const vector3d &other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }

    T X;
    T Y;
    T Z;
};

template <typename T>
class dimension2d {
public:
    T Width, Height;
};

template <typename T>
class rect {
public:
    T left, top, right, bottom;
};

namespace detail {
template <typename T, typename Id, bool Flag, typename Properties, typename Traits>
class SIDedCollection {
public:
    Id getId(const char *name) const;
};
}
}

class IReferenceCounted {
public:
    virtual ~IReferenceCounted();

    ReferenceCounter counter;
};
void intrusive_ptr_release(const IReferenceCounted *object);

namespace video {
class IVideoDriver;
}

namespace scene {
class CSceneManager {
public:
    unsigned char unknown_00[16];
    video::IVideoDriver *driver;
};
}

namespace video {

enum E_TEXTURE_FILTER_TYPE { ETFT_NEAREST, ETFT_LINEAR };

class ITexture {
public:
    void setMinFilter(E_TEXTURE_FILTER_TYPE filter);
    void setMagFilter(E_TEXTURE_FILTER_TYPE filter);
    virtual ~ITexture();

    ReferenceCounter counter;
};

inline void intrusive_ptr_add_ref(const ITexture *texture) { raiseReferences(&texture->counter, 1); }

enum E_SHADER_PARAMETER_TYPE { ESPT_TEXTURE = 2 }; // Name of the value inferred.

class CMaterialRenderer : public ReferenceCounter {
public:
    ~CMaterialRenderer();
    unsigned short getParameterID(E_SHADER_PARAMETER_TYPE type, unsigned short start, bool global) const;
    unsigned char getTechniqueID(const char *name) const;
    unsigned short getParameterID(const char *name, unsigned short start) const;
};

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

class CMaterial : public ReferenceCounter,
                  public detail::IMaterialParameters<CMaterial, ISharedMemoryBlockHeader<CMaterial> > {
public:
    ~CMaterial();
    static boost::intrusive_ptr<CMaterial> allocate(const boost::intrusive_ptr<CMaterialRenderer> &renderer,
                                                    const char *name, unsigned char type);
    void removeFromRootSceneNode() const;
    unsigned char getTechnique() const;
    void setTechnique(unsigned char value) { technique = value; }
    const boost::intrusive_ptr<CMaterialRenderer> &getRenderer() const { return renderer; }

private:
    boost::intrusive_ptr<CMaterialRenderer> renderer;
    unsigned char technique;
};

inline void intrusive_ptr_release(const CMaterialRenderer *renderer)
{
    if (lowerReferences(renderer, 1) == 0) {
        renderer->~CMaterialRenderer();
        operator delete(const_cast<CMaterialRenderer *>(renderer));
    }
}

inline void intrusive_ptr_add_ref(const CMaterial *material) { raiseReferences(material, 1); }

inline void intrusive_ptr_release(const CMaterial *material)
{
    if (material->references == 2)
        material->removeFromRootSceneNode();
    if (lowerReferences(material, 1) == 0) {
        // Unlike a delete expression, this has no null test. The branch order in retail shows that.
        material->~CMaterial();
        operator delete(const_cast<CMaterial *>(material));
    }
}

class IRenderTarget : public IReferenceCounted {
public:
    virtual void unknown_08();
    virtual void setViewport(const core::rect<int> &area); // Name inferred.
    virtual void unknown_10();
    virtual void unknown_14();
    virtual void unknown_18();
    virtual void unknown_1c();
    virtual void unknown_20();
    virtual void setTexture(unsigned int index, const boost::intrusive_ptr<ITexture> &texture, int face, int level);
    const core::dimension2d<int> &getSize() const { return size; }

private:
    unsigned char members_08[4];
    core::dimension2d<int> size;
};

inline void intrusive_ptr_add_ref(const IRenderTarget *target) { raiseReferences(&target->counter, 1); }

struct STextureDesc {
    // Member names are inferred from the values.
    explicit STextureDesc(const core::dimension2d<int> &size)
        : type(1), format(10), unknown_08(0), unknown_0c(0), width(size.Width), height(size.Height), depth(1),
          unknown_1c(false), unknown_1d(true), unknown_1e(false)
    {
    }

    int type;
    int format;
    int unknown_08;
    int unknown_0c;
    int width;
    int height;
    int depth;
    bool unknown_1c;
    bool unknown_1d;
    bool unknown_1e;
};

class CTextureManager {
public:
    boost::intrusive_ptr<ITexture> addTexture(const char *name, const STextureDesc &description, bool replace);
};

class SColor {
public:
    unsigned int value;
};

class CVertexAttributeMap;
struct SShaderParameterDef;

namespace detail {
namespace globalmaterialparametermanager {
struct SPropeties;
struct SValueTraits;
struct SEmptyBase {};
}
}

class CGlobalMaterialParameterManager
    : public core::detail::SIDedCollection<SShaderParameterDef, unsigned short, false,
                                           detail::globalmaterialparametermanager::SPropeties,
                                           detail::globalmaterialparametermanager::SValueTraits>,
      public detail::IMaterialParameters<CGlobalMaterialParameterManager,
                                         detail::globalmaterialparametermanager::SEmptyBase> {
};

class IVideoDriver {
public:
    // Only the slots used here have their real signatures; their names are partly inferred.
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void unknown_10();
    virtual bool beginDraw();
    virtual bool endDraw();
    virtual void unknown_1c();
    virtual void unknown_20();
    virtual void unknown_24();
    virtual void unknown_28();
    virtual void unknown_2c();
    virtual void unknown_30();
    virtual void draw2DImage(const core::rect<int> &destination, const core::rect<int> &source, const SColor *colors, const core::rect<int> *clip);
    virtual void unknown_38();
    virtual void unknown_3c();
    virtual void unknown_40();
    virtual void unknown_44();
    virtual void unknown_48();
    virtual void unknown_4c();
    virtual void unknown_50();
    virtual void unknown_54();
    virtual void unknown_58();
    virtual void unknown_5c();
    virtual void unknown_60();
    virtual void unknown_64();
    virtual void unknown_68();
    virtual boost::intrusive_ptr<IRenderTarget> createRenderTarget(int flags);
    virtual void setRenderTarget(const boost::intrusive_ptr<IRenderTarget> &target);
    virtual boost::intrusive_ptr<IReferenceCounted> popRenderTarget();
    virtual void unknown_78();
    virtual void unknown_7c();
    virtual void unknown_80();
    virtual void setOption(int option, bool enabled);
    virtual void unknown_88();
    virtual void clear(int buffers);
    void setMaterial(const boost::intrusive_ptr<CMaterial> &material, unsigned char technique,
                     const boost::intrusive_ptr<CVertexAttributeMap> *attributes);

    void setMaterial(const boost::intrusive_ptr<CMaterial> &material)
    {
        setMaterial(material, material.get() ? material.get()->getTechnique() : 255, 0);
    }
    bool getOption(unsigned int mask) const { return (options & mask) != 0; }
    const boost::intrusive_ptr<IRenderTarget> &getRenderTarget() const { return renderTargetsEnd[-1]; }

    unsigned char members_04[116];
    unsigned int options;
    unsigned char members_7c[56];
    boost::intrusive_ptr<IRenderTarget> *renderTargetsEnd;
    unsigned char members_b8[16];
    CTextureManager *textureManager;
    unsigned char unknown_cc[4];
    CGlobalMaterialParameterManager *globalParameters;
};

}
}

namespace glitch {
namespace collada {
class CColladaFactory;

class CRootSceneNode : public virtual IReferenceCounted {
};

class CColladaDatabase {
public:
    CColladaDatabase(const char *path, CColladaFactory *factory);
    ~CColladaDatabase();
    boost::intrusive_ptr<video::CMaterialRenderer>
    constructEffect(video::IVideoDriver *driver, const char *name,
                    const boost::intrusive_ptr<CRootSceneNode> &root) const;

private:
    unsigned char unknown_00[20];
};
}
}

namespace boost {
template <>
intrusive_ptr<glitch::video::ITexture>::~intrusive_ptr();
}

// Other files instantiate these functions as well. The compiler has to know, because it expands functions with few
// callers before it orders the blocks.
extern template glitch::video::CMaterial *boost::intrusive_ptr<glitch::video::CMaterial>::operator->() const;
extern template glitch::video::CMaterialRenderer *boost::intrusive_ptr<glitch::video::CMaterialRenderer>::operator->() const;

using glitch::video::CMaterial;
using glitch::video::ITexture;

typedef glitch::core::vector3d<float> Vector3;

struct PhonePerf {
    unsigned char unknown_000[100];
    float frameBufferScale;
    unsigned char unknown_068[165];
    bool unknown_10d;
    bool unknown_10e;
};

extern PhonePerf *gPhonePerf;
extern unsigned char g_renderTargetId;
extern boost::intrusive_ptr<ITexture> g_colorTex[2];
extern boost::intrusive_ptr<glitch::video::IRenderTarget> g_target[2];
extern boost::intrusive_ptr<CMaterial> g_material[2];
extern glitch::core::rect<int> g_colorDestRect;
extern glitch::core::rect<int> g_sourceRect;

class IrrlichtDevice {
public:
    unsigned char unknown_00[8];
    glitch::video::IVideoDriver *driver;
};

IrrlichtDevice *GetDevice();
glitch::video::IVideoDriver *GetVideoDriver();

static glitch::video::SColor s_imageColors[4];

struct ZonePostEffectsParam {
    int unknown_00;
    Vector3 bloomThreshold;
    Vector3 bloomFactor;
    Vector3 sceneFactor;
};

#define POST_EFFECTS_FILE "e:\\HRP\\GangstarRio\\project_vs2008/../sources/Game/PostEffects/PostEffects.cpp"

class PostEffects {
public:
    class EffectParam {
    public:
        virtual void Init(boost::intrusive_ptr<CMaterial> value);
        virtual void Apply();

        boost::intrusive_ptr<CMaterial> material;
    };

    class EffectParamBloom : public EffectParam {
    public:
        virtual void Init(boost::intrusive_ptr<CMaterial> value);
        virtual void Apply();

        Vector3 bloomThreshold;
        Vector3 bloomFactor;
        Vector3 sceneFactor;

    private:
        boost::intrusive_ptr<ITexture> texture;
        unsigned short bloomThresholdId;
        unsigned short bloomFactorId;
        unsigned short sceneFactorId;
        unsigned short textureId;
    };

    class EffectParamBloomHD : public EffectParam {
    public:
        virtual void Init(boost::intrusive_ptr<CMaterial> value);
        virtual void Apply();

    private:
        int unknown_08;
        float textureSize; // Name inferred, like the names of the other members.
        Vector3 bloomThreshold;
        Vector3 bloomFactor;
        Vector3 sceneFactor;
        boost::intrusive_ptr<ITexture> colorTexture;
        boost::intrusive_ptr<ITexture> blurTexture;
        boost::intrusive_ptr<CMaterial> blurMaterial;
        int unknown_40;
        boost::intrusive_ptr<glitch::video::IRenderTarget> blurTarget;
        unsigned short blurFactorId;
        unsigned short bloomThresholdId;
        unsigned short bloomFactorId;
        unsigned short sceneFactorId;
        unsigned short textureId;
        unsigned short blurTextureId;
        unsigned short blurSourceId;
    };

    virtual ~PostEffects();
    void PreDraw();
    void PostDraw();
    void UpdateHDWaterFrameBuffer();
    PostEffects(glitch::scene::CSceneManager *manager, int height);
    EffectParam *GetActiveEffectParam();
    void setZoneSpecificValues(const ZonePostEffectsParam &values);

private:
    glitch::scene::CSceneManager *sceneManager;
    int height;
    int activeEffect;
    EffectParamBloom *effects[1]; // Real length unknown.
};

void PostEffects::PreDraw()
{
    if (!gPhonePerf || !gPhonePerf->unknown_10e)
        return;
    glitch::video::IVideoDriver *driver = sceneManager->driver;
    g_renderTargetId = !g_renderTargetId;
    driver->setRenderTarget(g_target[g_renderTargetId]);
    const unsigned short scaleId = GetVideoDriver()->globalParameters->getId("FrameBufferScale");
    if (scaleId != 0xffff)
        GetVideoDriver()->globalParameters->setParameter(scaleId, 0, gPhonePerf->frameBufferScale);
    g_sourceRect.bottom = static_cast<int>(height * gPhonePerf->frameBufferScale);
    driver->getRenderTarget()->setViewport(g_sourceRect);
    driver->clear(-1);
    const unsigned short textureId = driver->globalParameters->getId("FrameBuffer");
    if (textureId != 0xffff)
        GetVideoDriver()->globalParameters->setParameter(textureId, 0, g_colorTex[!g_renderTargetId]);
}

void PostEffects::PostDraw()
{
    glitch::video::IVideoDriver *driver = GetDevice()->driver;
    driver->popRenderTarget();
    if (!gPhonePerf->unknown_10d || activeEffect == -1) {
        driver->setMaterial(g_material[g_renderTargetId]);
    } else {
        EffectParam *effect = GetActiveEffectParam();
        effect->Apply();
        driver->setMaterial(effect->material);
    }
    g_colorTex[g_renderTargetId]->setMinFilter(glitch::video::ETFT_LINEAR);
    g_colorTex[g_renderTargetId]->setMagFilter(glitch::video::ETFT_LINEAR);
    driver->clear(-1);
    driver->beginDraw();
    const bool enabled = driver->getOption(2);
    driver->setOption(2, false);
    driver->draw2DImage(g_colorDestRect, g_sourceRect, s_imageColors, 0);
    driver->setOption(2, enabled);
    driver->endDraw();
    g_colorTex[g_renderTargetId]->setMinFilter(glitch::video::ETFT_NEAREST);
    g_colorTex[g_renderTargetId]->setMagFilter(glitch::video::ETFT_NEAREST);
}

void PostEffects::UpdateHDWaterFrameBuffer()
{
    glitch::video::IVideoDriver *driver = GetVideoDriver();
    driver->setRenderTarget(g_target[!g_renderTargetId]);
    driver->clear(-1);
    driver->getRenderTarget()->setViewport(g_sourceRect);
    driver->setMaterial(g_material[g_renderTargetId]);
    driver->beginDraw();
    const bool enabled = driver->getOption(2);
    driver->setOption(2, false);
    driver->draw2DImage(g_sourceRect, g_sourceRect, s_imageColors, 0);
    driver->setOption(2, enabled);
    driver->endDraw();
    driver->popRenderTarget();
}

PostEffects::PostEffects(glitch::scene::CSceneManager *manager, int height)
    : sceneManager(manager), height(height), activeEffect(0)
{
    // Only loads the file, so that it is in the cache later.
    glitch::collada::CColladaDatabase("./CarEffects.bdae", 0);
    glitch::collada::CColladaDatabase database("./PostEffects.bdae", 0);
    glitch::video::IVideoDriver *driver = sceneManager->driver;
    effects[0] = new (POST_EFFECTS_FILE, 229, 1) EffectParamBloom;
    effects[0]->Init(CMaterial::allocate(
        database.constructEffect(driver, "Bloom", boost::intrusive_ptr<glitch::collada::CRootSceneNode>()), 0, 0));
}

void PostEffects::EffectParamBloomHD::Apply()
{
    EffectParam::Apply();
    material->setParameter(bloomThresholdId, 0, bloomThreshold);
    material->setParameter(bloomFactorId, 0, bloomFactor);
    material->setParameter(sceneFactorId, 0, sceneFactor);
    material->setParameter(blurFactorId, 0, textureSize / 1024.0f);
    material->setParameter(textureId, 0, g_colorTex[g_renderTargetId]);
    material->setParameter(blurTextureId, 0, blurTexture);
    blurMaterial->setParameter(blurSourceId, 0, g_colorTex[g_renderTargetId]);
    blurMaterial->setParameter(blurMaterial->getRenderer()->getParameterID("blurFactor", 0), 0, textureSize / 1024.0f);

    glitch::video::IVideoDriver *driver = GetVideoDriver();
    driver->setRenderTarget(blurTarget);
    driver->clear(-1);
    driver->setMaterial(blurMaterial);
    driver->beginDraw();
    const bool enabled = driver->getOption(2);
    driver->setOption(2, false);
    driver->draw2DImage(g_sourceRect, g_sourceRect, s_imageColors, 0);
    driver->setOption(2, enabled);
    driver->endDraw();
    driver->popRenderTarget();
}
