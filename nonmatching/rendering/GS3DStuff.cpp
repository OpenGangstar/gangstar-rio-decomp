// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param large-unit-insns=3038 --param inline-unit-growth=0
// NONMATCHING, but superseded: forceDespawn(int), ChangeMaterialTexture with a texture pointer, and checkInteractionProximity now match in src/game/rendering (GS3DStuffForceDespawn.cpp, GS3DStuffMaterialTexture.cpp, GS3DStuffInteractions.cpp), as do FindAMesh and draw3DBoxBuffered. This file keeps the earlier shared version.
// The other functions here also exist in src/game and match.
// Most bodies follow gangstar-mv-decomp and gangstar-wch-decomp,
// src/game/rendering/GS3DStuff.cpp; the Rio-only ones are new.
// Class views are partial; unknown slots follow the retail vtables.
//
// GS3DStuff::TestSegment is an altered copy of the Box2D polygon segment test,
// and the b2 types are altered partial declarations.
// Copyright (c) 2006-2009 Erin Catto http://www.gphysics.com
// This software is provided 'as-is', without any express or implied
// warranty. In no event will the authors be held liable for any damages
// arising from the use of this software.
// Permission is granted to anyone to use this software for any purpose,
// including commercial applications, and to alter it and redistribute it
// freely, subject to the following restrictions:
// 1. The origin of this software must not be misrepresented; you must not
// claim that you wrote the original software. If you use this software
// in a product, an acknowledgement in the product documentation would be
// appreciated but is not required.
// 2. Altered source versions must be plainly marked as such, and must not be
// misrepresented as being the original software.
// 3. This notice may not be removed or altered from any source distribution.
extern "C" {
char *strstr(const char *text, const char *part);
char *strchr(const char *text, int character);
unsigned int strlen(const char *text);
void *memcpy(void *destination, const void *source, unsigned int size);
float sinf(float angle);
float cosf(float angle);
void __assert2(const char *file, int line, const char *function, const char *expression);
}

void operator delete(void *memory);
void CustomFree(void *memory, int flags);

template <class T> class GameAllocator {
public:
    static void deallocate(void *memory) { CustomFree(memory, 0); }
};

namespace std {
template <class T> struct char_traits;

template <class T, class Traits, class Allocator> class basic_string {
public:
    basic_string(const basic_string &other);
    ~basic_string();
    const T *c_str() const { return text; }
    __attribute__((always_inline)) unsigned int size() const { return reinterpret_cast<const unsigned int *>(text)[-3]; }

private:
    T *text;
};

template <class T, class Allocator> class vector {
public:
    vector() : first(0), last(0), limit(0) {}
    ~vector()
    {
        if (first)
            Allocator::deallocate(first);
    }
    __attribute__((always_inline)) unsigned int size() const { return last - first; }
    T &operator[](unsigned int index) { return first[index]; }
    const T &operator[](unsigned int index) const { return first[index]; }
    void push_back(const T &value);

private:
    T *first;
    T *last;
    T *limit;
};
}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > String;

namespace boost {
template <class T> class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
    intrusive_ptr(T *pointer) : px(pointer)
    {
        if (px != 0)
            intrusive_ptr_add_ref(px);
    }
    ~intrusive_ptr();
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

template <bool Condition, class T = void> struct enable_if_c {
    typedef T type;
};
template <class T> struct enable_if_c<false, T> {
};
template <class Condition, class T = void> struct enable_if : public enable_if_c<Condition::value, T> {
};
}

namespace glf {
class Console {
public:
    static void Println(const char *format, ...);
};
}

namespace glitch {
class IReferenceCountedBase {
public:
    int references;
};

class IReferenceCounted {
public:
    virtual ~IReferenceCounted();
};

void intrusive_ptr_add_ref(const IReferenceCountedBase *object);
void intrusive_ptr_release(const IReferenceCounted *object);

template <class T> class ISharedMemoryBlockHeader {
};

namespace core {
template <class T> class vector3d {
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
    vector3d operator+(const vector3d &other) const { return vector3d(X + other.X, Y + other.Y, Z + other.Z); }
    vector3d operator-(const vector3d &other) const { return vector3d(X - other.X, Y - other.Y, Z - other.Z); }
    vector3d operator*(T scale) const { return vector3d(X * scale, Y * scale, Z * scale); }
    T getLengthSQ() const { return X * X + Y * Y + Z * Z; }
    T getDistanceFromSQ(const vector3d &other) const;
    void set(T x, T y, T z)
    {
        X = x;
        Y = y;
        Z = z;
    }

    T X, Y, Z;
};

template <class T> class aabbox3d {
public:
    aabbox3d(const vector3d<T> &low, const vector3d<T> &high) : MinEdge(low), MaxEdge(high) {}
    vector3d<T> getCenter() const { return (MaxEdge + MinEdge) * 0.5f; }
    void getEdges(vector3d<T> *edges) const
    {
        vector3d<T> middle(MinEdge);
        middle.X += MaxEdge.X;
        middle.Y += MaxEdge.Y;
        middle.Z += MaxEdge.Z;
        middle.X *= 0.5f;
        middle.Y *= 0.5f;
        middle.Z *= 0.5f;
        vector3d<T> diagonal(middle);
        diagonal.X -= MaxEdge.X;
        diagonal.Y -= MaxEdge.Y;
        diagonal.Z -= MaxEdge.Z;
        edges[0].set(middle.X + diagonal.X, middle.Y + diagonal.Y, middle.Z + diagonal.Z);
        edges[1].set(middle.X + diagonal.X, middle.Y - diagonal.Y, middle.Z + diagonal.Z);
        edges[2].set(middle.X + diagonal.X, middle.Y + diagonal.Y, middle.Z - diagonal.Z);
        edges[3].set(middle.X + diagonal.X, middle.Y - diagonal.Y, middle.Z - diagonal.Z);
        edges[4].set(middle.X - diagonal.X, middle.Y + diagonal.Y, middle.Z + diagonal.Z);
        edges[5].set(middle.X - diagonal.X, middle.Y - diagonal.Y, middle.Z + diagonal.Z);
        edges[6].set(middle.X - diagonal.X, middle.Y + diagonal.Y, middle.Z - diagonal.Z);
        edges[7].set(middle.X - diagonal.X, middle.Y - diagonal.Y, middle.Z - diagonal.Z);
    }

    vector3d<T> MinEdge;
    vector3d<T> MaxEdge;
};

template <class T> class rect {
public:
    rect(T x, T y, T x2, T y2) : left(x), top(y), right(x2), bottom(y2) {}

    T left, top, right, bottom;
};

namespace detail {
template <class T, class Id, bool Flag, class Properties, class Traits> class SIDedCollection {
public:
    Id getId(const char *name) const;
};
}
}

namespace video {
enum E_ORIENTATION { EOO_0 = 0, EOO_2 = 2, EOO_3 = 3 };
enum E_MATERIAL_TYPE { EMT_SOLID = 0 };
enum E_SHADER_PARAMETER_TYPE { ESPT_TEXTURE = 2 };
struct SShaderParameterDef;
class IVideoDriver;

class SColor {
public:
    SColor(unsigned int alpha, unsigned int red, unsigned int green, unsigned int blue)
    {
        r = red;
        g = green;
        b = blue;
        a = alpha;
    }

    union {
        struct {
            unsigned char r, g, b, a;
        };
        unsigned int value;
    };
};

namespace detail {
template <class T> struct SIsValidSetMaterialParamaterOverload {
    static const bool value = true;
};

namespace globalmaterialparametermanager {
struct SPropeties;
struct SValueTraits;
class SEmptyBase {
};
}

template <class Material, class Header> class IMaterialParameters {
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

class ITextureBase {
public:
    virtual ~ITextureBase();
};

class ITexture : public ITextureBase, public IReferenceCountedBase {
};

class CMaterialRenderer {
public:
    unsigned short getParameterID(E_SHADER_PARAMETER_TYPE type, unsigned short index, bool unknown) const;
    unsigned short getParameterID(const char *name, unsigned short index) const;
};

class CMaterial : public detail::IMaterialParameters<CMaterial, ISharedMemoryBlockHeader<CMaterial> > {
public:
    unsigned char getTechnique() const;

    int references;
    boost::intrusive_ptr<CMaterialRenderer> renderer;
};

class CVertexAttributeMap;
}

namespace collada {
class CColladaFactory;
}

namespace video {
class CMaterialRendererManager {
public:
    boost::intrusive_ptr<CMaterial> createMaterialInstance(E_MATERIAL_TYPE type, collada::CColladaFactory *factory);
    unsigned short createMaterialRenderer(E_MATERIAL_TYPE type, collada::CColladaFactory *factory);
    boost::intrusive_ptr<CMaterial> getMaterialInstance(unsigned short renderer, bool unknown);
    unsigned short getSolidRenderer()
    {
        if (solidRenderer == 0xffff)
            return createMaterialRenderer(EMT_SOLID, 0);
        return solidRenderer;
    }

    unsigned char unknown_00[96];
    unsigned short solidRenderer;
};

class CTextureManager {
public:
    boost::intrusive_ptr<ITexture> getTexture(const char *path, const char *unknown);
};

class C2DDriver {
public:
    void draw2DRectangle(SColor color, const core::rect<int> &area, const core::rect<int> *clip);
};

class IVideoDriver {
public:
    void setOrientation(E_ORIENTATION orientation);
    void setMaterial(const boost::intrusive_ptr<CMaterial> &material, unsigned char technique,
                     const boost::intrusive_ptr<CVertexAttributeMap> *attributes);

    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void unknown_10();
    virtual void unknown_14();
    virtual void unknown_18();
    virtual void unknown_1c();
    virtual void drawLines(const core::vector3d<float> *positions, const unsigned short *indexes,
                           const SColor *colors, unsigned int indexCount, unsigned int lineCount);

    unsigned char unknownData_04[192];
    CMaterialRendererManager *materials;
    CTextureManager *textures;
    int unknownData_cc;
    CGlobalMaterialParameterManager *globalParameters;
};
}

namespace scene {
class SViewFrustum;

enum E_SCENE_NODE_TYPE {
    ESNT_ANY = 0x5f796e61,
    ESNT_COLLADA_MESH = 0x6d656164,
    ESNT_COLLADA_MODULAR = 0x4d656164,
    ESNT_COLLADA_SKINNED = 0x73656164,
    ESNT_COLLADA_ROOT = 0x72656164
};

struct SListHook {
    SListHook *next;
    SListHook *previous;
};

class ISceneNodeBase {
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
    virtual const char *getDebugName() const;
    virtual void unknown_3c();
    virtual void unknown_40();
    virtual void unknown_44();
    virtual void unknown_48();
    virtual void unknown_4c();
    virtual void unknown_50();
    virtual void setVisible(bool visible);
    virtual void unknown_58();
    virtual void unknown_5c();
    virtual void unknown_60();
    virtual void unknown_64();
    virtual const char *getName() const;
    virtual void unknown_6c();
    virtual void unknown_70();
    virtual void unknown_74();
    virtual void unknown_78();
    virtual void remove();
    virtual void unknown_80();
    virtual void unknown_84();
    virtual void unknown_88();
    virtual void unknown_8c();
    virtual void unknown_90();
    virtual void unknown_94();
    virtual void unknown_98();
    virtual void unknown_9c();
    virtual void unknown_a0();
    virtual void unknown_a4();
    virtual void unknown_a8();
    virtual void unknown_ac();
    virtual void unknown_b0();
    virtual void unknown_b4();
    virtual void unknown_b8();
    virtual void unknown_bc();
    virtual void unknown_c0();
    virtual E_SCENE_NODE_TYPE getType() const;
};

class ISceneNode : public ISceneNodeBase, public SListHook {
public:
    struct ChildIterator {
        explicit ChildIterator(SListHook *hook) : hook(hook) {}
        ISceneNode *operator*() const { return static_cast<ISceneNode *>(hook); }
        ChildIterator &operator++()
        {
            hook = hook->next;
            return *this;
        }
        bool operator!=(const ChildIterator &other) const { return hook != other.hook; }
        bool operator==(const ChildIterator &other) const { return hook == other.hook; }

        SListHook *hook;
    };

    struct ChildList : public SListHook {
        ChildIterator begin() { return ChildIterator(next); }
        ChildIterator end() { return ChildIterator(this); }
    };

    void updateAbsolutePosition(bool recursive);
    core::vector3d<float> getAbsolutePosition() const;
    ChildList &getChildren() const;
    boost::intrusive_ptr<ISceneNode> getSceneNodeFromUID(const char *name);

    unsigned char unknownData_0c[204];
    ISceneNode *parent;
    ChildList children;
};

}

namespace collada {
class CRootSceneNode : public scene::ISceneNode {
public:
    boost::intrusive_ptr<video::CMaterial> getMaterial(const char *name, video::IVideoDriver *driver);
};
}
}

namespace Structs {
struct WorldDescriptor;

struct Location {
    bool hasFollowers;
    const char *spawn;
    bool isInterior;
};
}

struct b2Vec2 {
    b2Vec2() {}
    b2Vec2(float x, float y) : x(x), y(y) {}

    float x, y;
};

inline b2Vec2 operator-(const b2Vec2 &a, const b2Vec2 &b) { return b2Vec2(a.x - b.x, a.y - b.y); }
inline float b2Dot(const b2Vec2 &a, const b2Vec2 &b) { return a.x * b.x + a.y * b.y; }
inline float b2Cross(const b2Vec2 &a, const b2Vec2 &b) { return a.x * b.y - a.y * b.x; }

struct b2Mat22 {
    b2Vec2 col1, col2;
};

inline b2Vec2 b2Mul(const b2Mat22 &m, const b2Vec2 &v)
{
    return b2Vec2(m.col1.x * v.x + m.col2.x * v.y, m.col1.y * v.x + m.col2.y * v.y);
}
inline b2Vec2 b2MulT(const b2Mat22 &m, const b2Vec2 &v) { return b2Vec2(b2Dot(v, m.col1), b2Dot(v, m.col2)); }

struct b2Transform {
    b2Vec2 position;
    b2Mat22 R;
};

struct b2Segment {
    b2Vec2 p1, p2;
};

struct b2AABB {
    b2Vec2 lowerBound, upperBound;
    float bottom, top;
};

class b2PolygonShape {
public:
    unsigned char unknown_00[20];
    b2Vec2 m_vertices[4];
    b2Vec2 m_normals[4];
    unsigned char unknown_54[32];
    int m_vertexCount;
};

class b2Fixture {
public:
    unsigned char unknown_00[28];
    b2Fixture *m_next;
};

class b2Body {
public:
    unsigned char unknown_00[120];
    b2Fixture *m_fixtureList;
};

struct Rtti;
class StateMachine;
class EventManager;
class LODSceneNode;
class Character;
class Map;

class IEvent {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual int getEventID() const;
};

class ITimer {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual unsigned int getTime();
    virtual unsigned int getVirtualTime();
};

struct Device {
    unsigned char unknown_00[12];
    glitch::video::C2DDriver *driver2D;
    unsigned char unknown_10[12];
    ITimer *timer;
};

class Application {
public:
    static Application *GetInstance() { return s_application; }
    static unsigned int getTime();
    void GetScreenDimensions(int &width, int &height) const;

    static Application *s_application;

    unsigned char unknown_00[96956];
    Device *device;
};

glitch::video::IVideoDriver *GetVideoDriver();

struct ObjectType {
    unsigned char unknown_00[16];
    int id;
};

class LevelObject {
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
    virtual glitch::core::vector3d<float> getPosition() const;

    bool isActor() const;
    void showHighlight(int highlight);
    int getType() const { return type->id; }

    int unknownData_04;
    unsigned int flags;
    unsigned char unknownData_0c[8];
    LevelObject *next;
    unsigned char unknownData_18[52];
    ObjectType *type;
};

class Item : public LevelObject {
public:
    int getWeaponType() const;
    void pickup(bool unknown);
};

class Vehicle : public LevelObject {
public:
    class DoorsAndSeats {
    public:
        static void deleteInstance();
    };

    bool canBeEntered(Character *character);
    glitch::scene::ISceneNode *getNearestDoorDummy(glitch::core::vector3d<float> position);

    unsigned char unknownData_50[1440];
    int enterDistance;
};

struct Interaction {
    LevelObject *object;
    unsigned char unknown_04[8];
    int highlight;
    int text;
    float range;
};

class Character : public LevelObject {
public:
    bool isCurrentPlayer() const;
    bool canSeeTarget(LevelObject *target);
    bool hasVehicleFlags(unsigned long long mask) const { return (vehicleFlags & mask) == mask; }
    bool isInAVehicle() const { return vehicle && hasVehicleFlags(256); }

    unsigned char unknownData_50[1491];
    bool unknownData_623;
    bool unknownData_624;
    unsigned char unknownData_625[331];
    LevelObject *stealVehicle;
    unsigned char unknownData_774[200];
    LevelObject *moveTarget;
    unsigned char unknownData_840[68];
    Vehicle *vehicle;
    unsigned char unknownData_888[48];
    unsigned long long vehicleFlags;
    unsigned char unknownData_8c0[80];
    unsigned int vehicleCheckTime;
    unsigned char unknownData_914[632];
    LevelObject *lastUsedVehicle;
    unsigned char unknownData_b90[320];
    const Interaction *interaction;
};

class Player : public Character {
public:
    static void DeletePlayer();
    void toggleFollowersVisibility(bool visible);

    static Player *s_player;
};

class GameObjectManager {
public:
    void Clear();
    void freeHighlights();
    LevelObject *GetFirst(int type) const;
    LevelObject *GetGameObjectByName(const char *name, bool unknown) const;
    LevelObject *disable(LevelObject *object, bool unknown);
    const std::vector<Interaction, GameAllocator<Interaction> > &GetInteractions() const;

    static GameObjectManager sGom;
};

class World {
public:
    bool IsAllStreamingDone() const;
    void AddFromDescriptor(const Structs::WorldDescriptor &descriptor, bool spawnPointsOnly);
    const Structs::Location &GetLocation(int location) const;

    static World sWorld;
};

struct WorldDescriptor {
    int unknown_00;
    String objects;
};

class TouchScreenBase {
public:
    void clear();

    static TouchScreenBase *s_touchScreenBase;
};

class SoundManager {
public:
    static SoundManager *getInstance();
    void pauseAllSounds();
    void resumeAllSounds();
    void stopAllSounds();
};

class IEventReceiver {
public:
    virtual ~IEventReceiver() {}
    virtual void onEvent(const IEvent *event, const EventManager *manager) = 0;
};

class EventManager {
public:
    static EventManager *getInstance();
    void detach(int event, IEventReceiver *receiver);
};

class CHudManager {
public:
    static CHudManager *getInstance();
    void deactivateScreen();
    void lock();
    void setMinimap(Map *map);
};

class ScriptManager {
public:
    static ScriptManager *getInstance();
    bool isInCinematic() const;
    void disable();

    static int s_fadeIntensity;
    static bool s_loadingDisplayed;

    unsigned char unknown_00[1340];
    bool unknown_53c;
};

class InGameTextLayout {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void render();
    void setInGameTextDialog(int text);
};

class MenuMgr {
public:
    static MenuMgr *getInstance();
    void setMapPosition(bool enabled, const glitch::core::vector3d<float> &position = glitch::core::vector3d<float>())
    {
        hasMapPosition = enabled;
        mapPosition = position;
    }

    int unknown_00;
    InGameTextLayout *inGameText;
    unsigned char unknown_08[197];
    bool hasMapPosition;
    unsigned char unknown_ce[2];
    glitch::core::vector3d<float> mapPosition;
    bool isInterior;
};

class Map {
public:
    static void loadMap(const Structs::Location &location, int id);
    static Map *getMap(int id);
    static void initMap(Map *map);
};

class GPSManager {
public:
    struct Path {
        int unknown_00;
        Map *map;
    };

    static GPSManager *getInstance();
    void setMap(Map *newMap)
    {
        map = newMap;
        first->map = newMap;
        second->map = newMap;
    }

    Path *first;
    Path *second;
    Map *map;
};

class FollowCamera {
public:
    enum eFollowMode { FOLLOW_MODE_0 = 0, FOLLOW_MODE_1 = 1 };
};

class CameraManager {
public:
    static CameraManager *getInstance();
    static void clean();
    void setFollowMode(FollowCamera::eFollowMode mode);
};

class DayTime {
public:
    static DayTime *Get();
    static void deinit();

    unsigned char unknown_00[52];
    bool isInterior;
};

class WeaponManager {
public:
    static WeaponManager *getInstance();
    void nearWeapon(Item *item);
    void notNearWeapon();
};

class SpawnMgr {
public:
    void ClearAllSpawnInstances();
};

class SceneNodeManager {
public:
    static SceneNodeManager *getInstance();
    void tearDown();
};

class BehaviorManager {
public:
    static void tearDown();
};
class CharacterSFXManager {
public:
    static void deleteInstance();
};
class WantedLevelManager {
public:
    static void CleanInstance();
};
class PhysicAttributes {
public:
    static void Clean();
    static void CleanWorld();
};
class Lock {
public:
    static void clean();
};
class SideMissionManager {
public:
    static void clean();
};
class AnimationManager {
public:
    static void deleteInstance();
};
class TrailMgr {
public:
    virtual ~TrailMgr();
};
class CCustomResFactory {
public:
    virtual ~CCustomResFactory();
};
class EnvZoneMgr {
public:
    ~EnvZoneMgr();
};
class BulletTraceManager;

struct PhonePerf {
    unsigned char unknown_00[269];
    bool hasReducedSpecular;
};

struct CubeMapValues {
    int unknown_00;
    glitch::video::SColor minimum;
    glitch::video::SColor maximum;
    float fresnelPower;
    float glareFactor;
};

void DeinitAllInOnes();
void ClearMapTexMat();

// The type of the water scenes is not known; it has a virtual base.
class WaterSceneNode : public glitch::scene::ISceneNode, public virtual glitch::IReferenceCounted {
};

class WaterScenePointer {
public:
    WaterSceneNode *get() const { return px; }
    void reset()
    {
        WaterSceneNode *old = px;
        px = 0;
        if (old != 0)
            glitch::intrusive_ptr_release(old);
    }

private:
    WaterSceneNode *px;
};

extern WaterScenePointer gWaterScene;
extern WaterScenePointer gOceanScene;
extern SpawnMgr gSpawnMgr;
extern PhonePerf *gPhonePerf;
extern float g_GroundSpecFactor;
extern bool g_wasInterrupted;
extern int currentLocation;

class StateBase {
public:
    virtual ~StateBase() {}
    virtual const Rtti &GetRtti() const;
    virtual void ctor(const StateMachine *machine);
    virtual void dtor(const StateMachine *machine);
    virtual void pause(const StateMachine *machine);
    virtual void resume(const StateMachine *machine);
    virtual void update(StateMachine *machine);
    virtual void draw(const StateMachine *machine);
    virtual void draw2d(const StateMachine *machine);
    virtual void sleep(const StateMachine *machine);
    virtual void wakeup(const StateMachine *machine);
    virtual bool isDrawable();
};

typedef std::vector<glitch::scene::ISceneNode *, GameAllocator<glitch::scene::ISceneNode *> > NodeVector;
typedef std::vector<glitch::core::vector3d<float>, GameAllocator<glitch::core::vector3d<float> > > PositionVector;
typedef std::vector<glitch::video::SColor, GameAllocator<glitch::video::SColor> > ColorVector;
typedef std::vector<unsigned short, GameAllocator<unsigned short> > IndexVector;

// Compiler clones of vector members, not named in retail: reserve(1),
// push_back on the two line buffers and resize(0).
void reserveOne(std::vector<int, GameAllocator<int> > &values);
void addLineColor(const glitch::video::SColor &color);
void addLineIndex(const unsigned short &index);
void clearPositions(PositionVector &positions, const glitch::core::vector3d<float> &filler);
void clearColors(glitch::video::SColor filler);
void clearIndexes(IndexVector &indexes, unsigned short filler);

class GS3DStuff : public StateBase, public IEventReceiver {
public:
    enum eColorType { COLOR_DIFFUSE };

    GS3DStuff();
    virtual ~GS3DStuff();
    virtual const Rtti &GetRtti() const;
    virtual void ctor(const StateMachine *machine);
    virtual void dtor(const StateMachine *machine);
    virtual void pause(const StateMachine *machine);
    virtual void resume(const StateMachine *machine);
    virtual void update(StateMachine *machine);
    virtual void draw(const StateMachine *machine);
    virtual void draw2d(const StateMachine *machine);
    virtual void wakeup(const StateMachine *machine);
    virtual bool isDrawable();
    virtual void onEvent(const IEvent *event, const EventManager *manager);

    static void SetVisibility(glitch::scene::ISceneNode *node, bool visible);
    static void SetAlpha(glitch::scene::ISceneNode *node, String material, float alpha);
    static void SetColor(glitch::scene::ISceneNode *node, glitch::video::SColor color, eColorType type);
    static void AddXRef(glitch::scene::ISceneNode *node);
    static glitch::scene::ISceneNode *OptimizeHierarchy(glitch::scene::ISceneNode *node);
    glitch::scene::ISceneNode *parseSceneNodeForLOD(glitch::scene::ISceneNode *node, LODSceneNode *lod);
    static void updateStreaming(const glitch::scene::SViewFrustum *frustum, glitch::core::vector3d<float> &position);
    static void loadCityGameObjects(const WorldDescriptor &descriptor, bool spawnPointsOnly);
    static void tearDown();
    static void unload();
    static void streamingInit();
    static void streamingDraw2d();
    static bool isStreaming();
    static bool IsAllStreamingDone();
    static bool isInGame();
    static BulletTraceManager *GetBulletManager();
    static TrailMgr *GetTrailMgr();
    static int GetCurrentLocation();
    static void SwitchLocation(int location);
    static glitch::video::E_ORIENTATION getDefaultOrientation();
    static glitch::video::E_ORIENTATION GetCurrentOrientation();
    static void SetCurrentOrientation(glitch::video::E_ORIENTATION orientation);
    static void forceDespawn(LevelObject *object);
    static void forceDespawn(int type);
    static void checkPickableProximity();
    static void checkInteractionProximity();
    static bool checkVehicleProximity(Character *character, int range);
    static Vehicle *getClosestVehicle(LevelObject *object, float &distance);
    static bool getProperty(const void *properties, const char *name, char *output);
    static void SetDebugDataVisible(glitch::scene::ISceneNode *node, int visible);
    static glitch::scene::ISceneNode *FindNodeByName(glitch::scene::ISceneNode *node, const char *name);
    static glitch::scene::ISceneNode *FindAMesh(glitch::scene::ISceneNode *node);
    static void CleanNode(glitch::scene::ISceneNode *node);
    static void AddRenderables(glitch::scene::ISceneNode *node, NodeVector &renderables,
                               glitch::scene::E_SCENE_NODE_TYPE type);
    static void UpdateSpecFactors();
    static void UpdateGroundShader();
    static void UpdateCubeMapShader(CubeMapValues &values);
    static boost::intrusive_ptr<glitch::video::CMaterial> CreateMaterial(const char *textureName,
                                                                         glitch::video::E_MATERIAL_TYPE type);
    static void ChangeMaterialTexture(boost::intrusive_ptr<glitch::video::CMaterial> &material,
                                      glitch::video::ITexture *texture);
    static void ChangeMaterialTexture(boost::intrusive_ptr<glitch::video::CMaterial> &material,
                                      boost::intrusive_ptr<glitch::video::ITexture> &texture);
    static int TestSegment(const b2PolygonShape &shape, const b2Transform &xf, float *lambda, b2Vec2 *normal,
                           const b2Segment &segment, float maxLambda);
    static void drawNode(glitch::scene::ISceneNode *node);
    static void drawBody(b2Body *body, glitch::video::SColor color);
    static void drawShape(b2Fixture *fixture, glitch::video::SColor color);
    static void drawPoint(glitch::core::vector3d<float> position, float heightOffset, float size,
                          glitch::video::SColor color);
    static void drawPoint(b2Vec2 point, float size, float height, glitch::video::SColor color);
    static void drawLine(glitch::core::vector3d<float> from, glitch::core::vector3d<float> to, float height,
                         glitch::video::SColor color);
    static void drawSegment(b2Segment segment, float height, glitch::video::SColor color);
    static void drawCircle(const glitch::core::vector3d<float> &center, float radius, unsigned int segments,
                           const glitch::video::SColor &color);
    static void drawBox(const glitch::core::aabbox3d<float> &box);
    static void drawBox(const glitch::core::aabbox3d<float> &box, const glitch::video::SColor &color);
    static void drawBox(glitch::core::vector3d<float> position, const glitch::video::SColor &color);
    static void draw3dAABB(const glitch::core::aabbox3d<float> &box, glitch::video::SColor color);
    static void drawAABB(const b2AABB &aabb, glitch::video::SColor color);
    static void draw3DBoxBuffered(const glitch::core::aabbox3d<float> &box, glitch::video::SColor color);
    static void draw3DLineBuffered(const glitch::core::vector3d<float> &start,
                                   const glitch::core::vector3d<float> &end, glitch::video::SColor color);
    static void draw3DLineBuffered(const glitch::core::vector3d<float> &start,
                                   const glitch::core::vector3d<float> &end, glitch::video::SColor startColor,
                                   glitch::video::SColor endColor);
    static void flushBufferedLines();

    static const Rtti sRtti;
    static BulletTraceManager *s_bulletManager;
    static TrailMgr *s_TrailMgr;
    static CCustomResFactory *s_customResFactory;
    static EnvZoneMgr *m_envZoneMgr;
    static GameObjectManager *gom;
    static unsigned int s_lastTime;
    static int s_streamingState;
    static int s_streamingTimer;
    static int s_streamingDuration;
    static glitch::video::E_ORIENTATION s_orientation;
    static std::vector<Vehicle *, GameAllocator<Vehicle *> > s_vehicles;
    static PositionVector BufferedLinePositions;
    static ColorVector BufferedLineColor;
    static IndexVector BufferedLineIndexes;

private:
    static unsigned int now() { return Application::GetInstance()->device->timer->getTime(); }
    static unsigned int virtualNow() { return Application::GetInstance()->device->timer->getVirtualTime(); }

    int unknownData_08;
    int unknownData_0c;
    std::vector<int, GameAllocator<int> > unknownData_10;
    bool unknownData_1c;
    bool drawable;
    int unknownData_20;
};

// World units per physics unit.
static const float PHYSICS_SCALE = 100.0f;

GS3DStuff::GS3DStuff() : unknownData_1c(false), drawable(false), unknownData_20(0)
{
    reserveOne(unknownData_10);
}

GS3DStuff::~GS3DStuff()
{
    EventManager::getInstance()->detach(4, this);
}

const Rtti &GS3DStuff::GetRtti() const
{
    return sRtti;
}

BulletTraceManager *GS3DStuff::GetBulletManager()
{
    return s_bulletManager;
}

TrailMgr *GS3DStuff::GetTrailMgr()
{
    return s_TrailMgr;
}

bool GS3DStuff::IsAllStreamingDone()
{
    return World::sWorld.IsAllStreamingDone();
}

boost::intrusive_ptr<glitch::video::CMaterial> GS3DStuff::CreateMaterial(const char *textureName,
                                                                         glitch::video::E_MATERIAL_TYPE type)
{
    glitch::video::IVideoDriver *driver = GetVideoDriver();
    boost::intrusive_ptr<glitch::video::CMaterial> material = driver->materials->createMaterialInstance(type, 0);
    boost::intrusive_ptr<glitch::video::ITexture> texture = driver->textures->getTexture(textureName, 0);
    if (texture.get()) {
        const unsigned short id = material->renderer->getParameterID(glitch::video::ESPT_TEXTURE, 0, false);
        material->setParameter(id, 0, texture);
    }
    return material;
}

void GS3DStuff::ChangeMaterialTexture(boost::intrusive_ptr<glitch::video::CMaterial> &material,
                                      glitch::video::ITexture *texture)
{
    const unsigned short id = material->renderer->getParameterID(glitch::video::ESPT_TEXTURE, 0, false);
    if (id != 0xffff) {
        boost::intrusive_ptr<glitch::video::ITexture> reference(texture);
        material->setParameter(id, 0, reference);
    }
}

void GS3DStuff::ChangeMaterialTexture(boost::intrusive_ptr<glitch::video::CMaterial> &material,
                                      boost::intrusive_ptr<glitch::video::ITexture> &texture)
{
    const unsigned short id = material->renderer->getParameterID(glitch::video::ESPT_TEXTURE, 0, false);
    if (id != 0xffff)
        material->setParameter(id, 0, texture);
}

// Only the child walk is left of the debug-data update.
void GS3DStuff::SetDebugDataVisible(glitch::scene::ISceneNode *node, int visible)
{
    for (glitch::scene::ISceneNode::ChildIterator it = node->children.begin(); it != node->children.end(); ++it)
        SetDebugDataVisible(*it, visible);
}

void GS3DStuff::drawNode(glitch::scene::ISceneNode *node)
{
    if (node)
        drawPoint(node->getAbsolutePosition(), 0.0f, 5.0f, glitch::video::SColor(255, 255, 255, 255));
    for (glitch::scene::ISceneNode::ChildIterator it = node->children.begin(); it != node->children.end(); ++it)
        drawNode(*it);
}

void GS3DStuff::SetVisibility(glitch::scene::ISceneNode *, bool) {}

// Sets the alpha parameter of a material of the nearest collada root.
void GS3DStuff::SetAlpha(glitch::scene::ISceneNode *node, String material, float alpha)
{
    glitch::scene::ISceneNode *current = node;
    do {
        if (current->getType() == glitch::scene::ESNT_COLLADA_ROOT) {
            const char *name = material.c_str();
            boost::intrusive_ptr<glitch::video::CMaterial> found =
                static_cast<glitch::collada::CRootSceneNode *>(current)->getMaterial(name, GetVideoDriver());
            if (found.get()) {
                const unsigned short id = found->renderer->getParameterID("Object_Alpha", 0);
                if (id != 0xffff)
                    found->setParameter(id, 0, alpha);
            }
            return;
        }
        current = current->parent;
    } while (current);
}

void GS3DStuff::SetColor(glitch::scene::ISceneNode *, glitch::video::SColor, eColorType) {}

// Returns the edge through which the segment enters the shape, or -1.
int GS3DStuff::TestSegment(const b2PolygonShape &shape, const b2Transform &xf, float *lambda, b2Vec2 *normal,
                           const b2Segment &segment, float maxLambda)
{
    if (shape.m_vertexCount == 2) {
        const b2Vec2 p1 = b2MulT(xf.R, segment.p1 - xf.position);
        const b2Vec2 p2 = b2MulT(xf.R, segment.p2 - xf.position);
        const b2Vec2 &v1 = shape.m_vertices[0];
        const b2Vec2 &v2 = shape.m_vertices[1];
        const float denominator = (v2.y - v1.y) * (p2.x - p1.x) - (v2.x - v1.x) * (p2.y - p1.y);
        if (denominator == 0.0f)
            return -1;
        const float a = ((v2.x - v1.x) * (p1.y - v1.y) - (v2.y - v1.y) * (p1.x - v1.x)) / denominator;
        if (!(a >= 0.0f && a <= 1.0f))
            return -1;
        const float b = ((p2.x - p1.x) * (p1.y - v1.y) - (p2.y - p1.y) * (p1.x - v1.x)) / denominator;
        if (!(b >= 0.0f && b <= 1.0f))
            return -1;
        *lambda = a;
        *normal = b2Mul(xf.R, shape.m_normals[0]);
        return 0;
    }

    float lower = 0.0f, upper = maxLambda;
    const b2Vec2 p1 = b2MulT(xf.R, segment.p1 - xf.position);
    const b2Vec2 p2 = b2MulT(xf.R, segment.p2 - xf.position);
    const b2Vec2 d = p2 - p1;
    int index = -1;
    for (int i = 0; i < shape.m_vertexCount; ++i) {
        const float numerator = b2Dot(shape.m_normals[i], shape.m_vertices[i] - p1);
        const float denominator = b2Dot(shape.m_normals[i], d);
        if (denominator < 0.0f && numerator < lower * denominator) {
            lower = numerator / denominator;
            index = i;
        } else if (denominator > 0.0f && numerator < upper * denominator) {
            upper = numerator / denominator;
        }
        if (upper < lower)
            return -1;
    }
    if (index != -1) {
        *lambda = lower;
        *normal = b2Mul(xf.R, shape.m_normals[index]);
    }
    return index;
}

void GS3DStuff::AddRenderables(glitch::scene::ISceneNode *node, NodeVector &renderables,
                               glitch::scene::E_SCENE_NODE_TYPE type)
{
    if (!node)
        return;
    if (node->getType() == type)
        renderables.push_back(node);
    if (type == glitch::scene::ESNT_ANY) {
        node->setVisible(true);
        renderables.push_back(node);
    }
    for (glitch::scene::ISceneNode::ChildIterator it = node->children.begin(); it != node->children.end(); ++it)
        AddRenderables(*it, renderables, type);
}

void GS3DStuff::AddXRef(glitch::scene::ISceneNode *) {}

// Finds the first real mesh at or below a node: not a shadow, and not a plane or jump marker.
glitch::scene::ISceneNode *GS3DStuff::FindAMesh(glitch::scene::ISceneNode *node)
{
    node->updateAbsolutePosition(false);
    const glitch::scene::E_SCENE_NODE_TYPE type = node->getType();
    const bool isMesh = type == glitch::scene::ESNT_COLLADA_MESH || type == glitch::scene::ESNT_COLLADA_SKINNED ||
                        type == glitch::scene::ESNT_COLLADA_MODULAR;
    if (isMesh && !strstr(node->getName(), "Plane") && !strstr(node->getName(), "Jump") &&
        !strstr(node->getName(), "plane") && !strstr(node->getName(), "jump") &&
        !node->getSceneNodeFromUID("shadow-mesh").get())
        return node;

    for (glitch::scene::ISceneNode::ChildIterator it = node->children.begin(); it != node->children.end(); ++it) {
        glitch::scene::ISceneNode *mesh = FindAMesh(*it);
        if (mesh && mesh != node->getSceneNodeFromUID("shadow-mesh").get())
            return mesh;
    }
    return 0;
}

glitch::scene::ISceneNode *GS3DStuff::FindNodeByName(glitch::scene::ISceneNode *node, const char *name)
{
    if (!node)
        return 0;
    if (strstr(node->getName(), name))
        return node;
    for (glitch::scene::ISceneNode::ChildIterator it = node->children.begin(); it != node->children.end(); ++it) {
        glitch::scene::ISceneNode *found = FindNodeByName(*it, name);
        if (found)
            return found;
    }
    return 0;
}

// Removes the pivot nodes that have no children.
void GS3DStuff::CleanNode(glitch::scene::ISceneNode *node)
{
    if (!node)
        return;
    for (glitch::scene::ISceneNode::ChildIterator it = node->children.begin(); it != node->children.end();) {
        glitch::scene::ISceneNode *child = *it;
        ++it;
        CleanNode(child);
    }
    if (strstr(node->getDebugName(), "_PIVOT")) {
        if (node->getChildren().begin() == node->getChildren().end())
            node->remove();
    }
}

glitch::scene::ISceneNode *GS3DStuff::OptimizeHierarchy(glitch::scene::ISceneNode *)
{
    return 0;
}

void GS3DStuff::ctor(const StateMachine *)
{
    TouchScreenBase::s_touchScreenBase->clear();
}

void GS3DStuff::tearDown()
{
    CameraManager::clean();
    GameObjectManager::sGom.Clear();
    Player::DeletePlayer();
    gSpawnMgr.ClearAllSpawnInstances();
    SceneNodeManager::getInstance()->tearDown();
    BehaviorManager::tearDown();
    CharacterSFXManager::deleteInstance();
    Vehicle::DoorsAndSeats::deleteInstance();
    DayTime::deinit();
    WantedLevelManager::CleanInstance();
    if (gWaterScene.get()) {
        gWaterScene.get()->remove();
        gWaterScene.reset();
    }
    if (gOceanScene.get()) {
        gOceanScene.get()->remove();
        gOceanScene.reset();
    }
    PhysicAttributes::Clean();
    Lock::clean();
    SideMissionManager::clean();
    PhysicAttributes::CleanWorld();
    ScriptManager::getInstance()->disable();
    delete s_TrailMgr;
    s_TrailMgr = 0;
    GameObjectManager::sGom.freeHighlights();
    delete s_customResFactory;
    delete m_envZoneMgr;
    m_envZoneMgr = 0;
    AnimationManager::deleteInstance();
    ClearMapTexMat();
}

void GS3DStuff::unload()
{
    SoundManager::getInstance()->stopAllSounds();
    DeinitAllInOnes();
}

void GS3DStuff::dtor(const StateMachine *)
{
    tearDown();
}

void GS3DStuff::onEvent(const IEvent *event, const EventManager *)
{
    glf::Console::Println("%i\n", event->getEventID());
    if (event->getEventID() == 4)
        glf::Console::Println("TOUCHSCREEN_PRESS\n");
}

void GS3DStuff::pause(const StateMachine *)
{
    SoundManager::getInstance()->pauseAllSounds();
}

void GS3DStuff::resume(const StateMachine *)
{
    s_lastTime = now() - 1;
    TouchScreenBase::s_touchScreenBase->clear();
    SoundManager::getInstance()->resumeAllSounds();
    if (g_wasInterrupted)
        g_wasInterrupted = false;
}

void GS3DStuff::wakeup(const StateMachine *)
{
    s_lastTime = now() - 1;
    TouchScreenBase::s_touchScreenBase->clear();
}

bool GS3DStuff::isDrawable()
{
    return drawable;
}

void GS3DStuff::drawBox(const glitch::core::aabbox3d<float>& box, const glitch::video::SColor &color)
{
    typedef glitch::core::vector3d<float> vector3df;
    const vector3df &minimum = box.MinEdge;
    const vector3df &maximum = box.MaxEdge;

    vector3df topMaxMax(maximum.X, maximum.Y, maximum.Z);
    vector3df topMaxMin(maximum.X, maximum.Y, minimum.Z);
    vector3df topMinMin(minimum.X, maximum.Y, minimum.Z);
    vector3df topMinMax(minimum.X, maximum.Y, maximum.Z);
    vector3df bottomMinMin(minimum.X, minimum.Y, minimum.Z);
    vector3df bottomMaxMin(maximum.X, minimum.Y, minimum.Z);
    vector3df bottomMaxMax(maximum.X, minimum.Y, maximum.Z);
    vector3df bottomMinMax(minimum.X, minimum.Y, maximum.Z);

    draw3DLineBuffered(topMaxMax, topMaxMin, color);
    draw3DLineBuffered(topMaxMin, topMinMin, color);
    draw3DLineBuffered(topMinMin, topMinMax, color);
    draw3DLineBuffered(topMinMax, topMaxMax, color);
    draw3DLineBuffered(bottomMinMin, bottomMaxMin, color);
    draw3DLineBuffered(bottomMaxMin, bottomMaxMax, color);
    draw3DLineBuffered(bottomMaxMax, bottomMinMax, color);
    draw3DLineBuffered(bottomMinMax, bottomMinMin, color);
    draw3DLineBuffered(topMaxMax, bottomMaxMax, color);
    draw3DLineBuffered(topMaxMin, bottomMaxMin, color);
    draw3DLineBuffered(bottomMinMin, topMinMin, color);
    draw3DLineBuffered(topMinMax, bottomMinMax, color);
}

void GS3DStuff::drawBox(glitch::core::vector3d<float> position, const glitch::video::SColor &color)
{
    const float size = 5.0f;
    drawBox(glitch::core::aabbox3d<float>(
                glitch::core::vector3d<float>(position.X - size, position.Y - size, position.Z - size),
                glitch::core::vector3d<float>(position.X + size, position.Y + size, position.Z + size)),
            color);
}

void GS3DStuff::drawBox(const glitch::core::aabbox3d<float>& box)
{
    const glitch::core::vector3d<float>& lo = box.MinEdge;
    const glitch::core::vector3d<float>& hi = box.MaxEdge;

    const glitch::core::vector3d<float> c0(hi.X, hi.Y, hi.Z);
    const glitch::core::vector3d<float> c1(hi.X, hi.Y, lo.Z);
    const glitch::core::vector3d<float> c2(lo.X, hi.Y, lo.Z);
    const glitch::core::vector3d<float> c3(lo.X, hi.Y, hi.Z);
    const glitch::core::vector3d<float> c4(lo.X, lo.Y, lo.Z);
    const glitch::core::vector3d<float> c5(hi.X, lo.Y, lo.Z);
    const glitch::core::vector3d<float> c6(hi.X, lo.Y, hi.Z);
    const glitch::core::vector3d<float> c7(lo.X, lo.Y, hi.Z);

    draw3DLineBuffered(c0, c1, glitch::video::SColor(255, 0, 0, 0));
    draw3DLineBuffered(c1, c2, glitch::video::SColor(255, 0, 0, 0));
    draw3DLineBuffered(c2, c3, glitch::video::SColor(255, 0, 0, 0));
    draw3DLineBuffered(c3, c0, glitch::video::SColor(255, 0, 0, 0));
    draw3DLineBuffered(c4, c5, glitch::video::SColor(255, 0, 0, 0));
    draw3DLineBuffered(c5, c6, glitch::video::SColor(255, 0, 0, 0));
    draw3DLineBuffered(c6, c7, glitch::video::SColor(255, 0, 0, 0));
    draw3DLineBuffered(c7, c4, glitch::video::SColor(255, 0, 0, 0));
    draw3DLineBuffered(c0, c6, glitch::video::SColor(255, 0, 0, 0));
    draw3DLineBuffered(c1, c5, glitch::video::SColor(255, 0, 0, 0));
    draw3DLineBuffered(c4, c2, glitch::video::SColor(255, 0, 0, 0));
    draw3DLineBuffered(c3, c7, glitch::video::SColor(255, 0, 0, 0));
}

void GS3DStuff::draw(const StateMachine *) {}

void GS3DStuff::draw2d(const StateMachine *)
{
    if (s_streamingState)
        streamingDraw2d();
}

// Returns the nearest vehicle and stores its squared distance.
Vehicle *GS3DStuff::getClosestVehicle(LevelObject *object, float &distance)
{
    int i = 0;
    Vehicle *closest = 0;
    for (; static_cast<unsigned int>(i) < s_vehicles.size(); ++i) {
        const float current = (object->getPosition() - s_vehicles[i]->getPosition()).getLengthSQ();
        if (!closest || distance > current) {
            closest = s_vehicles[i];
            distance = current;
        }
    }
    return closest;
}

// Looks for a vehicle to enter, at most four times a second. range is a squared
// distance; -1 uses the range of the vehicle and -2 asks for a line of sight.
bool GS3DStuff::checkVehicleProximity(Character *character, int range)
{
    if (virtualNow() < character->vehicleCheckTime + 250)
        return false;
    character->vehicleCheckTime = virtualNow();
    if (!character->isInAVehicle() && !character->unknownData_623 && !character->unknownData_624) {
        float distance;
        Vehicle *vehicle = getClosestVehicle(character, distance);
        if (vehicle && (!vehicle->isActor() || character->isCurrentPlayer()) && vehicle->canBeEntered(character)) {
            if (range == -2) {
                if (character->canSeeTarget(vehicle))
                    character->stealVehicle = vehicle;
                return true;
            }
            const glitch::core::vector3d<float> position = character->getPosition();
            distance = position.getDistanceFromSQ(
                vehicle->getNearestDoorDummy(character->getPosition())->getAbsolutePosition());
            const float limit = range == -1 ? vehicle->enterDistance : range;
            if (limit >= distance) {
                character->stealVehicle = vehicle;
                return true;
            }
        }
    }
    character->stealVehicle = 0;
    return false;
}

// The squared pickup range: 300 from a vehicle, 100 for items with flag 0x200, otherwise 200.
static inline float getPickupRangeSQ(const LevelObject *object)
{
    if (Player::s_player->isInAVehicle())
        return 300.0f * 300.0f;
    if (object->flags & 0x200)
        return 100.0f * 100.0f;
    return 200.0f * 200.0f;
}

// Picks up the items within reach of the player; only the nearest weapon is
// offered instead of taken.
void GS3DStuff::checkPickableProximity()
{
    static unsigned int s_lastCheck = Application::getTime();
    if (virtualNow() < s_lastCheck + 250)
        return;
    s_lastCheck = virtualNow();

    Item *nearest = 0;
    float nearestDistance = -1.0f;
    LevelObject *object = GameObjectManager::sGom.GetFirst(0);
    while (object) {
        LevelObject *next = object->next;
        if (object->getType() == 24 && (object->flags & 8)) {
            const float heightOffset = !(object->flags & 0x200) ? 0.0f : 75.0f;
            const float range = getPickupRangeSQ(object);
            const glitch::core::vector3d<float> playerPosition = Player::s_player->getPosition();
            const glitch::core::vector3d<float> &itemPosition = object->getPosition();
            const float x = playerPosition.X - itemPosition.X;
            const float y = playerPosition.Y - itemPosition.Y;
            const float z = playerPosition.Z - (itemPosition.Z - heightOffset);
            const float distance = x * x + y * y + z * z;
            if (distance < range) {
                Item *item = static_cast<Item *>(object);
                if (item->getWeaponType() >= 0) {
                    bool isNearer = nearestDistance > distance;
                    if (!isNearer)
                        isNearer = nearestDistance < 0.0f;
                    if (isNearer) {
                        nearest = item;
                        nearestDistance = distance;
                    }
                } else {
                    item->pickup(false);
                }
            }
        }
        object = next;
    }
    if (nearest)
        WeaponManager::getInstance()->nearWeapon(nearest);
    else
        WeaponManager::getInstance()->notNearWeapon();
}

// Highlights the nearest interaction in reach of the player and shows its text.
void GS3DStuff::checkInteractionProximity()
{
    static unsigned int s_lastCheck = Application::getTime();
    if (virtualNow() < s_lastCheck + 250)
        return;
    s_lastCheck = virtualNow();

    const glitch::core::vector3d<float> playerPosition = Player::s_player->getPosition();
    const std::vector<Interaction, GameAllocator<Interaction> > &interactions =
        GameObjectManager::sGom.GetInteractions();
    const Interaction *nearest = 0;
    float nearestDistance = 1e27f;
    for (int i = 0; interactions.size() > static_cast<unsigned int>(i); ++i) {
        const float distance = (playerPosition - interactions[i].object->getPosition()).getLengthSQ();
        if (interactions[i].range > distance && nearestDistance > distance) {
            nearest = &interactions[i];
            nearestDistance = distance;
        }
    }
    const Interaction *current = Player::s_player->interaction;
    if (nearest == current)
        return;
    if (Player::s_player->interaction) {
        Player::s_player->interaction->object->showHighlight(-1);
        if (MenuMgr::getInstance()->inGameText)
            MenuMgr::getInstance()->inGameText->setInGameTextDialog(-1);
    }
    Player::s_player->interaction = nearest;
    if (nearest) {
        nearest->object->showHighlight(nearest->highlight);
        if (MenuMgr::getInstance()->inGameText)
            MenuMgr::getInstance()->inGameText->setInGameTextDialog(nearest->text);
    }
}

void GS3DStuff::drawBody(b2Body *body, glitch::video::SColor color)
{
    for (b2Fixture *fixture = body->m_fixtureList; fixture; fixture = fixture->m_next)
        drawShape(fixture, color);
}

void GS3DStuff::drawCircle(const glitch::core::vector3d<float>& center, float radius,
                           unsigned int segments, const glitch::video::SColor &color)
{
    typedef glitch::core::vector3d<float> vector3df;
    GetVideoDriver();

    const float step = 6.28318548f / segments;
    float angle = 0.0f;
    float s = sinf(angle);
    float c = cosf(angle);

    vector3df previous1(center.X + s * radius, center.Y + c * radius, center.Z);
    vector3df previous2(center.X - s * radius, center.Y - c * radius, center.Z);
    vector3df previous3(center.X + s * radius, center.Y - c * radius, center.Z);
    vector3df previous4(center.X - s * radius, center.Y + c * radius, center.Z);
    vector3df previous5(center.X + c * radius, center.Y + s * radius, center.Z);
    vector3df previous6(center.X - c * radius, center.Y - s * radius, center.Z);
    vector3df previous7(center.X + c * radius, center.Y - s * radius, center.Z);
    vector3df previous8(center.X - c * radius, center.Y + s * radius, center.Z);

    while (angle <= 0.785398185f) {
        angle += step;
        s = sinf(angle);
        c = cosf(angle);

        vector3df current1(center.X + s * radius, center.Y + c * radius, center.Z);
        vector3df current2(center.X - s * radius, center.Y - c * radius, center.Z);
        vector3df current3(center.X + s * radius, center.Y - c * radius, center.Z);
        vector3df current4(center.X - s * radius, center.Y + c * radius, center.Z);
        vector3df current5(center.X + c * radius, center.Y + s * radius, center.Z);
        vector3df current6(center.X - c * radius, center.Y - s * radius, center.Z);
        vector3df current7(center.X + c * radius, center.Y - s * radius, center.Z);
        vector3df current8(center.X - c * radius, center.Y + s * radius, center.Z);

        draw3DLineBuffered(previous1, current1, color);
        draw3DLineBuffered(previous2, current2, color);
        draw3DLineBuffered(previous3, current3, color);
        draw3DLineBuffered(previous4, current4, color);
        draw3DLineBuffered(previous5, current5, color);
        draw3DLineBuffered(previous6, current6, color);
        draw3DLineBuffered(previous7, current7, color);
        draw3DLineBuffered(previous8, current8, color);

        previous1 = current1;
        previous2 = current2;
        previous3 = current3;
        previous4 = current4;
        previous5 = current5;
        previous6 = current6;
        previous7 = current7;
        previous8 = current8;
    }
}

void GS3DStuff::draw3dAABB(const glitch::core::aabbox3d<float>& box, glitch::video::SColor color)
{
    GetVideoDriver();
    const float maxX = box.MaxEdge.X;
    const float maxY = box.MaxEdge.Y;
    const float maxZ = box.MaxEdge.Z;
    const float minX = box.MinEdge.X;
    const float minY = box.MinEdge.Y;
    const float minZ = box.MinEdge.Z;

    const glitch::core::vector3d<float> c0(maxX, maxY, maxZ);
    const glitch::core::vector3d<float> c1(maxX, minY, maxZ);
    const glitch::core::vector3d<float> c2(minX, maxY, maxZ);
    const glitch::core::vector3d<float> c3(minX, minY, maxZ);
    const glitch::core::vector3d<float> c4(maxX, maxY, minZ);
    const glitch::core::vector3d<float> c5(maxX, minY, minZ);
    const glitch::core::vector3d<float> c6(minX, maxY, minZ);
    const glitch::core::vector3d<float> c7(minX, minY, minZ);

    draw3DLineBuffered(c0, c1, color);
    draw3DLineBuffered(c1, c2, color);
    draw3DLineBuffered(c2, c3, color);
    draw3DLineBuffered(c3, c0, color);
    draw3DLineBuffered(c4, c5, color);
    draw3DLineBuffered(c5, c6, color);
    draw3DLineBuffered(c6, c7, color);
    draw3DLineBuffered(c7, c4, color);
    draw3DLineBuffered(c0, c4, color);
    draw3DLineBuffered(c1, c5, color);
    draw3DLineBuffered(c2, c6, color);
    draw3DLineBuffered(c3, c7, color);
}

// Draws the twelve edges of a collision bounding box in world units.
void GS3DStuff::drawAABB(const b2AABB &aabb, glitch::video::SColor color)
{
    draw3DLineBuffered(glitch::core::vector3d<float>(aabb.lowerBound.x * PHYSICS_SCALE, aabb.lowerBound.y * PHYSICS_SCALE, aabb.top * PHYSICS_SCALE),
                       glitch::core::vector3d<float>(aabb.lowerBound.x * PHYSICS_SCALE, aabb.upperBound.y * PHYSICS_SCALE, aabb.top * PHYSICS_SCALE), color);
    draw3DLineBuffered(glitch::core::vector3d<float>(aabb.lowerBound.x * PHYSICS_SCALE, aabb.lowerBound.y * PHYSICS_SCALE, aabb.top * PHYSICS_SCALE),
                       glitch::core::vector3d<float>(aabb.upperBound.x * PHYSICS_SCALE, aabb.lowerBound.y * PHYSICS_SCALE, aabb.top * PHYSICS_SCALE), color);
    draw3DLineBuffered(glitch::core::vector3d<float>(aabb.upperBound.x * PHYSICS_SCALE, aabb.upperBound.y * PHYSICS_SCALE, aabb.top * PHYSICS_SCALE),
                       glitch::core::vector3d<float>(aabb.upperBound.x * PHYSICS_SCALE, aabb.lowerBound.y * PHYSICS_SCALE, aabb.top * PHYSICS_SCALE), color);
    draw3DLineBuffered(glitch::core::vector3d<float>(aabb.upperBound.x * PHYSICS_SCALE, aabb.upperBound.y * PHYSICS_SCALE, aabb.top * PHYSICS_SCALE),
                       glitch::core::vector3d<float>(aabb.lowerBound.x * PHYSICS_SCALE, aabb.upperBound.y * PHYSICS_SCALE, aabb.top * PHYSICS_SCALE), color);
    draw3DLineBuffered(glitch::core::vector3d<float>(aabb.lowerBound.x * PHYSICS_SCALE, aabb.lowerBound.y * PHYSICS_SCALE, aabb.bottom * PHYSICS_SCALE),
                       glitch::core::vector3d<float>(aabb.lowerBound.x * PHYSICS_SCALE, aabb.upperBound.y * PHYSICS_SCALE, aabb.bottom * PHYSICS_SCALE), color);
    draw3DLineBuffered(glitch::core::vector3d<float>(aabb.lowerBound.x * PHYSICS_SCALE, aabb.lowerBound.y * PHYSICS_SCALE, aabb.bottom * PHYSICS_SCALE),
                       glitch::core::vector3d<float>(aabb.upperBound.x * PHYSICS_SCALE, aabb.lowerBound.y * PHYSICS_SCALE, aabb.bottom * PHYSICS_SCALE), color);
    draw3DLineBuffered(glitch::core::vector3d<float>(aabb.upperBound.x * PHYSICS_SCALE, aabb.upperBound.y * PHYSICS_SCALE, aabb.bottom * PHYSICS_SCALE),
                       glitch::core::vector3d<float>(aabb.upperBound.x * PHYSICS_SCALE, aabb.lowerBound.y * PHYSICS_SCALE, aabb.bottom * PHYSICS_SCALE), color);
    draw3DLineBuffered(glitch::core::vector3d<float>(aabb.upperBound.x * PHYSICS_SCALE, aabb.upperBound.y * PHYSICS_SCALE, aabb.bottom * PHYSICS_SCALE),
                       glitch::core::vector3d<float>(aabb.lowerBound.x * PHYSICS_SCALE, aabb.upperBound.y * PHYSICS_SCALE, aabb.bottom * PHYSICS_SCALE), color);
    draw3DLineBuffered(glitch::core::vector3d<float>(aabb.lowerBound.x * PHYSICS_SCALE, aabb.lowerBound.y * PHYSICS_SCALE, aabb.bottom * PHYSICS_SCALE),
                       glitch::core::vector3d<float>(aabb.lowerBound.x * PHYSICS_SCALE, aabb.lowerBound.y * PHYSICS_SCALE, aabb.top * PHYSICS_SCALE), color);
    draw3DLineBuffered(glitch::core::vector3d<float>(aabb.upperBound.x * PHYSICS_SCALE, aabb.upperBound.y * PHYSICS_SCALE, aabb.bottom * PHYSICS_SCALE),
                       glitch::core::vector3d<float>(aabb.upperBound.x * PHYSICS_SCALE, aabb.upperBound.y * PHYSICS_SCALE, aabb.top * PHYSICS_SCALE), color);
    draw3DLineBuffered(glitch::core::vector3d<float>(aabb.lowerBound.x * PHYSICS_SCALE, aabb.upperBound.y * PHYSICS_SCALE, aabb.bottom * PHYSICS_SCALE),
                       glitch::core::vector3d<float>(aabb.lowerBound.x * PHYSICS_SCALE, aabb.upperBound.y * PHYSICS_SCALE, aabb.top * PHYSICS_SCALE), color);
    draw3DLineBuffered(glitch::core::vector3d<float>(aabb.upperBound.x * PHYSICS_SCALE, aabb.lowerBound.y * PHYSICS_SCALE, aabb.bottom * PHYSICS_SCALE),
                       glitch::core::vector3d<float>(aabb.upperBound.x * PHYSICS_SCALE, aabb.lowerBound.y * PHYSICS_SCALE, aabb.top * PHYSICS_SCALE), color);
}

void GS3DStuff::drawPoint(b2Vec2 point, float size, float height, glitch::video::SColor color)
{
    glitch::core::vector3d<float> position;
    position.X = point.x * PHYSICS_SCALE;
    position.Y = point.y * PHYSICS_SCALE;
    position.Z = 0.0f;
    drawPoint(position, size, height, color);
}

void GS3DStuff::drawSegment(b2Segment segment, float height, glitch::video::SColor color)
{
    const glitch::core::vector3d<float> from(segment.p1.x * PHYSICS_SCALE, segment.p1.y * PHYSICS_SCALE, 0.0f);
    const glitch::core::vector3d<float> to(segment.p2.x * PHYSICS_SCALE, segment.p2.y * PHYSICS_SCALE, 0.0f);
    drawLine(from, to, height, color);
}

void GS3DStuff::drawLine(glitch::core::vector3d<float> from, glitch::core::vector3d<float> to, float height,
                         glitch::video::SColor color)
{
    GetVideoDriver();
    from.Z += height;
    to.Z += height;
    draw3DLineBuffered(from, to, color);
}

// A debug cube of half-size `size`. The driver is fetched but not used.
void GS3DStuff::drawPoint(glitch::core::vector3d<float> position, float heightOffset, float size,
                          glitch::video::SColor color)
{
    const glitch::core::vector3d<float> minEdge(position.X - size, position.Y - size,
                                                heightOffset + position.Z - size);
    const glitch::core::vector3d<float> maxEdge(position.X + size, position.Y + size,
                                                heightOffset + position.Z + size);
    glitch::core::aabbox3d<float> box(minEdge, maxEdge);
    GetVideoDriver();
    draw3DBoxBuffered(box, color);
}

// Queues one debug line: two positions, two colors and two indexes.
void GS3DStuff::draw3DLineBuffered(const glitch::core::vector3d<float> &start,
                                   const glitch::core::vector3d<float> &end, glitch::video::SColor color)
{
    BufferedLinePositions.push_back(start);
    BufferedLinePositions.push_back(end);
    addLineColor(color);
    addLineColor(color);
    addLineIndex(BufferedLineIndexes.size());
    addLineIndex(BufferedLineIndexes.size());
}

void GS3DStuff::draw3DLineBuffered(const glitch::core::vector3d<float> &start,
                                   const glitch::core::vector3d<float> &end, glitch::video::SColor startColor,
                                   glitch::video::SColor endColor)
{
    BufferedLinePositions.push_back(start);
    BufferedLinePositions.push_back(end);
    addLineColor(startColor);
    addLineColor(endColor);
    addLineIndex(BufferedLineIndexes.size());
    addLineIndex(BufferedLineIndexes.size());
}

void GS3DStuff::draw3DBoxBuffered(const glitch::core::aabbox3d<float>& box,
                                  glitch::video::SColor color)
{
    glitch::core::vector3d<float> edges[8];
    box.getEdges(edges);

    draw3DLineBuffered(edges[0], edges[1], color);
    draw3DLineBuffered(edges[0], edges[2], color);
    draw3DLineBuffered(edges[0], edges[4], color);
    draw3DLineBuffered(edges[1], edges[3], color);
    draw3DLineBuffered(edges[1], edges[5], color);
    draw3DLineBuffered(edges[2], edges[3], color);
    draw3DLineBuffered(edges[2], edges[6], color);
    draw3DLineBuffered(edges[3], edges[7], color);
    draw3DLineBuffered(edges[4], edges[5], color);
    draw3DLineBuffered(edges[4], edges[6], color);
    draw3DLineBuffered(edges[5], edges[7], color);
    draw3DLineBuffered(edges[6], edges[7], color);
}

// Draws the queued lines in batches of 65536 indexes, then empties the buffers.
void GS3DStuff::flushBufferedLines()
{
    glitch::video::IVideoDriver *driver = GetVideoDriver();
    if (BufferedLineColor.size() != 0) {
        glitch::video::CMaterialRendererManager *materials = driver->materials;
        {
            const boost::intrusive_ptr<glitch::video::CMaterial> material =
                materials->getMaterialInstance(materials->getSolidRenderer(), true);
            driver->setMaterial(material, material.get() ? material->getTechnique() : 0xff, 0);
        }
        const int last = (BufferedLineIndexes.size() - 1) >> 16;
        for (int i = 0; i <= last; ++i)
            driver->drawLines(&BufferedLinePositions[i * 0x10000], &BufferedLineIndexes[i * 0x10000],
                              &BufferedLineColor[i * 0x10000], (i == last ? BufferedLineIndexes.size() & 0xffff : 0x10000), (i == last ? BufferedLineIndexes.size() & 0xffff : 0x10000) / 2);
    }
    clearPositions(BufferedLinePositions, glitch::core::vector3d<float>());
    clearColors(glitch::video::SColor(0, 0, 0, 0));
    clearIndexes(BufferedLineIndexes, 0);
}

glitch::scene::ISceneNode *GS3DStuff::parseSceneNodeForLOD(glitch::scene::ISceneNode *node, LODSceneNode *)
{
    return node;
}

// Copies the value of a "name = value;" line.
bool GS3DStuff::getProperty(const void *properties, const char *name, char *output)
{
    if (!properties)
        return false;
    const char *text = *static_cast<const char *const *>(properties);
    const char *found = strstr(text, name);
    if (!found)
        return false;
    const char *end = strchr(found, ';');
    if (!end) {
        end = strchr(found, '\n');
        if (!end)
            end = text + strlen(text);
    }
    const char *value = strchr(found, '=') + 1;
    int length = end - value;
    memcpy(output, value, length);
    output[length + 1] = 0;
    return true;
}

void GS3DStuff::forceDespawn(LevelObject *object)
{
    gom->disable(object, false);
}

// Despawns every object of the type that is not in use by the player.
void GS3DStuff::forceDespawn(int type)
{
    LevelObject *object = gom->GetFirst(0);
    Player *player = Player::s_player;
    while (object) {
        if (type == object->getType() && ((object->isActor() && (object->flags & 0x800)) || (!object->isActor() && (object->flags & 0x890))) && !(object == player->moveTarget || object == player->stealVehicle || object == player->lastUsedVehicle)) {
            object = gom->disable(object, false);
        } else {
            object = object->next;
        }
    }
}

void GS3DStuff::loadCityGameObjects(const WorldDescriptor &descriptor, bool spawnPointsOnly)
{
    if (descriptor.objects.size() != 0)
        World::sWorld.AddFromDescriptor(reinterpret_cast<const Structs::WorldDescriptor &>(descriptor),
                                        spawnPointsOnly);
}

void GS3DStuff::SetCurrentOrientation(glitch::video::E_ORIENTATION orientation)
{
    s_orientation = orientation;
    GetVideoDriver()->setOrientation(s_orientation == glitch::video::EOO_2 ? glitch::video::EOO_2
                                                                           : glitch::video::EOO_0);
}

void GS3DStuff::updateStreaming(const glitch::scene::SViewFrustum *, glitch::core::vector3d<float> &) {}

bool GS3DStuff::isStreaming()
{
    return s_streamingState != 0;
}

void GS3DStuff::streamingInit()
{
    s_streamingState = 3;
    s_streamingTimer = 0;
    s_streamingDuration = 200;
    CHudManager::getInstance()->deactivateScreen();
    CHudManager::getInstance()->lock();
}

// Fades the screen out and in around a streaming pause.
void GS3DStuff::streamingDraw2d()
{
    int alpha;
    switch (s_streamingState) {
    case 2:
        alpha = 255;
        goto draw;
    case 3:
        alpha = (-255 * s_streamingTimer) / s_streamingDuration + 255;
        break;
    case 1:
        alpha = (255 * s_streamingTimer) / s_streamingDuration;
        break;
    default:
        return;
    }
    if (alpha <= 0)
        return;

draw:
    Application *application = Application::GetInstance();
    glitch::video::C2DDriver *driver = application->device->driver2D;
    int width, height;
    application->GetScreenDimensions(width, height);
    driver->draw2DRectangle(glitch::video::SColor(alpha, 0, 0, 0), glitch::core::rect<int>(0, 0, width, height), 0);
    MenuMgr::getInstance()->inGameText->render();
}

// Loads the map of a location and moves the player's followers and the interface there.
void GS3DStuff::SwitchLocation(int location)
{
    if (currentLocation == location)
        return;
    const Structs::Location &target = World::sWorld.GetLocation(location);
    const Structs::Location &city = World::sWorld.GetLocation(2);
    Map::loadMap(target, location);
    Map::loadMap(city, 2);
    Map::initMap(Map::getMap(location));
    CHudManager::getInstance()->setMinimap(Map::getMap(location));
    GPSManager::getInstance()->setMap(Map::getMap(location));
    if (target.isInterior) {
        CameraManager::getInstance()->setFollowMode(FollowCamera::FOLLOW_MODE_1);
        DayTime::Get()->isInterior = true;
        LevelObject *spawn = GameObjectManager::sGom.GetGameObjectByName(target.spawn, false);
        if (spawn) {
            MenuMgr::getInstance()->isInterior = true;
            MenuMgr::getInstance()->setMapPosition(true, spawn->getPosition());
        }
    } else {
        CameraManager::getInstance()->setFollowMode(FollowCamera::FOLLOW_MODE_0);
        DayTime::Get()->isInterior = false;
        MenuMgr::getInstance()->isInterior = false;
        MenuMgr::getInstance()->setMapPosition(false);
    }
    currentLocation = location;
    Player::s_player->toggleFollowersVisibility(target.hasFollowers);
}

int GS3DStuff::GetCurrentLocation()
{
    return currentLocation;
}

void GS3DStuff::UpdateCubeMapShader(CubeMapValues &values)
{
    GetVideoDriver()->globalParameters->setParameterCvt(GetVideoDriver()->globalParameters->getId("cubeMapMinRef"), 0,
                                                        values.minimum);
    GetVideoDriver()->globalParameters->setParameterCvt(GetVideoDriver()->globalParameters->getId("cubeMapMaxRef"), 0,
                                                        values.maximum);
    GetVideoDriver()->globalParameters->setParameter(
        GetVideoDriver()->globalParameters->getId("cubeMapFresnelPower"), 0, values.fresnelPower);
    GetVideoDriver()->globalParameters->setParameter(
        GetVideoDriver()->globalParameters->getId("cubeMapGlareFactor"), 0, values.glareFactor);
}

void GS3DStuff::UpdateGroundShader()
{
    GetVideoDriver()->globalParameters->setParameter(GetVideoDriver()->globalParameters->getId("GroundSpecFactor"), 0,
                                                     g_GroundSpecFactor);
}

void GS3DStuff::UpdateSpecFactors()
{
    g_GroundSpecFactor = gPhonePerf->hasReducedSpecular ? 1.5f : 3.0f;
    UpdateGroundShader();
}

bool GS3DStuff::isInGame()
{
    if (ScriptManager::getInstance()->isInCinematic() || ScriptManager::getInstance()->unknown_53c ||
        ScriptManager::s_fadeIntensity == 255 || ScriptManager::s_loadingDisplayed)
        return false;
    return !isStreaming();
}

glitch::video::E_ORIENTATION GS3DStuff::getDefaultOrientation()
{
    return glitch::video::EOO_3;
}

glitch::video::E_ORIENTATION GS3DStuff::GetCurrentOrientation()
{
    return s_orientation;
}
