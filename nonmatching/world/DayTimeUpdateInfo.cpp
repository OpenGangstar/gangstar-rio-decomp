// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "../../src/game/core/LibraryContainers.h"

extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);
extern "C" float sqrtf(float value);
extern "C" double acos(double value);

void *GlitchAlloc(size_t size, int hint);
void GlitchFree(void *memory);

namespace glf {

class SpinLock {
public:
    void Lock();
    void Unlock();
};

}

namespace glitch {

class ReferenceCounter {
public:
    void grab() const { __sync_add_and_fetch(&references, 1); }

protected:
    mutable int references;
};

class IReferenceCounted : public ReferenceCounter {
public:
    virtual ~IReferenceCounted();
    virtual void onDelete();

    void drop() const
    {
        if (__sync_sub_and_fetch(&references, 1) == 0) {
            const_cast<IReferenceCounted *>(this)->onDelete();
            delete this;
        }
    }
};

inline void intrusive_ptr_add_ref(const ReferenceCounter *object) { object->grab(); }
inline void intrusive_ptr_release(const IReferenceCounted *object) { object->drop(); }

template <class T>
struct ISharedMemoryBlockHeader {
};

namespace memory {

enum E_MEMORY_HINT { EMH_DEFAULT };

// Free matrices, linked through their first word.
extern void *Matrix4Pool;

}

namespace core {

extern glf::SpinLock Matrix4PoolLock;

template <class T, memory::E_MEMORY_HINT Hint>
class SAllocator {
public:
    size_t max_size() const { return size_t(-1) / sizeof(T); }
    T *allocate(size_t count) { return static_cast<T *>(GlitchAlloc(count * sizeof(T), Hint)); }
    void deallocate(T *memory, size_t) { GlitchFree(memory); }
    void construct(T *place, const T &value) { ::new (place) T(value); }
    void destroy(T *object) { object->~T(); }
};

template <class T>
class vector2d {
public:
    vector2d(T x, T y) : X(x), Y(y) {}
    vector2d(const vector2d &other) : X(other.X), Y(other.Y) {}

    T X;
    T Y;
};

template <class T>
class vector3d {
public:
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d &other) : X(other.X), Y(other.Y), Z(other.Z) {}

    vector3d &operator=(const vector3d &other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }
    vector3d operator-(const vector3d &other) const { return vector3d(X - other.X, Y - other.Y, Z - other.Z); }
    vector3d operator*(const T factor) const { return vector3d(X * factor, Y * factor, Z * factor); }
    vector3d &operator*=(const T factor)
    {
        X *= factor;
        Y *= factor;
        Z *= factor;
        return *this;
    }
    T dotProduct(const vector3d &other) const { return X * other.X + Y * other.Y + Z * other.Z; }
    T getLengthSQ() const { return X * X + Y * Y + Z * Z; }
    vector3d &normalize();
    // The same for the calls that retail inlined.
    vector3d &inlineNormalize()
    {
        const T length = getLengthSQ();
        if (length != 0)
            return *this *= T(1) / sqrtf(length);
        return *this;
    }
    void copyTo(T *values) const
    {
        values[0] = X;
        values[1] = Y;
        values[2] = Z;
    }

    T X;
    T Y;
    T Z;
};

template <class T>
class vector4d {
public:
    vector4d() : X(0), Y(0), Z(0), W(0) {}
    vector4d(T x, T y, T z, T w) : X(x), Y(y), Z(z), W(w) {}
    vector4d &operator=(const vector4d &other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        W = other.W;
        return *this;
    }

    T X;
    T Y;
    T Z;
    T W;
};

template <class T>
class CMatrix4 {
public:
    CMatrix4() : definitelyIdentityMatrix(false) { makeIdentity(); }
    CMatrix4(const CMatrix4 &other) : definitelyIdentityMatrix(false) { *this = other; }
    CMatrix4 &operator=(const CMatrix4 &other)
    {
        __builtin_memcpy(this, &other, 65); // The 16 elements and the flag.
        return *this;
    }

    CMatrix4 &makeIdentity();
    T *pointer()
    {
        definitelyIdentityMatrix = false;
        return M;
    }

private:
    T M[16];
    bool definitelyIdentityMatrix;
};

inline float clamp(float value, float low, float high)
{
    if (value > high)
        return high;
    if (value < low)
        return low;
    return value;
}

template <class T>
inline T min_(T a, T b)
{
    return a < b ? a : b;
}

namespace detail {

template <class T, class Id, bool Flag, class Properties, class Traits>
class SIDedCollection {
public:
    Id getId(const char *name) const;
};

}

}

}

namespace boost {

template <class T>
class intrusive_ptr {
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
    T *operator->() const
    {
        if (!(px != 0))
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__, "px != 0");
        return px;
    }
    T *get() const { return px; }
    typedef T *intrusive_ptr::*unspecified_bool_type;
    operator unspecified_bool_type() const { return px == 0 ? 0 : &intrusive_ptr::px; }
    void swap(intrusive_ptr &other)
    {
        T *previous = px;
        px = other.px;
        other.px = previous;
    }

private:
    T *px;
};

template <bool Condition, class T>
struct enable_if_c {
    typedef T type;
};

template <class T>
struct enable_if_c<false, T> {
};

template <class Condition, class T>
struct enable_if : enable_if_c<Condition::value, T> {
};

}

namespace glitch {
namespace video {

class SColorf;
class IVideoDriver;
struct SShaderParameterDef;

class SColor {
public:
    SColor() {}
    SColor(unsigned int alpha, unsigned int red, unsigned int green, unsigned int blue)
    {
        r = red;
        g = green;
        b = blue;
        a = alpha;
    }
    unsigned int getAlpha() const { return a; }
    unsigned int getRed() const { return r; }
    unsigned int getGreen() const { return g; }
    unsigned int getBlue() const { return b; }
    SColor operator*(float factor) const
    {
        return SColor(core::min_((unsigned int)(factor * getAlpha()), 255u), core::min_((unsigned int)(factor * getRed()), 255u),
                      core::min_((unsigned int)(factor * getGreen()), 255u), core::min_((unsigned int)(factor * getBlue()), 255u));
    }

    union {
        struct {
            unsigned char r, g, b, a;
        };
        unsigned int value;
    };
};

class SColorf {
public:
    SColorf() : r(0.0f), g(0.0f), b(0.0f), a(1.0f) {}
    SColorf(float red, float green, float blue, float alpha) : r(red), g(green), b(blue), a(alpha) {}
    SColorf(SColor color)
    {
        const float scale = 1.0f / 255.0f;
        r = color.r * scale;
        g = color.g * scale;
        b = color.b * scale;
        a = color.a * scale;
    }
    SColor toSColor() const
    {
return SColor((unsigned char)(unsigned int)(a * 255.0f), (unsigned char)(unsigned int)(r * 255.0f), (unsigned char)(unsigned int)(g * 255.0f), (unsigned char)(unsigned int)(b * 255.0f));
    }

    float r;
    float g;
    float b;
    float a;
};

namespace detail {

template <class T>
struct SIsValidSetMaterialParamaterOverload {
    static const bool value = true;
};

namespace globalmaterialparametermanager {

struct SPropeties;
struct SValueTraits;
class SEmptyBase {
};

}

template <class Material, class Header>
class IMaterialParameters {
public:
    template <class T>
    typename boost::enable_if<SIsValidSetMaterialParamaterOverload<T>, bool>::type
    setParameter(unsigned short id, unsigned int index, const T &value);
    template <class T>
    typename boost::enable_if<SIsValidSetMaterialParamaterOverload<T>, bool>::type
    setParameterCvt(unsigned short id, unsigned int index, const T &value);
};

}

class CGlobalMaterialParameterManager
    : public core::detail::SIDedCollection<SShaderParameterDef, unsigned short, false,
                                           detail::globalmaterialparametermanager::SPropeties,
                                           detail::globalmaterialparametermanager::SValueTraits>,
      public detail::IMaterialParameters<CGlobalMaterialParameterManager,
                                         detail::globalmaterialparametermanager::SEmptyBase> {
};

// Partial layout.
class IVideoDriver {
public:
    CGlobalMaterialParameterManager *getGlobalMaterialParameterManager() const { return parameters; }
    unsigned short getFogParameterID() const { return fog_parameter; }

private:
    unsigned char unknown_00[0xd0];
    CGlobalMaterialParameterManager *parameters;
    unsigned char unknown_d4[0x1a];
    unsigned short fog_parameter; // +0xee, the colour. The range follows two parameters later.
};

class ITexture {
public:
    virtual ~ITexture();
    void removeFromTextureManager() const;

    void grab() const { __sync_add_and_fetch(&references, 1); }
    void drop() const
    {
        if (__sync_sub_and_fetch(&references, 1) == 0) {
            delete this;
        } else if (references == 1) {
            // Only the texture manager still refers to this texture.
            boost::intrusive_ptr<ITexture> linked(linkedTexture);
            removeFromTextureManager();
        }
    }

private:
    mutable int references;
    unsigned char unknown_08[72];
    boost::intrusive_ptr<ITexture> linkedTexture; // Meaning inferred.
};

inline void intrusive_ptr_add_ref(const ITexture *texture) { texture->grab(); }
inline void intrusive_ptr_release(const ITexture *texture) { texture->drop(); }

enum E_LIGHT_TYPE { ELT_POINT, ELT_SPOT, ELT_DIRECTIONAL, ELT_AMBIENT }; // Uncertain names.

// Partial layout.
// A free matrix of the pool, linked through its first word.
struct PoolNode {
    explicit PoolNode(void *memory) : link(static_cast<void **>(memory)) {}
    void push(void *&head) const
    {
        *link = head;
        head = link;
    }

    void **link;
};
inline PoolNode asNode(void *memory) { return PoolNode(memory); }

// The matrix of a light, from the pool unless the light only refers to it. The name is inferred.
class LightTransform {
public:
    ~LightTransform()
    {
        if (!external) {
            const PoolNode node = asNode(matrix);
            core::Matrix4PoolLock.Lock();
            node.push(memory::Matrix4Pool);
            core::Matrix4PoolLock.Unlock();
        }
        matrix = 0;
    }

private:
    void *matrix;
    bool external;
};

class CLight {
public:
    void grab() const { __sync_add_and_fetch(&references, 1); }
    void drop() const
    {
        if (__sync_sub_and_fetch(&references, 1) == 0)
            delete this;
    }

private:
    mutable int references;

public:
    SColorf ambient;  // +0x04
    SColorf diffuse;  // +0x14
    unsigned char unknown_24[4];
    SColorf specular; // +0x28
    unsigned char unknown_38[0x1c];
    LightTransform transform; // +0x54
    boost::intrusive_ptr<ITexture> unknown_5c;
    boost::intrusive_ptr<ITexture> unknown_60;
    unsigned short type;
};

inline void intrusive_ptr_add_ref(const CLight *light) { light->grab(); }
inline void intrusive_ptr_release(const CLight *light) { light->drop(); }

class CMaterialRenderer : public IReferenceCounted {
public:
    unsigned short getParameterID(const char *name, unsigned short index) const;
};

// Partial layout.
class CMaterial : public detail::IMaterialParameters<CMaterial, ISharedMemoryBlockHeader<CMaterial> > {
public:
    ~CMaterial();
    void grab() const { __sync_add_and_fetch(&references, 1); }
    void drop() const
    {
        if (references == 2)
            removeFromRootSceneNode();
        if (__sync_sub_and_fetch(&references, 1) == 0) {
            // Unlike a delete expression, this has no null test.
            this->~CMaterial();
            operator delete(const_cast<CMaterial *>(this));
        }
    }
    const boost::intrusive_ptr<CMaterialRenderer> &getMaterialRenderer() const { return renderer; }

private:
    void removeFromRootSceneNode() const;

    mutable int references;
    boost::intrusive_ptr<CMaterialRenderer> renderer;
};

inline void intrusive_ptr_add_ref(const CMaterial *material) { material->grab(); }
inline void intrusive_ptr_release(const CMaterial *material) { material->drop(); }

}

namespace scene {

typedef core::vector3d<float> vector3df;

enum E_SCENE_NODE_TYPE { ESNT_COLLADA_MESH = 0x62656164 }; // "daeb", uncertain name.

class ITimelineController {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void setTime(float time);
    virtual void unknown_14();
    virtual void unknown_18();
    virtual void unknown_1c();
    virtual void unknown_20();
    virtual void unknown_24();
    virtual void unknown_28();
    virtual void unknown_2c();
    virtual float getStart() const;
    virtual void unknown_34();
    virtual float getLength() const;
    virtual void unknown_3c();
    virtual void unknown_40();
    virtual void unknown_44();
    virtual void unknown_48();
    virtual void setSpeed(float speed);
};

class ISceneNodeAnimator {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void unknown_10();
    virtual void unknown_14();
    virtual void unknown_18();
    virtual void unknown_1c();
    virtual void unknown_20();
    virtual void unknown_24();
    virtual void unknown_28();
    virtual void unknown_2c();
    virtual void unknown_30();
    virtual void unknown_34();
    virtual void setCurrentAnimation(const char *name);
    virtual void unknown_3c();
    virtual void unknown_40();
    virtual const boost::intrusive_ptr<ITimelineController> &getTimelineController() const;
};

struct AnimatorListNode {
    AnimatorListNode *next;
    AnimatorListNode *previous;
    ISceneNodeAnimator *animator;
};

struct AnimatorList {
    AnimatorListNode *first;
    AnimatorListNode *last;
};

class ISceneNode;
typedef std::vector<boost::intrusive_ptr<ISceneNode>,
                    core::SAllocator<boost::intrusive_ptr<ISceneNode>, memory::EMH_DEFAULT> > NodeList;

// Partial layout.
class ISceneNode : public virtual IReferenceCounted {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void unknown_10();
    virtual void unknown_14();
    virtual void unknown_18();
    virtual void unknown_1c();
    virtual void unknown_20();
    virtual void unknown_24();
    virtual void unknown_28();
    virtual void unknown_2c();
    virtual void unknown_30();
    virtual void unknown_34();
    virtual void unknown_38();
    virtual void unknown_3c();
    virtual void unknown_40();
    virtual void unknown_44();
    virtual void unknown_48();
    virtual void unknown_4c();
    virtual const core::CMatrix4<float> &getAbsoluteTransformation() const;
    virtual void setVisible(bool visible);
    virtual void unknown_58();
    virtual void unknown_5c();
    virtual void unknown_60();
    virtual void unknown_64();
    virtual void unknown_68();
    virtual void unknown_6c();
    virtual void unknown_70();
    virtual void unknown_74();
    virtual void unknown_78();
    virtual void unknown_7c();
    virtual void unknown_80();
    virtual void unknown_84();
    virtual void unknown_88();
    virtual void unknown_8c();
    virtual void unknown_90();
    virtual void unknown_94();
    virtual void setScale(const vector3df &scale);
    virtual void unknown_9c();
    virtual void unknown_a0();
    virtual const vector3df &getPosition() const;

    const AnimatorList &getAnimators() const;
    void setAbsoluteTransformation(const core::CMatrix4<float> &matrix);
    vector3df getAbsolutePosition() const;
    boost::intrusive_ptr<ISceneNode> getSceneNodeFromUID(const char *uid);
    ISceneNode *getParent() const { return parent; }

protected:
    unsigned char unknown_004[0xd4];
    ISceneNode *parent;
    unsigned char unknown_0dc[0x1c];
    unsigned int flags; // +0xf8

public:
    bool isTrulyVisible() const { return (flags & 0x18) == 0x18; } // Uncertain name.
};

class ICameraSceneNode : public ISceneNode {
public:
    virtual void unknown_0b0();
    virtual void unknown_0b4();
    virtual void unknown_0b8();
    virtual void unknown_0bc();
    virtual void unknown_0c0();
    virtual void unknown_0c4();
    virtual void unknown_0c8();
    virtual void unknown_0cc();
    virtual void unknown_0d0();
    virtual void unknown_0d4();
    virtual void unknown_0d8();
    virtual void unknown_0dc();
    virtual void unknown_0e0();
    virtual void unknown_0e4();
    virtual void unknown_0e8();
    virtual void unknown_0ec();
    virtual void unknown_0f0();
    virtual void unknown_0f4();
    virtual void unknown_0f8();
    virtual void unknown_0fc();
    virtual void unknown_100();
    virtual const vector3df &getTarget() const;
};

class CLightSceneNode : public ISceneNode {
public:
    const boost::intrusive_ptr<video::CLight> &getLight() const { return light; }

private:
    unsigned char unknown_0fc[0x10];
    boost::intrusive_ptr<video::CLight> light;
};

class CSceneManager {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void unknown_10();
    virtual void unknown_14();
    virtual void unknown_18();
    virtual void unknown_1c();
    virtual void unknown_20();
    virtual void getSceneNodesFromType(E_SCENE_NODE_TYPE type, NodeList &nodes,
                                       const boost::intrusive_ptr<ISceneNode> &root);
};

class IBillboard {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void unknown_10();
    virtual void unknown_14();
    virtual void unknown_18();
    virtual void unknown_1c();
    virtual void unknown_20();
    virtual void unknown_24();
    virtual void unknown_28();
    virtual boost::intrusive_ptr<video::CMaterial> getMaterial(unsigned int index);
};

class CBillboardSceneNode : public IBillboard, public ISceneNode {
};

}
}

class MyBillboard : public glitch::scene::CBillboardSceneNode {
};

namespace std {

template <>
vector<boost::intrusive_ptr<glitch::scene::ISceneNode>,
       glitch::core::SAllocator<boost::intrusive_ptr<glitch::scene::ISceneNode>, glitch::memory::EMH_DEFAULT> >::~vector();

}

typedef glitch::scene::vector3df vector3df;

glitch::video::IVideoDriver *GetVideoDriver();
float GetHiResFarPlaneDistance();
float GetLowResFarPlane();
void OverrideVertexColor(glitch::scene::ISceneNode *node, const glitch::video::SColor &color);

class SkyBoxColors {
public:
    SkyBoxColors();

    unsigned char unknown_00[0x24];
    glitch::video::SColor city[2]; // +0x24
    glitch::video::SColor fog;     // +0x2c
    glitch::core::vector2d<float> fog_range;
};

class CubeMapValues {
public:
    CubeMapValues();

private:
    unsigned char unknown_00[20];
};

class SpecValues {
public:
    SpecValues();

private:
    float unknown_00[7];
};

class ZonePostEffectsParam {
public:
    float amount;
    vector3df first;
    vector3df second;
    vector3df third;
};

// Partial layout.
class LightZoneInfo {
public:
    void getSkyboxValues(long long time, SkyBoxColors &values, int index);
    void getCubeMapValues(long long time, CubeMapValues &values, int index);
    void getLightValues(int id, long long time, glitch::video::SColor &diffuse, glitch::video::SColor &specular,
                        glitch::video::SColor &character, vector3df &position, int index);
    void getTimedValues(long long time, glitch::video::SColor &ambient, glitch::core::vector4d<float> &light_map,
                        ZonePostEffectsParam &effects, SpecValues &spec, float amount, int index);
    bool isInterior() const { return interior; }

private:
    int unknown_00;
    char *name;
    bool interior; // Uncertain name.
};

// Partial layout.
class CustomSkyBoxSceneNode : public glitch::scene::ISceneNode {
public:
    void setNightState(bool night);
    void updateAnim(long long time);
    void setSkyColor(SkyBoxColors &colors, float amount, float first, float second, float third);
    void setCityColor(glitch::video::SColor *colors);
    const boost::intrusive_ptr<MyBillboard> &getSun() const { return sun; }
    const boost::intrusive_ptr<MyBillboard> &getMoon() const { return moon; }

private:
    unsigned char unknown_0fc[0xc];
    boost::intrusive_ptr<MyBillboard> sun;  // +0x108
    boost::intrusive_ptr<MyBillboard> moon; // +0x10c
};

class GS3DStuff {
public:
    static void UpdateCubeMapShader(CubeMapValues &values);

    static glitch::core::vector4d<float> s_LightMapFactor;
    static float s_LightMapPercentage[2];
};

class StateMachine {
public:
    static bool s_isInCarRentalMenu;
    static bool s_isInWeaponShopMenu;
};

class PostEffects {
public:
    void setZoneSpecificValues(const ZonePostEffectsParam &effects);
};

class Character {
public:
    static void updateSpecValues(SpecValues &values);
};

class Vehicle {
public:
    static void changeEnvMapTex(bool night);
};

class SunOcclusionManager {
public:
    static SunOcclusionManager *GetInstance();
    void setCurrentSet(int set);
};

class CStreamTextureManager {
public:
    static CStreamTextureManager *Get();
    void SetLightmapId(int id, float percentage);
};

class CameraManager {
public:
    static CameraManager *getInstance();
    bool isActiveCamera(int type) const;
    glitch::scene::ICameraSceneNode *getCamera() const;
};

class b2Fixture;

class LevelObject {
public:
    bool TestRay(const vector3df &from, vector3df ray, bool unknown3, bool unknown4, bool unknown5, bool unknown6,
                 vector3df *unknown7, vector3df *unknown8, b2Fixture **unknown9, int *unknown10);
};

class Player : public LevelObject {
public:
    static Player *s_player;
};

class Device {
public:
    glitch::scene::CSceneManager *getSceneManager() const { return manager; }

private:
    unsigned char unknown_00[0x18];
    glitch::scene::CSceneManager *manager;
};

// Partial layout.
class Application {
public:
    static Application *GetInstance() { return s_application; }
    Device *getDevice() const { return device; }
    PostEffects *getPostEffects() const { return effects; }

private:
    static Application *s_application;

    unsigned char unknown_00000[0x17abc];
    Device *device;
    unsigned char unknown_17ac0[0x58];
    PostEffects *effects;
};

struct PhonePerf {
    unsigned char unknown_000[0x10a];
    bool unknown_10a; // Water reflects the light values.
};

struct DayStateInfo {
    const char *name;
    int *start;
    int *duration;
};

extern DayStateInfo gDayStateInfos[4];
extern const char *gDefaultAmbientLightName;
extern PhonePerf *gPhonePerf;
extern float g_cubeMapColorFactor;
extern float g_cubeMapMaxColorFactor;
extern float g_SpecFactor;
extern bool gUseLightMapTransitions;
extern bool gUseDynamicLights;

class DayTime {
public:
    void UpdateInfo();

private:
    enum State { STATE_DAWN, STATE_DAY, STATE_DUSK, STATE_NIGHT };

    static const int OneDay = 86400000;
    static const float OneMin = 60000.0f;
    static const float OneHour = 3600000.0f;

    static int DawnStart, DawnDuration;
    static int DayStart, DayDuration;
    static int DuskStart, DuskDuration;
    static int NightStart, NightDuration;

    bool isDay() const;
    void stateChange();
    void UpdateNeonObjects();
    LightZoneInfo *getLightZone();
    void UpdateSkyEntity(glitch::scene::CSceneManager *manager, MyBillboard *billboard,
                         glitch::scene::ISceneNode *node,
                         const boost::intrusive_ptr<glitch::scene::CBillboardSceneNode> &glow,
                         glitch::scene::ISceneNode *lens_flare);

    void *vtable;
    float unknown_004;
    int state;               // +0x08
    long long time;          // +0x10, milliseconds
    long long previous_time; // +0x18
    long long last_step;     // +0x20
    long long elapsed_time;  // +0x28
    float time_scale;        // +0x30
    bool paused;             // +0x34
    bool state_changed;
    int unknown_038;
    int unknown_03c;
    bool unknown_040;
    bool use_fixed_hour;     // +0x41
    float fixed_hour;        // +0x44
    float unknown_048;
    glitch::scene::ISceneNode *ambient_node; // +0x4c, inferred
    float unknown_050;
    float unknown_054;
    float unknown_058;
    float unknown_05c;
    float unknown_060;
    bool unknown_064;
    int unknown_068;
    int unknown_06c;
    int unknown_070;
    int unknown_074;         // Durations and times in milliseconds.
    int unknown_078;
    int unknown_07c;
    int unknown_080;
    int unknown_084;
    float unknown_088;
    float unknown_08c;
    float unknown_090;
    float unknown_094;
    float unknown_098;
    float unknown_09c;
    float unknown_0a0;
    float unknown_0a4;
    float unknown_0a8;
    float unknown_0ac;
    float unknown_0b0;
    float unknown_0b4;
    float unknown_0b8;
    float unknown_0bc;
    bool night_environment;  // +0xc0
    float unknown_0c4;
    float unknown_0c8;
    glitch::video::SColorf unknown_0cc;
    glitch::video::SColorf unknown_0dc;
    boost::intrusive_ptr<glitch::scene::CBillboardSceneNode> sun;   // +0xec
    boost::intrusive_ptr<glitch::scene::CBillboardSceneNode> moon;  // +0xf0
    boost::intrusive_ptr<glitch::scene::ISceneNode> lens_flare;     // +0xf4
    boost::intrusive_ptr<glitch::scene::ISceneNode> sun_node;       // +0xf8
    boost::intrusive_ptr<glitch::scene::ISceneNode> moon_node;      // +0xfc
    boost::intrusive_ptr<glitch::scene::CLightSceneNode> lights[2]; // +0x100, of the sun and the moon
    glitch::video::SColor sun_diffuse;  // +0x108, kept while the moon rises
    glitch::video::SColor sun_ambient;
    glitch::video::SColor sun_specular;
    glitch::video::SColor colors[4];                                // +0x114
    glitch::core::CMatrix4<float> light_matrix;                     // +0x124
    glitch::scene::ISceneNode *light_node;                          // +0x168
    glitch::scene::ISceneNode *light_parents[2];                    // +0x16c
    LightZoneInfo *light_zone;                                      // +0x174
    LightZoneInfo *cinematic_light_zone;                            // +0x178
    int cinematic_light_zone_id;                                    // +0x17c
    boost::intrusive_ptr<CustomSkyBoxSceneNode> sky_box;            // +0x180
    unsigned char unknown_184[28];
    int unknown_1a0;
    bool unknown_1a4;
};

// Retail evaluates the value after the lookup of the name, which a function would not do.
// Retail has shared copies of operator-> in this file, among them those of the billboard, the light node and the light.
template glitch::scene::CBillboardSceneNode *boost::intrusive_ptr<glitch::scene::CBillboardSceneNode>::operator->() const;
template glitch::scene::CLightSceneNode *boost::intrusive_ptr<glitch::scene::CLightSceneNode>::operator->() const;
template glitch::video::CLight *boost::intrusive_ptr<glitch::video::CLight>::operator->() const;
template glitch::scene::ISceneNode *boost::intrusive_ptr<glitch::scene::ISceneNode>::operator->() const;
template MyBillboard *boost::intrusive_ptr<MyBillboard>::operator->() const;
template glitch::video::CMaterial *boost::intrusive_ptr<glitch::video::CMaterial>::operator->() const;
template glitch::video::CMaterialRenderer *boost::intrusive_ptr<glitch::video::CMaterialRenderer>::operator->() const;

#define SET_GLOBAL_PARAMETER(name, value)                                                                              \
    GetVideoDriver()->getGlobalMaterialParameterManager()->setParameter(                                               \
        GetVideoDriver()->getGlobalMaterialParameterManager()->getId(name), 0, value)

namespace {

inline bool isInRange(long long time, int start, int duration)
{
    return time >= start && time < start + duration;
}

}

// Sets the sky, the lights, the lens flare and the shader values for the time of the day.
// Does not match yet: 13,292 bytes, retail 13,324. 2,908 of the 3,331 instructions agree when registers are ignored,
// 1,856 agree exactly. Sections by retail offset, as exact / other registers, offsets or targets / different:
//   0x0000 start, dawn test            67 /  28 /  10   0x1844 car rental and water light   49 /  34 / 145
//   0x0194 light animation             94 /  18 /   6   0x1a04 colours of light 1            5 /  27 / 121
//   0x0360 ambient and direct nodes   135 /  79 /  17   0x1c1c light values of the zone    128 /  51 /  30
//   0x06e0 sky entities, camera       214 /  79 /   8   0x1f24 direction of the light       75 /  35 /  12
//   0x0b84 sun glow and lens flare     80 /  33 /   0   0x2104 light copy at dawn          160 /  61 / 102
//   0x0d48 debug camera, moon glow     67 /  32 /   5   0x24c0 light map set, sun factor    79 /  71 /  47
//   0x0ee0 night                       66 /  34 /  23   0x27d0 day start, light matrix      62 /  52 /  54
//   0x10a0 light map percentages      127 /  56 /   3   0x2a00 failed pointer checks       124 /  63 /  28
//   0x1380 sky colours                 69 /  27 /   0   0x2d00 light copy at night, checks 142 / 199 / 201
//   0x1500 day and dusk               113 /  73 /  26
// What decided parts of the code:
// - The two light map percentages share one stack slot. GCC 4.4 never lets two temporaries of a function share a
//   slot, so this is one statement in a loop that GCC unrolled.
// - The cast to CLightSceneNode keeps the null test after the release of the temporary pointer (0x0360).
// - The release of a material without a null test puts the loop that sets the scale back into the hot path (0x0d48).
// - The product is stored in "length" itself, which keeps it before the call of setSpeed.
// Known differences:
// - All 280 calls agree in kind and number. Retail has 564 bytes of locals and ours 572: the locals agree, and ours
//   has two more spilled registers.
// - Retail keeps the address of lights[0] in a stack slot (0x0450) and reads lights[1] through it. Pointer
//   arithmetic, an accessor, an array class and a local pointer do not give that.
// - The blocks at 0x1844 come after the block of 0x1a04 here, and the second normalisation (0x1670) after the first.
//   Both are blocks of equal estimated frequency, so their order depends on the rest of the function.
// Tried in round 5 (6 attempts on 0x0360 to 0x0b84, 4 on 0x0d48, 1 on the frame) without effect or worse: a
// conditional name in the loop, a release of the light without a null test, external atomic functions, an early
// return in the normalisation. An explicit instance of the ITexture destructor corrects the order of the blocks at
// 0x1844, but then the releases are calls (13,108 bytes).
// Attempts in round 6: 1, a search of 12 forms of the first statements. The first difference is that retail spills
// previous_state and sky_node. Reading sky_box before the time tests gives the frame of 564 bytes and 1,968 exact
// instructions, but retail reads it after the comparison of the states (0x0128), so that form is not used.
void DayTime::UpdateInfo()
{
    const int DEBUG_CAMERA = 6; // Uncertain name.

    glitch::video::IVideoDriver *driver = GetVideoDriver();
    const long long now = time % OneDay;
    isDay();
    const int previous_state = state;
    SkyBoxColors sky;
    CubeMapValues cube_map;

    if (isInRange(now, DawnStart, DawnDuration)) {
        if (state != STATE_DAWN) {
            sun_diffuse = lights[0]->getLight()->diffuse.toSColor();
            sun_ambient = lights[0]->getLight()->ambient.toSColor();
            sun_specular = lights[0]->getLight()->specular.toSColor();
            glitch::core::CMatrix4<float> matrix(lights[0]->getAbsoluteTransformation());
            lights[1]->setAbsoluteTransformation(matrix);
            lights[1]->getLight()->type = lights[0]->getLight()->type;
            g_cubeMapColorFactor = 0.0f;
            SET_GLOBAL_PARAMETER("cubeMapColorFactor", g_cubeMapColorFactor);
            state = STATE_DAWN;
        }
    } else if (isInRange(now, DayStart, DayDuration)) {
        if (state != STATE_DAY) {
            g_cubeMapColorFactor = 0.0f;
            SET_GLOBAL_PARAMETER("cubeMapColorFactor", g_cubeMapColorFactor);
            state = STATE_DAY;
        }
    } else if (isInRange(now, DuskStart, DuskDuration)) {
        if (state != STATE_DUSK) {
            g_cubeMapColorFactor = 0.0f;
            SET_GLOBAL_PARAMETER("cubeMapColorFactor", g_cubeMapColorFactor);
            state = STATE_DUSK;
        }
    } else {
        long long end;
        if (now < NightStart)
            end = now + NightDuration, end += OneDay;
        else
            end = now + NightDuration;
        const float ratio = float((end - NightStart) % NightDuration) / float(NightDuration);
        if (state != STATE_NIGHT) {
            sun_diffuse = lights[0]->getLight()->diffuse.toSColor();
            sun_ambient = lights[0]->getLight()->ambient.toSColor();
            sun_specular = lights[0]->getLight()->specular.toSColor();
            glitch::core::CMatrix4<float> matrix(lights[0]->getAbsoluteTransformation());
            lights[1]->setAbsoluteTransformation(matrix);
            lights[1]->getLight()->type = lights[0]->getLight()->type;
            state = STATE_NIGHT;
        }
        g_cubeMapColorFactor = g_cubeMapMaxColorFactor;
        if (ratio < 0.1)
            g_cubeMapColorFactor = ratio * 10.0f * g_cubeMapMaxColorFactor;
        else if (ratio > 0.9)
            g_cubeMapColorFactor = (1.0f - (ratio - 0.9f) * 10.0f) * g_cubeMapMaxColorFactor;
        SET_GLOBAL_PARAMETER("cubeMapColorFactor", g_cubeMapColorFactor);
    }

    LightZoneInfo *zone = getLightZone();
    if (zone) {
        zone->getSkyboxValues(now, sky, cinematic_light_zone_id);
        zone->getCubeMapValues(now, cube_map, cinematic_light_zone_id);
        GS3DStuff::UpdateCubeMapShader(cube_map);
    }
    UpdateNeonObjects();
    state_changed = state != previous_state;
    if (state_changed)
        stateChange();

    CustomSkyBoxSceneNode *sky_node = sky_box.get();
    sky_node->setNightState(state == STATE_NIGHT);
    GetHiResFarPlaneDistance();
    GetLowResFarPlane();
    glitch::core::vector2d<float> fog_range(sky.fog_range.X, sky.fog_range.Y);
    driver->getGlobalMaterialParameterManager()->setParameter(driver->getFogParameterID(), 0, sky.fog);
    driver->getGlobalMaterialParameterManager()->setParameter(driver->getFogParameterID() + 2, 0, fog_range);
    glitch::scene::CSceneManager *manager = Application::GetInstance()->getDevice()->getSceneManager();

    bool sun_visible = false;
    glitch::scene::ISceneNode *node = light_node;
    if (node) {
        glitch::scene::ISceneNodeAnimator *animator = node->getAnimators().first->animator;
        glitch::scene::ITimelineController *timeline = animator->getTimelineController().get();
        animator->setCurrentAnimation(gDayStateInfos[state].name);
        const int start = int(timeline->getStart());
        int length = int(timeline->getLength());
        float ratio;
        float brightness = 1.0f;
        if (state == STATE_NIGHT) {
            if (now < NightStart) {
                ratio = float(now + OneDay - NightStart) / float(NightDuration);
            } else {
                const float elapsed = float(now - NightStart);
                brightness = glitch::core::clamp(elapsed / (NightDuration / 100.0f), 0.0f, 1.0f);
                ratio = elapsed / NightDuration;
            }
        } else {
            if (state == STATE_DAWN)
                brightness = glitch::core::clamp(
                    float(now - *gDayStateInfos[0].start) / (*gDayStateInfos[0].duration / 1.5f), 0.0f, 1.0f);
            ratio = float(now - *gDayStateInfos[state].start) / *gDayStateInfos[state].duration;
        }
        length = int(length * ratio);
        timeline->setSpeed(0.0f);
        timeline->setTime(float(length + start));
        sky_node->updateAnim(now);

        glitch::scene::ISceneNode *ambient = ambient_node;
        if (!ambient)
            ambient = node->getSceneNodeFromUID(gDefaultAmbientLightName).get();
        glitch::scene::CLightSceneNode *direct = static_cast<glitch::scene::CLightSceneNode *>(
            node->getSceneNodeFromUID(state == STATE_NIGHT ? "moon-light" : "sun-light").get());
        if (!direct)
            direct = static_cast<glitch::scene::CLightSceneNode *>(node->getSceneNodeFromUID("sun-light").get());

        boost::intrusive_ptr<glitch::video::CLight> light = lights[0]->getLight();
        if (direct)
            light->type = glitch::video::ELT_DIRECTIONAL;
        else
            light->type = glitch::video::ELT_AMBIENT;
        sun_visible = !zone->isInterior();
        if (StateMachine::s_isInCarRentalMenu) {
            light->diffuse = colors[0];
            light->ambient = colors[1];
            lights[0]->setAbsoluteTransformation(light_matrix);
        } else if (StateMachine::s_isInWeaponShopMenu) {
            light->diffuse = colors[2];
            light->ambient = colors[3];
            lights[0]->setAbsoluteTransformation(light_matrix);
        } else if (!zone->isInterior()) {
            glitch::video::SColor diffuse;
            glitch::video::SColor specular;
            glitch::video::SColor character;
            vector3df position;
            zone->getLightValues(state == STATE_NIGHT, now, diffuse, specular, character, position,
                                 cinematic_light_zone_id);
            diffuse = diffuse * brightness;
            specular = specular * brightness;
            GetVideoDriver()->getGlobalMaterialParameterManager()->setParameterCvt(
                GetVideoDriver()->getGlobalMaterialParameterManager()->getId("SpecColor"), 0,
                glitch::video::SColorf(character));
            light->diffuse = diffuse;
            light->specular = specular;
        }
        if (direct && !StateMachine::s_isInCarRentalMenu && !StateMachine::s_isInWeaponShopMenu) {
            vector3df direction = direct->getParent()->getAbsolutePosition();
            direction.normalize();
            glitch::core::CMatrix4<float> matrix;
            matrix.makeIdentity();
            direction.copyTo(matrix.pointer() + 8);
            lights[0]->setAbsoluteTransformation(matrix);
        }

        glitch::video::SColor ambient_color;
        glitch::core::vector4d<float> light_map;
        ZonePostEffectsParam effects;
        SpecValues spec;
        zone->getTimedValues(now, ambient_color, light_map, effects, spec, unknown_0bc, cinematic_light_zone_id);
        GS3DStuff::s_LightMapFactor = light_map;
        if (!StateMachine::s_isInCarRentalMenu && !StateMachine::s_isInWeaponShopMenu)
            light->ambient = ambient_color;
        Application::GetInstance()->getPostEffects()->setZoneSpecificValues(effects);
        Character::updateSpecValues(spec);
        if (ambient)
            ambient->setVisible(false);
        if (direct)
            direct->setVisible(false);

        light = lights[1]->getLight();
        if (!zone->isInterior()) {
            brightness = 1.0f - brightness;
            light->diffuse = sun_diffuse * brightness;
            light->specular = sun_specular * brightness;
            light->ambient = glitch::video::SColorf(0.0f, 0.0f, 0.0f, 0.0f);
        }
        if (gPhonePerf->unknown_10a) {
            const glitch::video::SColorf &ambient_light = lights[0]->getLight()->ambient;
            const float average = (ambient_light.g + ambient_light.r + ambient_light.b) * 0.3333;
            const vector3df water_ambient(average, average, average);
            SET_GLOBAL_PARAMETER("WaterAverageAmbient", water_ambient);
            const glitch::video::SColorf &specular = lights[0]->getLight()->specular;
            const vector3df water_specular(g_SpecFactor * specular.r, g_SpecFactor * specular.g,
                                           g_SpecFactor * specular.b);
            SET_GLOBAL_PARAMETER("WaterSpecColor", water_specular);
        }
    }

    UpdateSkyEntity(manager, sky_box->getMoon().get(), moon_node.get(), moon, 0);
    UpdateSkyEntity(manager, sky_box->getSun().get(), sun_node.get(), sun, lens_flare.get());
    glitch::scene::CBillboardSceneNode *sun_glow = sun.get();
    glitch::scene::CBillboardSceneNode *moon_glow = moon.get();
    if (sun_glow)
        sun_glow->setVisible(false);
    if (moon_glow)
        moon_glow->setVisible(false);
    if (lens_flare)
        lens_flare.get()->setVisible(false);

    float moon_alpha = 0.0f;
    {
        boost::intrusive_ptr<glitch::video::CMaterial> material = sky_box->getMoon().get()->getMaterial(0);
        const unsigned short id = material->getMaterialRenderer()->getParameterID("Object_Alpha", 0);
        if (now < unknown_078)
            moon_alpha = 1.0f - float(now - unknown_074) / unknown_07c;
        if (now > unknown_080)
            moon_alpha = float(now - unknown_080) / unknown_084;
        moon_alpha = glitch::core::clamp(moon_alpha, 0.0f, 1.0f);
        material->setParameter(id, 0, moon_alpha);
    }

    vector3df view = CameraManager::getInstance()->getCamera()->getTarget()
        - CameraManager::getInstance()->getCamera()->getAbsolutePosition();
    view.inlineNormalize();
    vector3df direction;
    if (moon_alpha > 0)
        direction = sky_box->getMoon()->getPosition() - CameraManager::getInstance()->getCamera()->getAbsolutePosition();
    else
        direction = sky_box->getSun()->getPosition() - CameraManager::getInstance()->getCamera()->getAbsolutePosition();

    // The player hides the sun after a while, unknown_068 counts down.
    if (unknown_068 > 0)
        unknown_068 -= int(elapsed_time);
    Player *const player = Player::s_player;
    if (player && (++unknown_1a0 & 3) == 3) {
        if (direction.Z < -10.0f)
            unknown_1a4 = false;
        else
            unknown_1a4 = player->TestRay(CameraManager::getInstance()->getCamera()->getAbsolutePosition(),
                                                    direction * 20.0f, false, true, true, true, 0, 0, 0, 0);
    }
    if (unknown_064 != unknown_1a4)
        unknown_068 = unknown_1a4 ? unknown_070 : unknown_06c;
    unknown_064 = unknown_1a4;

    if (sun_visible && (unknown_1a4 || float(unknown_068) > 0)) {
        const float remaining = unknown_068;
        const bool changing = remaining > 0;
        float height = 1.0f;
        if (direction.Z < 80.0f)
            height = direction.Z <= 0 ? 0.0f : direction.Z / 80.0f;
        float visibility = 1.0f;
        if (changing) {
            if (unknown_1a4)
                visibility = 1.0f - remaining / unknown_070;
            else
                visibility = remaining / unknown_06c;
        }
        direction.inlineNormalize();
        const float angle =
            acos(glitch::core::clamp(view.dotProduct(direction), -1.0f, 1.0f)) * 57.2957763671875;

        if (sun_glow && moon_alpha == 0 && angle < unknown_09c) {
            const float strength =
                angle > unknown_098 ? 1.0f - (angle - unknown_098) / (unknown_09c - unknown_098) : 1.0f;
            unknown_0bc = strength * visibility;
            const float alpha = unknown_0bc * height;
            boost::intrusive_ptr<glitch::video::CMaterial> material = sun_glow->getMaterial(0);
            const unsigned short id = material->getMaterialRenderer()->getParameterID("Object_Alpha", 0);
            material->setParameter(id, 0, alpha);
            sun_glow->setVisible(false);
            float flare;
            if (angle >= unknown_0a4)
                flare = 0.0f;
            else if (angle > unknown_0a0)
                flare = (1.0f - (angle - unknown_0a0) / (unknown_0a4 - unknown_0a0)) * unknown_0a8;
            else
                flare = 1.0f;
            if (height < 1.0f) {
                if (height >= 0.5f)
                    flare *= (height - 0.5f) * 2.0f;
                else
                    flare = 0.0f;
            }
            const unsigned int intensity = (unsigned int)(flare * 255.0f);
            const glitch::video::SColor tint(255, intensity, intensity, intensity);
            OverrideVertexColor(lens_flare.get(), glitch::video::SColor(tint));
            lens_flare->setVisible(false);
            if (!unknown_040 && CameraManager::getInstance()->isActiveCamera(DEBUG_CAMERA)) {
                unknown_040 = true;
                glitch::scene::NodeList nodes;
                manager->getSceneNodesFromType(glitch::scene::ESNT_COLLADA_MESH, nodes, lens_flare);
                for (unsigned int i = 0; i < nodes.size(); ++i) {
                    nodes[i].get()->setScale(vector3df(0.5f, 0.5f, 0.5f));
                }
            } else if (unknown_040 && !CameraManager::getInstance()->isActiveCamera(DEBUG_CAMERA)) {
                unknown_040 = false;
                glitch::scene::NodeList nodes;
                manager->getSceneNodesFromType(glitch::scene::ESNT_COLLADA_MESH, nodes, lens_flare);
                for (unsigned int i = 0; i < nodes.size(); ++i) {
                    nodes[i].get()->setScale(vector3df(1.0f, 1.0f, 1.0f));
                }
            }
        } else {
            unknown_0bc = 0.0f;
        }
        if (moon_glow && moon_alpha > 0 && angle < unknown_09c) {
            const float strength =
                angle > unknown_098 ? 1.0f - (angle - unknown_098) / (unknown_09c - unknown_098) : 1.0f;
            const float alpha = strength * visibility;
            boost::intrusive_ptr<glitch::video::CMaterial> material = moon_glow->getMaterial(0);
            const unsigned short id = material->getMaterialRenderer()->getParameterID("Object_Alpha", 0);
            material->setParameter(id, 0, alpha * moon_alpha);
            moon_glow->setVisible(false);
        }
        if (sun_glow && sun_glow->isTrulyVisible()) {
            float factor;
            if (angle > unknown_0c8)
                factor = 0.0f;
            else
                factor = angle > unknown_0c4 ? 1.0f - (angle - unknown_0c4) / (unknown_0c8 - unknown_0c4) : 1.0f;
            const glitch::core::vector4d<float> color((unknown_0cc.r - unknown_0dc.r) * factor,
                                                      (unknown_0cc.g - unknown_0dc.g) * factor,
                                                      (unknown_0cc.b - unknown_0dc.b) * factor, 1.0f);
            SET_GLOBAL_PARAMETER("sunFactor", color);
        } else {
            SET_GLOBAL_PARAMETER("sunFactor", glitch::core::vector4d<float>());
        }
    } else {
        SET_GLOBAL_PARAMETER("sunFactor", glitch::core::vector4d<float>());
    }

    if (gUseLightMapTransitions && zone) {
        const long long current = time;
        int light_map_set = 0;
        if (zone->isInterior()) {
            GS3DStuff::s_LightMapPercentage[0] = 1.0f;
            light_map_set = state == STATE_NIGHT;
        } else {
            const int hour = int(current % OneDay);
            const bool night = hour > unknown_054 * OneHour && hour < unknown_060 * OneHour;
            if (night_environment != night) {
                night_environment = night;
                Vehicle::changeEnvMapTex(night);
            }
            if (hour < unknown_054 * OneHour) {
                GS3DStuff::s_LightMapPercentage[0] = 1.0f;
                GS3DStuff::s_LightMapPercentage[1] = 0.0f;
                unknown_004 = 1.0f;
                SunOcclusionManager::GetInstance()->setCurrentSet(2);
                light_map_set = 3;
            } else {
                const int transition = int(unknown_050 * OneMin);
                float elapsed;
                if (hour >= unknown_060 * OneHour) {
                    elapsed = hour - unknown_060 * OneHour;
                    light_map_set = 3;
                    SunOcclusionManager::GetInstance()->setCurrentSet(2);
                } else if (hour >= unknown_05c * OneHour) {
                    unknown_004 = 0.2f;
                    elapsed = hour - unknown_05c * OneHour;
                    light_map_set = 2;
                    SunOcclusionManager::GetInstance()->setCurrentSet(2);
                } else if (hour >= unknown_058 * OneHour) {
                    unknown_004 = 0.2f;
                    elapsed = hour - unknown_058 * OneHour;
                    light_map_set = 1;
                    SunOcclusionManager::GetInstance()->setCurrentSet(1);
                } else if (hour >= unknown_054 * OneHour) {
                    elapsed = hour - unknown_054 * OneHour;
                    light_map_set = 0;
                    SunOcclusionManager::GetInstance()->setCurrentSet(0);
                }
                const float percentage = elapsed > transition ? 1.0f : elapsed / transition;
                GS3DStuff::s_LightMapPercentage[0] = percentage;
                GS3DStuff::s_LightMapPercentage[1] = 1.0f - percentage;
                if (hour >= unknown_060 * OneHour)
                    unknown_004 = 0.2f + percentage * 0.8f;
                else if (hour >= unknown_054 * OneHour && hour < unknown_058 * OneHour)
                    unknown_004 = 1.0f - percentage * 0.8f;
            }
        }
        CStreamTextureManager::Get()->SetLightmapId(light_map_set, GS3DStuff::s_LightMapPercentage[1]);
        const vector3df factor(GS3DStuff::s_LightMapFactor.X, GS3DStuff::s_LightMapFactor.Y,
                               GS3DStuff::s_LightMapFactor.Z);
        static const char *const names[2] = {"lmpercentage0", "lmpercentage1"};
        for (int i = 0; i < 2; ++i)
            SET_GLOBAL_PARAMETER(names[i], factor * GS3DStuff::s_LightMapPercentage[i]);
    }
    SET_GLOBAL_PARAMETER("lmboost", GS3DStuff::s_LightMapFactor.W);

    if (gUseDynamicLights && sky_node) {
        view.Z = 0.0f;
        view.inlineNormalize();
        direction.Z = 0.0f;
        direction.inlineNormalize();
        const float angle =
            acos(glitch::core::clamp(view.dotProduct(direction), -1.0f, 1.0f)) * 57.2957763671875;
        sky_node->setSkyColor(sky, glitch::core::clamp(angle / 180.0f * unknown_088, 0.0f, 1.0f), unknown_08c,
                              unknown_090, unknown_094);
        sky_node->setCityColor(sky.city);
    }
}
