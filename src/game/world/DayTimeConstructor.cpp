// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// The constructors of DayTime. The other functions of the class are in DayTime.cpp and its neighbours.
#include "../core/LibraryContainers.h"

extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);
extern "C" void *memset(void *memory, int value, size_t size);

void *GlitchAlloc(size_t size, int hint);
void GlitchFree(void *memory);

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

namespace core {

template <class T>
struct vector3d {
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    void copyTo(T *out) const
    {
        out[0] = X;
        out[1] = Y;
        out[2] = Z;
    }

    T X;
    T Y;
    T Z;
};

class quaternion {
public:
    quaternion() : X(0.0f), Y(0.0f), Z(0.0f), W(1.0f) {}

    float X;
    float Y;
    float Z;
    float W;
};

template <class T>
class CMatrix4 {
public:
    CMatrix4() : definitelyIdentityMatrix(false) { makeIdentity(); }

    CMatrix4 &makeIdentity()
    {
        definitelyIdentityMatrix = false;
        memset(M, 0, sizeof M);
        M[0] = T(1);
        M[5] = T(1);
        M[10] = T(1);
        M[15] = T(1);
        definitelyIdentityMatrix = true;
        return *this;
    }
    T *pointer()
    {
        definitelyIdentityMatrix = false;
        return M;
    }

private:
    T M[16];
    bool definitelyIdentityMatrix;
};

}

namespace video {

class SColorf {
public:
    SColorf() : r(0.0f), g(0.0f), b(0.0f), a(1.0f) {}
    SColorf(float red, float green, float blue, float alpha) : r(red), g(green), b(blue), a(alpha) {}

    float r;
    float g;
    float b;
    float a;
};

class SColor {
public:
    SColor() {}
    void set(unsigned int red, unsigned int green, unsigned int blue, unsigned int alpha)
    {
        a = alpha;
        r = red;
        g = green;
        b = blue;
    }

    unsigned char r;
    unsigned char g;
    unsigned char b;
    unsigned char a;
};

// Partial layout.
class IVideoDriver {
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
    virtual void unknown_50();
    virtual void unknown_54();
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
    virtual void setOption(int option, bool enabled); // Uncertain name.
};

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
    template <class U>
    intrusive_ptr(const intrusive_ptr<U> &other) : px(other.get())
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
    T *operator->() const
    {
        if (!(px != 0))
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__, "px != 0");
        return px;
    }
    T *get() const { return px; }
    void swap(intrusive_ptr &other)
    {
        T *previous = px;
        px = other.px;
        other.px = previous;
    }

private:
    T *px;
};

}

// The tracing form of the game's allocator.
inline void *operator new(size_t size, const char *file, int line) { return CustomAlloc(size, file, line, 1); }

namespace glitch {
namespace collada {

class CColladaFactory {
public:
    virtual ~CColladaFactory();
};

}

namespace scene {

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
    virtual void unknown_50();
    virtual void unknown_54();
    virtual void unknown_58();
    virtual void unknown_5c();
    virtual void unknown_60();
    virtual void unknown_64();
    virtual void unknown_68();
    virtual void unknown_6c();
    virtual void addChild(const boost::intrusive_ptr<ISceneNode> &child);
    virtual void unknown_74();
    virtual void unknown_78();
    virtual void unknown_7c();
    virtual void unknown_80();
    virtual void unknown_84();
    virtual void unknown_88();
    virtual void unknown_8c();
    virtual void unknown_90();
    virtual void unknown_94();
    virtual void unknown_98();
    virtual void unknown_9c();
    virtual void setRotation(const core::quaternion &rotation);
    virtual void unknown_a4();
    virtual void unknown_a8();
    virtual void unknown_ac();
    virtual void unknown_b0();
    virtual void unknown_b4();
    virtual void unknown_b8();
    virtual void unknown_bc();
    virtual void unknown_c0();
    virtual void unknown_c4();
    virtual void unknown_c8();
    virtual void unknown_cc();
    virtual void unknown_d0();
    virtual void setRenderingLayer(int layer);

    boost::intrusive_ptr<ISceneNode> getSceneNodeFromName(const char *name);

private:
    unsigned char unknown_004[0x11c]; // The full size matters only for the allocations.
};

class CEmptySceneNode : public ISceneNode {
public:
    explicit CEmptySceneNode(int id);
};

class CLightSceneNode : public ISceneNode {
public:
    explicit CLightSceneNode(bool unknown);

private:
    unsigned char unknown_120[0x10];
};

class ICameraSceneNode : public ISceneNode {
};

// The billboard has a second virtual base, whose name is not known.
class BillboardBase {
public:
    virtual void unknown_00();
};

class CBillboardSceneNode : public virtual IReferenceCounted, public virtual BillboardBase {
public:
    virtual void unknown_00();
};

// Partial layout.
class CSceneManager {
public:
    const boost::intrusive_ptr<ICameraSceneNode> &getActiveCamera() const { return camera; }

private:
    unsigned char unknown_00[0xd8];
    boost::intrusive_ptr<ICameraSceneNode> camera;
};

}

// Partial layout.
class IDevice {
public:
    scene::CSceneManager *getSceneManager() const { return scene_manager; }

private:
    unsigned char unknown_00[0x18];
    scene::CSceneManager *scene_manager;
};

}

glitch::IDevice *GetDevice();
glitch::video::IVideoDriver *GetVideoDriver();
boost::intrusive_ptr<glitch::scene::ISceneNode> ConstructScene(const char *file,
                                                               glitch::collada::CColladaFactory *factory);
boost::intrusive_ptr<glitch::scene::CBillboardSceneNode> SunMoonSetup(glitch::scene::CSceneManager *manager,
                                                                      glitch::scene::ISceneNode *node,
                                                                      const char *texture,
                                                                      glitch::scene::ISceneNode *parent);

// Retail holds this operator out of line too, which fixes the order of the assertion blocks.
template glitch::scene::ICameraSceneNode *boost::intrusive_ptr<glitch::scene::ICameraSceneNode>::operator->() const;

class CLightFactory : public glitch::collada::CColladaFactory {
public:
    explicit CLightFactory(bool unknown);
    ~CLightFactory();

    static CLightFactory *getInstance()
    {
        static CLightFactory sLightFactory(false);
        return &sLightFactory;
    }

private:
    int unknown_04;
};

class CustomSkyBoxSceneNode : public glitch::scene::ISceneNode {
public:
    CustomSkyBoxSceneNode(const char *file, int id);

private:
    unsigned char unknown_120[0x7c];
};

class Vehicle {
public:
    static void changeEnvMapTex(bool night);
};

class World {
public:
    static World sWorld;
    glitch::scene::ISceneNode *GetObjectRoot();
};

class Tweak;
extern Tweak *g_dayTweak;

struct LightZoneInfo;

class IUpdatable {
public:
    virtual ~IUpdatable();
    virtual void update(double elapsed) = 0;
    virtual bool canUpdate() const;
};

class DayTime : public IUpdatable {
public:
    DayTime();
    virtual ~DayTime();
    virtual void update(double elapsed);

private:
    static const int OneMin = 60000;
    static const int OneHour = 3600000;

    static float StartTime;

    typedef std::vector<glitch::scene::CLightSceneNode *> LightList;

    int unknown_004;
    int state;               // +0x08
    long long time;          // +0x10, milliseconds
    long long previous_time; // +0x18
    long long last_step;     // +0x20
    long long elapsed_time;  // +0x28
    float time_scale;        // +0x30
    bool paused;             // +0x34
    int unknown_038;
    int unknown_03c;
    bool unknown_040;
    bool use_fixed_hour;     // +0x41
    float fixed_hour;        // +0x44
    float unknown_048;
    int unknown_04c;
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
    unsigned char unknown_108[12];
    glitch::video::SColor colors[4];                                // +0x114
    glitch::core::CMatrix4<float> light_matrix;                     // +0x124
    glitch::scene::ISceneNode *light_node;                          // +0x168
    glitch::scene::ISceneNode *light_parents[2];                    // +0x16c
    LightZoneInfo *light_zone;                                      // +0x174
    LightZoneInfo *cinematic_light_zone;                            // +0x178
    int cinematic_light_zone_id;                                    // +0x17c
    boost::intrusive_ptr<CustomSkyBoxSceneNode> sky_box;            // +0x180
    int unknown_184;
    LightList zone_lights; // +0x188
    LightList cine_lights; // +0x194
    int unknown_1a0;
    bool unknown_1a4;
};

// The game's tracing macro. The line is that of the original source.
#define GAME_NEW(line) new ("../../project_vs2008/../sources_spec/Game/Gangstar/DayTime.cpp", line)

DayTime::DayTime() : unknown_040(false), night_environment(false), unknown_1a0(0), unknown_1a4(false)
{
    time = 27000000;
    previous_time = 26999999;
    time_scale = 1.0f;
    paused = false;
    unknown_04c = 0;
    unknown_050 = 1.0f;
    unknown_054 = 4.5f;
    unknown_058 = 9.5f;
    unknown_05c = 14.0f;
    unknown_060 = 19.0f;
    unknown_064 = false;
    unknown_068 = 0;
    unknown_06c = 140;
    unknown_070 = 140;
    unknown_098 = 10.0f;
    unknown_09c = 90.0f;
    unknown_0a0 = 5.0f;
    unknown_0a4 = 40.0f;
    unknown_0a8 = 1.0f;
    unknown_0ac = 0.0f;
    unknown_0b0 = 100.0f;
    unknown_0b4 = 200.0f;
    unknown_0b8 = 350.0f;
    unknown_0c8 = 50.0f;
    unknown_0cc = glitch::video::SColorf(0.106f, 0.082f, 0.075f, 0.0f);
    unknown_088 = 1.3f;
    unknown_08c = 0.4f;
    unknown_0dc = glitch::video::SColorf(0.0f, 0.078f, 0.078f, 0.0f);
    unknown_074 = 2 * OneHour;
    unknown_078 = 3 * OneHour;
    unknown_07c = OneHour;
    unknown_080 = 18 * OneHour;
    unknown_084 = OneHour;
    unknown_090 = 0.6f;
    unknown_094 = 0.6f;
    unknown_0bc = 0.0f;
    unknown_0c4 = 20.0f;
    use_fixed_hour = false;
    fixed_hour = 0.0f;
    StartTime = 3.0f;
    g_dayTweak = 0;
    unknown_048 = -110.0f;

    sun_node = GAME_NEW(334) glitch::scene::CEmptySceneNode(0);
    moon_node = GAME_NEW(335) glitch::scene::CEmptySceneNode(0);
    lights[0] = GAME_NEW(336) glitch::scene::CLightSceneNode(true);
    lights[1] = GAME_NEW(337) glitch::scene::CLightSceneNode(true);

    glitch::scene::CSceneManager *manager = GetDevice()->getSceneManager();
    World::sWorld.GetObjectRoot()->addChild(lights[0]);
    World::sWorld.GetObjectRoot()->addChild(lights[1]);

    boost::intrusive_ptr<glitch::scene::ISceneNode> scene =
        ConstructScene("./lensflare.bdae", CLightFactory::getInstance());
    lens_flare = scene->getSceneNodeFromName("lensFlare");
    lens_flare->setRotation(glitch::core::quaternion());
    manager->getActiveCamera()->addChild(lens_flare);
    lens_flare->setRenderingLayer(-2);

    sun = SunMoonSetup(manager, sun_node.get(), "./add-glow.tga", 0);
    moon = SunMoonSetup(manager, moon_node.get(), "./add-glow-moon.tga", 0);
    GetVideoDriver()->setOption(1, false);
    sky_box = GAME_NEW(355) CustomSkyBoxSceneNode("backgroundtex.tga", 0);
    World::sWorld.GetObjectRoot()->addChild(sky_box);
    GetVideoDriver()->setOption(1, true);
    Vehicle::changeEnvMapTex(night_environment);

    colors[1].set(204, 204, 204, 255);
    colors[0].set(25, 25, 25, 255);
    colors[2].set(204, 204, 204, 255);
    colors[3].set(255, 255, 255, 255);
    light_matrix.makeIdentity();
    glitch::core::vector3d<float>(-0.41891786f, -0.5015458f, 0.7569410f).copyTo(light_matrix.pointer() + 8);
}
