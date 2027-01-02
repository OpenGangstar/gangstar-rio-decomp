// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param large-unit-insns=1000 --param inline-unit-growth=0
// The two parameters are fitted: they stand for the limits that the whole retail file reached, so that the second
// normalize() stays a call. Without them the function has 4,180 bytes.
// Not matching yet: 4,096 bytes, retail has 4,104. The thunk matches, and the frame has the same size. Sections:
//   +0x000..0x3a4 safe area, position on the map, rotation, clip, Map::draw: exact
//   +0x3a4..0x5e0 GPS path: exact
//   +0x5e0..0x6f8 frame, north marker: same calls; retail keeps the address of the object's position in r11, ours keeps
//                 the offset of sGom there
//   +0x6f8..0x8b8 loop over the tracked objects: same shape, other registers. The missing 8 bytes are here and in the
//                 cold part: retail loads the offset of sGom from the stack.
//   +0x8b8..0xa40 heading and marker: exact but for the order of the operands of four fmacs
//   +0xa40..0x1008 cold blocks: the lower limits of the two cosines agree. Retail then has drawGPS, the assertion, the
//                 two creations of the singleton with the second screen between them; ours has other places for those.
// Why: a cold block goes to the place that its frequency gives it. The assertion counts 30 here, the second screen 38
// and the two creations 119 and 43; retail needs both creations below the assertion, so its loop is colder.
// Proved in round 11: the loop tests its end first in the body (order of the operands of the compare), and the tests of
// the vehicle and of the unlock condition are inline helpers (place of the second cosine limit). Their names are inferred.
// Tried in round 11: 9 sets of instances and flags, 11 forms of the scissor edge, 13 of the products and the heading,
// 6 of the vehicle test, 10 of the icon and condition tests, 8 of the wanted level and GPS tests. No form of the
// scissor edge changes its order.
// Round 16, three attempts (14, 24 and 35 forms): the position of the GPS path is accumulated in one vector, which made
// the section at +0x3a4 exact. No effect on the operands at +0x8b8: the order of the two dot products, six forms of the
// heading and three of the marker's position. Six forms of the loop's end test do not settle the loop.
// Round 17, one attempt (16 forms): a while loop that advances the iterator in front of every "continue" has 4,100 bytes,
// but far more instructions differ (465 against 134).
// Reused from gangstar-mv-decomp (src/game/hud/MiniMap.cpp) and adapted to Rio.
extern "C" float sqrtf(float);
extern "C" double sqrt(double);
extern "C" double acos(double);
extern "C" double sin(double);
extern "C" double cos(double);
extern "C" double pow(double, double);

const double DEGTORAD64 = 0.017453292519943295;

#define GAME_VECTOR_GROWTH
#include "../../src/game/core/LibraryContainers.h"

extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);

inline void *operator new(__SIZE_TYPE__ size, const char *file, int line, int hint)
{
    return CustomAlloc(size, file, line, hint);
}

namespace boost {

template <typename T>
class intrusive_ptr {
public:
    T *operator->() const
    {
        if (!(px != 0))
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__,
                "px != 0");
        return px;
    }

private:
    T *px;
};

}

namespace glf {
struct Rtti;
}

namespace glitch {
namespace core {

template <typename T>
struct vector2d {
    vector2d() : X(0), Y(0) {}
    vector2d(T x, T y) : X(x), Y(y) {}
    vector2d(const vector2d &other) : X(other.X), Y(other.Y) {}
    vector2d &operator=(const vector2d &other)
    {
        X = other.X;
        Y = other.Y;
        return *this;
    }
    void rotateBy(double degrees, const vector2d &center)
    {
        degrees *= DEGTORAD64;
        const T cosine = static_cast<T>(cos(degrees));
        const T sine = static_cast<T>(sin(degrees));
        X -= center.X;
        Y -= center.Y;
        const T x = X * cosine - Y * sine;
        const T y = X * sine + Y * cosine;
        X = x + center.X;
        Y = y + center.Y;
    }

    T X, Y;
};

template <typename T>
struct vector3d {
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
    T dotProduct(const vector3d &other) const { return X * other.X + Y * other.Y + Z * other.Z; }
    T getLength() const { return sqrtf(X * X + Y * Y + Z * Z); }
    vector3d &normalize()
    {
        const T length = X * X + Y * Y + Z * Z;
        if (length == 0)
            return *this;
        const T inverse = 1.0f / sqrtf(length);
        X *= inverse;
        Y *= inverse;
        Z *= inverse;
        return *this;
    }
    void rotateXYBy(double degrees, const vector3d &center)
    {
        degrees *= DEGTORAD64;
        const T cosine = static_cast<T>(cos(degrees));
        const T sine = static_cast<T>(sin(degrees));
        X -= center.X;
        Y -= center.Y;
        const T x = X * cosine - Y * sine;
        const T y = X * sine + Y * cosine;
        X = x + center.X;
        Y = y + center.Y;
    }

    T X, Y, Z;
};

template <typename T>
struct rect {
    rect() {}
    rect(T left, T top, T right, T bottom) : UpperLeftCorner(left, top), LowerRightCorner(right, bottom) {}
    vector2d<T> UpperLeftCorner;
    vector2d<T> LowerRightCorner;
    T getWidth() const { return LowerRightCorner.X - UpperLeftCorner.X; }
    T getHeight() const { return LowerRightCorner.Y - UpperLeftCorner.Y; }
};

class quaternion;

}

namespace scene {
class ISceneNode;
}

namespace video {

// Partial layouts.
class ITexture {
public:
    const core::vector2d<int> &getSize() const { return size; }

private:
    unsigned char unknown_00[24];
    core::vector2d<int> size; // +0x18
};

class IRenderTarget {
public:
    const core::rect<int> &getViewport() const { return viewport; }

private:
    unsigned char unknown_00[20];
    core::rect<int> viewport; // +0x14
};

class IVideoDriver {
public:
    const boost::intrusive_ptr<IRenderTarget> &getCurrentRenderTarget() const { return render_targets.back(); }

private:
    unsigned char unknown_00[176];
    std::vector<boost::intrusive_ptr<IRenderTarget>, GameAllocator<boost::intrusive_ptr<IRenderTarget> > >
        render_targets; // +0xb0
};

}

namespace collada {
class CColladaFactory;
}
}

namespace Structs {
struct GameObjectBasic;
}

class b2Body;

class LevelObject;
class Character;

// The two bases own the virtual tables at +0 and +4; their retail names are not known.
class LevelObjectInterface {
public:
    virtual const glf::Rtti * GetRtti() const;
};

class LevelObjectListener {
public:
    virtual void notify(int, LevelObject *);
};

// Virtual functions follow the retail table. Return types that this file does not use are void.
class LevelObject : public LevelObjectInterface, public LevelObjectListener {
public:
    virtual glitch::scene::ISceneNode * grabSceneNode(int, void***, bool);
    virtual void dropSceneNode();
    virtual void setupSceneNode(int, glitch::scene::ISceneNode*, int, void**);
    virtual void enable();
    virtual void disable();
    virtual ~LevelObject();
    virtual void Release();
    virtual void getProperty(int) const;
    virtual void setProperty(int, int);
    virtual bool isTaggedForKill() const;
    virtual void notify(int, LevelObject*);
    virtual void getTargetingOffset() const;
    virtual void loadSceneNode(bool);
    virtual void WarmUp();
    virtual void OnSpawn();
    virtual void OnDespawn();
    virtual void setSpawnType(int);
    virtual void getSpawnType();
    virtual void getReputationReward() const;
    virtual void getHighlightOffset() const;
    virtual void GetMeshID() const;
    virtual void GetMatID() const;
    virtual void GetTriID() const;
    virtual void GetTriUID() const;
    virtual void IsVisible() const;
    virtual glitch::core::vector3d<float> GetPosition() const;
    virtual void GetRotation() const;
    virtual void GetRight() const;
    virtual glitch::core::vector3d<float> GetFront() const;
    virtual void SetPosition(glitch::core::vector3d<float> const&);
    virtual void SetRotation(glitch::core::vector3d<float> const&);
    virtual void SetRotation(glitch::core::quaternion const&);
    virtual void moveTo(LevelObject*);
    virtual b2Body * getBody() const;
    virtual void getMaxHealth() const;
    virtual void getHealth() const;
    virtual bool isDead() const;
    virtual void isAlive() const;
    virtual float getSpeed() const;
    virtual void getLinearVelocity() const;
    virtual void getHeight() const;
    virtual void getLockScale() const;
    virtual void getLockOffset() const;
    virtual void notifyTargeted(bool, Character*);
    virtual void getSkinMesh();
    virtual void getBoundingBox();
    virtual void Update(int);
    virtual void Stop();
    virtual void init();
    virtual void clean();
    virtual void applyDamage(int, int, LevelObject*, int);
    virtual void debug(glitch::video::IVideoDriver*);
    virtual void playSFX(int);
    virtual void hide(bool);
    virtual void show(bool);
    virtual void notifyDespawned(LevelObject*);
    virtual void getSunOcclusion();
    virtual void updateSunOcclusion();
    virtual void onSetLod(unsigned char);
    virtual void hasLod() const;
    virtual void canDelete() const;
    virtual void addToDebugger();
    virtual void removeFromDebugger();
    int getMapIcon() const;
    bool hasSceneNode() const { return scene_node != 0; }
    bool isVehicle() const { return info->is_vehicle; }
    int getCategory() const { return info->category; }
    int getMetatype() const { return metatype; }
    bool isShownOnMap() const { return flags & 0x20; }

private:
    // Partial layout; the meaning of the byte is inferred from cleanCarForMapTracking.
    struct Info {
        unsigned char unknown_00[16];
        int category; // +0x10
        unsigned char unknown_14[12];
        bool is_vehicle;
    };

    unsigned int flags;                    // +0x08
    unsigned char unknown_0c[24];
    glitch::scene::ISceneNode *scene_node; // +0x24
    unsigned char unknown_28[36];
    Info *info;                            // +0x4c
    int metatype;                          // +0x50
};

namespace std {

// The parts of the libstdc++ list and vector that this file uses.
struct _List_node_base {
    _List_node_base *_M_next;
    _List_node_base *_M_prev;

    void hook(_List_node_base *position); // Unnamed in retail.
    void unhook();                        // Unnamed in retail.
};

template <typename T>
struct _List_node : public _List_node_base {
    T _M_data;
};

template <typename T>
struct _List_iterator {
    typedef _List_node<T> _Node;

    explicit _List_iterator(_List_node_base *node) : _M_node(node) {}
    T &operator*() const { return static_cast<_Node *>(_M_node)->_M_data; }
    T *operator->() const { return &static_cast<_Node *>(_M_node)->_M_data; }
    _List_iterator &operator++()
    {
        _M_node = _M_node->_M_next;
        return *this;
    }
    bool operator==(const _List_iterator &other) const { return _M_node == other._M_node; }
    bool operator!=(const _List_iterator &other) const { return _M_node != other._M_node; }

    _List_node_base *_M_node;
};

template <typename T, typename Alloc>
class _List_base {
protected:
    struct _List_impl : public Alloc {
        _List_node_base _M_node;
    };

    _List_base() { _M_init(); }
    ~_List_base() { _M_clear(); }

    _List_node<T> *_M_get_node() { return static_cast<_List_node<T> *>(CustomAlloc(sizeof(_List_node<T>))); }
    void _M_put_node(_List_node<T> *node) { CustomFree(node, 0); }

    void _M_init()
    {
        _M_impl._M_node._M_next = &_M_impl._M_node;
        _M_impl._M_node._M_prev = &_M_impl._M_node;
    }

    void _M_clear();

    _List_impl _M_impl;
};

template <typename T, typename Alloc>
inline void _List_base<T, Alloc>::_M_clear()
{
    _List_node<T> *current = static_cast<_List_node<T> *>(_M_impl._M_node._M_next);
    while (current != &_M_impl._M_node) {
        _List_node<T> *released = current;
        current = static_cast<_List_node<T> *>(current->_M_next);
        _M_put_node(released);
    }
}

template <typename T, typename Alloc>
class list : protected _List_base<T, Alloc> {
    typedef _List_base<T, Alloc> Base;
    using Base::_M_impl;

public:
    typedef _List_iterator<T> iterator;
    typedef _List_iterator<T> const_iterator;

    iterator begin() { return iterator(_M_impl._M_node._M_next); }
    iterator end() { return iterator(&_M_impl._M_node); }
    const_iterator begin() const { return const_iterator(_M_impl._M_node._M_next); }
    const_iterator end() const { return const_iterator(const_cast<_List_node_base *>(&_M_impl._M_node)); }
    void push_back(const T &value) { _M_insert(end(), value); }
    iterator erase(iterator position)
    {
        iterator following(position._M_node->_M_next);
        _M_erase(position);
        return following;
    }
    void clear()
    {
        Base::_M_clear();
        Base::_M_init();
    }

private:
    _List_node<T> *_M_create_node(const T &value)
    {
        _List_node<T> *node = this->_M_get_node();
        ::new (static_cast<void *>(&node->_M_data)) T(value);
        return node;
    }
    void _M_insert(iterator position, const T &value)
    {
        _List_node<T> *node = _M_create_node(value);
        node->hook(position._M_node);
    }
    void _M_erase(iterator position)
    {
        position._M_node->unhook();
        _List_node<T> *node = static_cast<_List_node<T> *>(position._M_node);
        this->_M_put_node(node);
    }
};

}

// Sprite data holds its 16-bit fields without alignment.
struct __attribute__((packed)) SpriteFrame {
    unsigned char unknown_00[20];
    short first_module;
};

struct __attribute__((packed)) SpriteFrameModule {
    unsigned short module;
    short x;
    short y;
};

struct __attribute__((packed)) SpriteModule {
    unsigned char unknown_00[6];
    short width;
    short height;
};

class ASprite {
public:
    const SpriteFrame *GetFrame(int frame) const;
    const SpriteFrameModule *GetFModule(int index) const;
    const SpriteModule *GetModule(int module) const;
    void PaintFrame(int frame, int x, int y, int flags) const;
    float getScale() const { return scale; }

private:
    int unknown_00[2];
    float scale; // +0x08
};

class AnimObject {
public:
    AnimObject();
    ~AnimObject();
    void SetAnim(int animation);
    void UpdateFrame(float elapsed);
    void SetPosition(float x, float y, float z);
    void Draw();
    void setSprite(ASprite *sprite_) { sprite = sprite_; }
    int getAnimation() const { return animation; }

private:
    int unknown_00[4];
    int animation; // +0x10
    int unknown_14[5];
    ASprite *sprite;
};

class TargetMarker {
public:
    static TargetMarker *getInstance();

    TargetMarker();
    ~TargetMarker();
    void init(ASprite *sprite, int marker_frame, int target_frame);
    void draw() const;
    void setAngle(float angle_) { angle = angle_; }
    void setPosition(const glitch::core::vector2d<int> &position_)
    {
        position.X = position_.X;
        position.Y = position_.Y;
    }

private:
    ASprite *sprite;
    int frame;
    float angle; // +0x08
    float unknown_0c;
    bool enabled;
    glitch::core::vector2d<int> position; // +0x14
};

class CameraManager {
public:
    static CameraManager *getInstance();
    glitch::core::vector3d<float> getLookAt() const;
    const glitch::core::vector3d<float> &getPosition() const;
};

class Map {
public:
    void draw();
    float getPixelsPerUnit() const { return pixels_per_unit; }

    boost::intrusive_ptr<glitch::video::ITexture> texture;
    float rotation;                             // +0x04
    float zoom;                                 // +0x08
    bool is_interior;
    glitch::core::vector2d<float> center;       // +0x10
    glitch::core::vector2d<int> position;       // +0x18
    glitch::core::rect<int> source;             // +0x20
    glitch::core::rect<float> world_coordinates; // +0x30
    glitch::core::vector2d<float> origin;
    float pixels_per_unit;                      // +0x48
};

namespace Structs {

// Partial layout.
struct GameObject {
    unsigned char unknown_00[16];
    int category; // +0x10
    unsigned char unknown_14[16];
    std::vector<int, GameAllocator<int> > unlock_conditions; // +0x24, the name is inferred.
    unsigned char unknown_30[8];
};

}

class GameObjectManager {
public:
    static bool isJetpack(int metatype);
    int getCategory(int metatype) const { return infos[metatype].category; }

    static GameObjectManager sGom;

    int unknown_00[4];
    Structs::GameObject *infos; // +0x10
};

class WantedLevelManager {
public:
    WantedLevelManager();
    static WantedLevelManager *getInstance()
    {
        if (!sWlm)
            sWlm = new ("../../sources/Game/AI/WantedLevelManager.h", 133, 1) WantedLevelManager;
        return sWlm;
    }
    int getWantedLevel() const { return wanted_level; }

private:
    int unknown_00;
    int wanted_level;
    unsigned char unknown_08[120];

    static WantedLevelManager *sWlm;
};

class Item : public LevelObject {
public:
    bool unlocked() const;
};

class Application {
public:
    static Application *GetInstance() { return s_application; }
    bool IsSecondScreenOn() const;
    bool IsRenderingOnSecondScreen() const;
    void GetSecondScreenSafeArea(int &x, int &y) const;

    static Application *s_application;
};

class CHudManager {
public:
    static CHudManager *getInstance();

    int unknown_00[10];
    float scale_x; // +0x28
    float scale_y; // +0x2c
};

glitch::video::IVideoDriver *GetVideoDriver();

// The objects with map icon 38 that were drawn last.
extern std::vector<LevelObject *, GameAllocator<LevelObject *> > s_loH;

class GPS {
public:
    bool isGPSEnabled() const;
};

class Vehicle;

class Player : public LevelObject {
public:
    // Virtual functions that this file does not name.
    virtual void unknown_65();
    virtual void unknown_66();
    virtual void unknown_67();
    virtual void unknown_68();
    virtual void unknown_69();
    virtual void unknown_70();
    virtual void unknown_71();
    virtual void unknown_72();
    virtual void unknown_73();
    virtual void unknown_74();
    virtual void unknown_75();
    virtual void unknown_76();
    virtual void unknown_77();
    virtual void unknown_78();
    virtual void unknown_79();
    virtual LevelObject *getVehicle() const;
    static Player *s_player;
};

// The function at +0x1d8 of the virtual table; only the entry matters here.
class Jetpack : public LevelObject {
public:
    virtual void unknown_65();
    virtual void unknown_66();
    virtual void unknown_67();
    virtual void unknown_68();
    virtual void unknown_69();
    virtual void unknown_70();
    virtual void unknown_71();
    virtual void unknown_72();
    virtual void unknown_73();
    virtual void unknown_74();
    virtual void unknown_75();
    virtual void unknown_76();
    virtual void unknown_77();
    virtual void unknown_78();
    virtual void unknown_79();
    virtual void unknown_80();
    virtual void unknown_81();
    virtual void unknown_82();
    virtual void unknown_83();
    virtual void unknown_84();
    virtual void unknown_85();
    virtual void unknown_86();
    virtual void unknown_87();
    virtual void unknown_88();
    virtual void unknown_89();
    virtual void unknown_90();
    virtual void unknown_91();
    virtual void unknown_92();
    virtual void unknown_93();
    virtual void unknown_94();
    virtual void unknown_95();
    virtual void unknown_96();
    virtual void unknown_97();
    virtual void unknown_98();
    virtual void unknown_99();
    virtual void unknown_100();
    virtual void unknown_101();
    virtual void unknown_102();
    virtual void unknown_103();
    virtual void unknown_104();
    virtual void unknown_105();
    virtual void unknown_106();
    virtual void unknown_107();
    virtual void unknown_108();
    virtual void unknown_109();
    virtual void unknown_110();
    virtual void unknown_111();
    virtual void unknown_112();
    virtual void unknown_113();
    virtual void unknown_114();
    virtual void unknown_115();
    virtual void unknown_116();
    virtual void unknown_117();
    virtual glitch::core::vector3d<float> Get2DFront() const;
};

class GPSManager {
public:
    static GPSManager *getInstance();
    void drawGPS();
    bool isEnabled() const { return mission_gps->isGPSEnabled() || manual_gps->isGPSEnabled(); }

    GPS *mission_gps;
    GPS *manual_gps;
    Map *map;
    int unknown_0c;
    glitch::core::vector2d<float> center;   // +0x10
    glitch::core::vector2d<float> position; // +0x18
    glitch::core::vector2d<float> scale;    // +0x20
    float angle;                            // +0x28
    bool use_scissor;                       // +0x2c
    glitch::core::rect<int> scissor;        // +0x30
};

namespace EvVButton {
namespace ButtonType {
enum Type { MINI_MAP = 15 };
}
}

struct HudTouchRegion {
    glitch::core::vector2d<float> upper_left;
    glitch::core::vector2d<float> lower_right;
};

class IUpdatable {
public:
    virtual ~IUpdatable() {}
    virtual void update(double elapsed) = 0;
    virtual bool canUpdate() const = 0;
};

class IDrawable {
public:
    virtual ~IDrawable() {}
    virtual void draw() const = 0;
    virtual void draw2d() const = 0;
    virtual int getDrawingLayer() const = 0;
    virtual bool canDraw() const = 0;

private:
    int unknown_04;
};

class ITouchable { // The name is inferred.
public:
    virtual void processTouch(long touch) = 0;
    virtual void processTouchRelease() = 0;
    virtual bool isUsed() const = 0;
};

class HudElement : public IUpdatable, public IDrawable, public ITouchable {
public:
    HudElement(ASprite *sprite, int frame, bool hand);
    virtual ~HudElement();
    virtual void update(double elapsed);
    virtual bool canUpdate() const;
    virtual void hide();
    virtual void show();
    virtual bool isVisible() const;
    virtual bool isBlinking() const;
    virtual bool isLocked() const;
    virtual HudTouchRegion getTouchRegion();
    virtual void reset();
    virtual void setHand(bool hand);
    virtual void processTouch(long touch);
    virtual void processTouchRelease();
    virtual bool isUsed() const;
    virtual void setUsed(bool used);
    virtual void draw() const;
    virtual void draw2d() const;
    virtual int getDrawingLayer() const;
    virtual bool canDraw() const;

protected:
    enum { VISIBLE = 1 };

    unsigned char unknown_10[20];
    unsigned int flags;          // +0x24
    int unknown_28;
    ASprite *sprite;             // +0x2c
    int frame;                   // +0x30
    unsigned char unknown_34[36];
    HudTouchRegion touch_region; // +0x58
};

class VirtualButton : public HudElement {
public:
    VirtualButton(ASprite *sprite, int frame, EvVButton::ButtonType::Type type, bool hand,
                  void (*update_callback)(void *), void (*draw_callback)(const void *));
    virtual ~VirtualButton() {}
    virtual void update(double elapsed);
    virtual void processTouch(long touch);
    virtual void processTouchRelease();
    virtual void draw2d() const;

private:
    int unknown_68[5];
};

// Something that the map shows: an object, or a fixed position when the object is zero.
struct TrackedObject {
    TrackedObject(LevelObject *object_, AnimObject *icon_, bool animated_)
        : position(0.0f, 0.0f, 0.0f), object(object_), icon(icon_), animated(animated_)
    {
    }
    TrackedObject(const glitch::core::vector3d<float> &position_, AnimObject *icon_, bool animated_)
        : position(position_), object(0), icon(icon_), animated(animated_)
    {
    }

    glitch::core::vector3d<float> position;
    LevelObject *object;
    AnimObject *icon;
    bool animated;
};

class MiniMap : public VirtualButton {
public:
    MiniMap(ASprite *sprite, int frame, int marker_frame, int target_frame, int north_frame);
    virtual ~MiniMap();
    virtual void update(double elapsed);
    virtual void draw2d() const;
    void registerForMapTracking(LevelObject *object, bool animated);
    void registerForMapTracking(glitch::core::vector3d<float> position, int icon, bool animated);
    void deregisterAllForMapTracking();
    void deregisterForMapTracking(int icon);
    void cleanCarForMapTracking();
    void deregisterForMapTracking(LevelObject *object);
    void setMap(Map *map);

private:
    enum { NO_ICON = -1, MISSION_ICON = 36, STORY_MISSION_ICON = 41 };
    enum { COMMAND_STORY_WAIT_CHECKPOINT = 207, COMMAND_END = 261 }; // The second name is inferred.

    typedef std::list<TrackedObject, GameAllocator<TrackedObject> > TrackedObjectList;

    glitch::core::vector2d<int> _calculateXYOffset(const glitch::core::vector3d<float> &position,
        const glitch::core::rect<int> &clip, bool north, bool special) const;
    bool _isOnBorder(glitch::core::vector2d<int> position) const;

    TrackedObjectList tracked_objects; // +0x7c
    LevelObject *followed_object;      // +0x84
    int icon_size;                     // +0x88
    float scale;                       // +0x8c
    int unknown_90;
    int unknown_94;
    int unknown_98;
    int unknown_9c;
    float minimum_speed;               // +0xa0
    float maximum_speed;               // +0xa4
    float minimum_scale;               // +0xa8
    float maximum_scale;               // +0xac
    int north_frame;                   // +0xb0
    Map *map;                          // +0xb4
};


inline float acosf(float x) { return static_cast<float>(acos(x)); }
inline float clampCosine(float value)
{
    if (value > 1.0f)
        value = 1.0f;
    else if (value < -1.0f)
        value = -1.0f;
    return value;
}

inline bool isCar(int metatype) { if (GameObjectManager::sGom.getCategory(metatype) == 4) return true; return false; }
inline bool isBike(int metatype) { if (GameObjectManager::sGom.getCategory(metatype) == 5) return true; return false; }
inline bool hasCondition(LevelObject *object)
{
    const std::vector<int, GameAllocator<int> > &conditions
        = GameObjectManager::sGom.infos[object->getMetatype()].unlock_conditions;
    return !conditions.empty() && conditions[0] >= 0;
}
inline float scaled(const float &factor, int value) { return factor * value; }
// Draws the map around the followed object, the GPS path, the north marker, the icons of the tracked objects and the
// marker that shows where the followed object faces.
void MiniMap::draw2d() const
{
    int safe_x = 0;
    int safe_y = 0;
    float scale_y = 1.0f;
    float scale_x = 1.0f;
    if (Application::GetInstance()->IsSecondScreenOn()) {
        const CHudManager *hud = CHudManager::getInstance();
        scale_x = hud->scale_x;
        scale_y = hud->scale_y;
        if (Application::GetInstance()->IsRenderingOnSecondScreen())
            Application::GetInstance()->GetSecondScreenSafeArea(safe_x, safe_y);
    }
    if (!followed_object || !(flags & VISIBLE) || !map || !followed_object->hasSceneNode())
        return;

    const float world_x = followed_object->GetPosition().X;
    const float world_y = followed_object->GetPosition().Y;
    const glitch::core::rect<float> &bounds = map->world_coordinates;
    const glitch::core::vector2d<float> map_position(
        (world_x - bounds.UpperLeftCorner.X) / (bounds.LowerRightCorner.X - bounds.UpperLeftCorner.X),
        1.0f - (world_y - bounds.UpperLeftCorner.Y) / (bounds.LowerRightCorner.Y - bounds.UpperLeftCorner.Y));
    const glitch::core::vector2d<int> &size = map->texture->getSize();
    const glitch::core::vector2d<float> image_position(map_position.X * size.X, map_position.Y * size.Y);
    const glitch::core::vector2d<int> pixel(
        static_cast<int>(image_position.X / scale_x), static_cast<int>(image_position.Y / scale_y));

    glitch::core::vector3d<float> direction = CameraManager::getInstance()->getLookAt();
    const glitch::core::vector3d<float> camera_position = CameraManager::getInstance()->getPosition();
    direction.X -= camera_position.X;
    direction.Y -= camera_position.Y;
    direction.Z = 0.0f;
    direction.normalize();
    float rotation = acos(clampCosine(direction.dotProduct(glitch::core::vector3d<float>(0.0f, 1.0f, 0.0f))));
    if (!(direction.X > 0.0f))
        rotation = -rotation;
    map->rotation = rotation;
    map->center = map_position;
    map->zoom = scale;

    const SpriteFrame *sprite_frame = sprite->GetFrame(frame);
    const SpriteFrameModule *frame_module = sprite->GetFModule(sprite_frame->first_module);
    const SpriteModule *module = sprite->GetModule(frame_module->module);
    const int x = frame_module->x;
    const int y = frame_module->y;
    const int width = module->width;
    const int height = module->height;
    const int inset = static_cast<int>(icon_size * sprite->getScale());
    const int left = pixel.X - (width >> 1);
    const int top = pixel.Y - (height >> 1);
    glitch::core::rect<int> clip;
    clip.UpperLeftCorner.X = static_cast<int>((left + inset) * scale_x);
    clip.UpperLeftCorner.Y = static_cast<int>((top + inset) * scale_y);
    clip.LowerRightCorner.X = static_cast<int>((width - inset + left) * scale_x);
    clip.LowerRightCorner.Y = static_cast<int>((height - inset + top) * scale_y);
    map->position = glitch::core::vector2d<int>(static_cast<int>((x + safe_x + inset) * scale_x),
        static_cast<int>((y + safe_y + inset) * scale_y));
    map->source = clip;
    map->draw();

    GPSManager *gps = GPSManager::getInstance();
    if (gps->mission_gps->isGPSEnabled() || gps->manual_gps->isGPSEnabled()) {
        glitch::core::vector3d<float> gps_direction = CameraManager::getInstance()->getLookAt();
        const glitch::core::vector3d<float> gps_camera_position = CameraManager::getInstance()->getPosition();
        gps_direction.X -= gps_camera_position.X;
        gps_direction.Y -= gps_camera_position.Y;
        gps_direction.Z = 0.0f;
        gps_direction.normalize();
        float gps_rotation
            = acos(clampCosine(gps_direction.dotProduct(glitch::core::vector3d<float>(0.0f, 1.0f, 0.0f))));
        if (!(gps_direction.X > 0.0f))
            gps_rotation = -gps_rotation;
        const glitch::core::vector3d<float> followed_position = followed_object->GetPosition();
        const float gps_scale = 1.0f / scale;
        glitch::core::vector2d<float> screen(-pixel.X, -pixel.Y);
        screen.X = screen.X * gps_scale * scale_x;
        screen.Y = screen.Y * gps_scale * scale_y;
        screen.X += (x + safe_x + width / 2) * scale_x;
        screen.Y += (y + safe_y + height / 2) * scale_y;
        int scissor_top;
        int scissor_bottom;
        if (Application::GetInstance()->IsRenderingOnSecondScreen()) {
            scissor_top = static_cast<int>(GetVideoDriver()->getCurrentRenderTarget()->getViewport().getHeight()
                - (y + height + safe_y - icon_size) * scale_y);
            scissor_bottom = static_cast<int>(GetVideoDriver()->getCurrentRenderTarget()->getViewport().getHeight()
                - (icon_size + safe_y + y) * scale_y);
        } else {
            scissor_top = static_cast<int>((safe_y + icon_size + y) * scale_y);
            scissor_bottom = static_cast<int>((y - icon_size + safe_y + height) * scale_y);
        }
        const glitch::core::rect<int> scissor(static_cast<int>((x + safe_x + icon_size) * scale_x), scissor_top,
            static_cast<int>((x + width + safe_x - icon_size) * scale_x), scissor_bottom);
        gps->scale = glitch::core::vector2d<float>(gps_scale, gps_scale);
        gps->angle = -gps_rotation;
        gps->center = image_position;
        gps->position = screen;
        gps->use_scissor = true;
        gps->scissor = scissor;
        const LevelObject *vehicle = Player::s_player->getVehicle();
        if (vehicle && (isCar(vehicle->getMetatype()) || isBike(vehicle->getMetatype()) || vehicle->getMetatype() == 5))
            gps->drawGPS();
    }
    sprite->PaintFrame(frame, safe_x, safe_y, 0);

    glitch::core::vector2d<int> offset
        = _calculateXYOffset(glitch::core::vector3d<float>(0.0f, 1.0f, 0.0f), clip, true, false);
    sprite->PaintFrame(north_frame, safe_x + offset.X, safe_y + offset.Y, 0);

    s_loH.clear();
    for (TrackedObjectList::const_iterator tracked = tracked_objects.begin();; ++tracked) {
        if (tracked == tracked_objects.end())
            break;
        LevelObject *object = tracked->object;
        if (object) {
            bool special = false;
            if (object->getMapIcon() != 38 && object->getMapIcon() != 44 && object->getMapIcon() != 34) {
                if (object->getCategory() == 22)
                    continue;
                if (hasCondition(object) && !object->isVehicle()
                    && WantedLevelManager::getInstance()->getWantedLevel() <= 0 && !object->isTaggedForKill())
                    continue;
            } else {
                if (object->getCategory() == 24 && object->getMetatype() == 367) {
                    if (WantedLevelManager::getInstance()->getWantedLevel() > 0
                        && static_cast<Item *>(object)->unlocked())
                        special = true;
                    else
                        continue;
                }
            }
            if (!object->hasSceneNode() && object->isVehicle())
                continue;
            if (object->getMapIcon() == 43 || object->getMapIcon() == 31 || object->getMapIcon() == 37
                || object->getMapIcon() == 40 || object->getMapIcon() == 44 || object->getMapIcon() == 30)
                special = true;
            offset = _calculateXYOffset(object->GetPosition(), clip, false, special);
        } else {
            offset = _calculateXYOffset(tracked->position, clip, false, false);
        }
        if (offset.X > 0 && offset.Y > 0) {
            AnimObject *icon = tracked->icon;
            icon->SetPosition(offset.X + safe_x, offset.Y + safe_y, 0.0f);
            icon->Draw();
            LevelObject *const drawn = tracked->object;
            if (drawn && drawn->getMapIcon() == 38)
                s_loH.push_back(drawn);
        }
    }

    glitch::core::vector3d<float> heading;
    if (GameObjectManager::sGom.getCategory(followed_object->getMetatype()) == 7)
        heading = direction;
    else if (GameObjectManager::isJetpack(followed_object->getMetatype()))
        heading = static_cast<Jetpack *>(followed_object)->Get2DFront();
    else
        heading = followed_object->GetFront();
    heading.Z = 0.0f;
    heading.normalize();
    float angle = acos(clampCosine(direction.dotProduct(heading) / (direction.getLength() * heading.getLength())));
    glitch::core::vector3d<float> rotated = direction;
    rotated.rotateXYBy(90.0, glitch::core::vector3d<float>(0.0f, 0.0f, 0.0f));
    if (rotated.dotProduct(heading) > 0.0f)
        angle = -angle;
    TargetMarker::getInstance()->setAngle(angle);
    const float center_x = scaled(scale_x, x + safe_x + width / 2);
    const float center_y = scaled(scale_y, y + safe_y + height / 2);
    TargetMarker::getInstance()->setPosition(
        glitch::core::vector2d<int>(static_cast<int>(center_x), static_cast<int>(center_y)));
    TargetMarker::getInstance()->draw();
}
