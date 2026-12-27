// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Partial layouts; members named unknown_ and most other member names are inferred.
#include <stddef.h>

void operator delete(void *memory) throw();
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
}

namespace scene {
class CSceneManager;
}

namespace video {

class ITexture {
public:
    virtual ~ITexture();

    ReferenceCounter counter;
};

inline void intrusive_ptr_add_ref(const ITexture *texture) { raiseReferences(&texture->counter, 1); }

class CMaterialRenderer {
public:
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
    void removeFromRootSceneNode() const;
    const boost::intrusive_ptr<CMaterialRenderer> &getRenderer() const { return renderer; }

private:
    boost::intrusive_ptr<CMaterialRenderer> renderer;
};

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

}
}

namespace boost {
template <>
intrusive_ptr<glitch::video::ITexture>::~intrusive_ptr();
}

using glitch::video::CMaterial;
using glitch::video::ITexture;

typedef glitch::core::vector3d<float> Vector3;

struct PhonePerf {
    unsigned char unknown_000[269];
    bool unknown_10d;
};

extern PhonePerf *gPhonePerf;
extern unsigned char g_renderTargetId;
extern boost::intrusive_ptr<ITexture> g_colorTex[2];

struct ZonePostEffectsParam {
    int unknown_00;
    Vector3 bloomThreshold;
    Vector3 bloomFactor;
    Vector3 sceneFactor;
};

class PostEffects {
public:
    class EffectParam {
    public:
        virtual void Init(boost::intrusive_ptr<CMaterial> value);
        virtual void Apply();

    protected:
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

    virtual ~PostEffects();
    EffectParam *GetActiveEffectParam();
    void setZoneSpecificValues(const ZonePostEffectsParam &values);

private:
    glitch::scene::CSceneManager *sceneManager;
    int unknown_08;
    int activeEffect;
    EffectParamBloom *effects[1]; // Real length unknown.
};

void PostEffects::EffectParam::Init(boost::intrusive_ptr<CMaterial> value) { material = value; }

void PostEffects::EffectParam::Apply() {}

void PostEffects::EffectParamBloom::Init(boost::intrusive_ptr<CMaterial> value)
{
    EffectParam::Init(value);

    bloomThresholdId = material->getRenderer()->getParameterID("bloomThreshold", 0);
    bloomThreshold = Vector3(0.05f, 0.05f, 0.05f);
    bloomFactorId = material->getRenderer()->getParameterID("bloomFactor", 0);
    bloomFactor = Vector3(0.7f, 0.55f, 0.5f);
    sceneFactorId = material->getRenderer()->getParameterID("sceneFactor", 0);
    sceneFactor = Vector3(0.8f, 0.8f, 0.8f);
    textureId = material->getRenderer()->getParameterID("texture0", 0);
    texture = g_colorTex[0];
}

void PostEffects::EffectParamBloom::Apply()
{
    EffectParam::Apply();
    material->setParameter(bloomThresholdId, 0, bloomThreshold);
    material->setParameter(bloomFactorId, 0, bloomFactor);
    material->setParameter(sceneFactorId, 0, sceneFactor);
    material->setParameter(textureId, 0, g_colorTex[g_renderTargetId]);
}

PostEffects::~PostEffects() {}

PostEffects::EffectParam *PostEffects::GetActiveEffectParam()
{
    if (activeEffect == -1)
        return 0;
    return effects[activeEffect];
}

void PostEffects::setZoneSpecificValues(const ZonePostEffectsParam &values)
{
    if (gPhonePerf->unknown_10d && effects[0]) {
        EffectParamBloom *const bloom = effects[0];
        bloom->bloomThreshold = values.bloomThreshold;
        bloom->bloomFactor = values.bloomFactor;
        bloom->sceneFactor = values.sceneFactor;
    }
}
