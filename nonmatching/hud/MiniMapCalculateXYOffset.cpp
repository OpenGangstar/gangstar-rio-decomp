// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Reused from gangstar-mv-decomp (src/game/hud/MiniMap.cpp) and adapted to Rio.
extern "C" float sqrtf(float);
extern "C" double sqrt(double);
extern "C" double acos(double);
extern "C" double sin(double);
extern "C" double cos(double);
extern "C" double pow(double, double);

const double DEGTORAD64 = 0.017453292519943295;

void *CustomAlloc(unsigned int size);
void *CustomAlloc(unsigned int size, const char *file, int line, int hint);

inline void *operator new(__SIZE_TYPE__ size, const char *file, int line, int hint)
{
    return CustomAlloc(size, file, line, hint);
}

inline void *operator new(__SIZE_TYPE__, void *pointer) throw() { return pointer; }

int exchangeAndAdd(volatile int *value, int amount); // Unnamed in retail.
void CustomFree(void *pointer, int hint);

template <typename T>
class GameAllocator {
};

namespace __gnu_cxx {

template <typename Iterator, typename Container>
class __normal_iterator {
public:
    explicit __normal_iterator(const Iterator &iterator) : current(iterator) {}
    __typeof__(*Iterator()) operator*() const { return *current; }
    __normal_iterator &operator++()
    {
        ++current;
        return *this;
    }
    const Iterator &base() const { return current; }

private:
    Iterator current;
};

template <typename Iterator, typename Container>
inline bool operator!=(const __normal_iterator<Iterator, Container> &a, const __normal_iterator<Iterator, Container> &b)
{
    return a.base() != b.base();
}

}

// The parts of the reference-counted libstdc++ string that this file uses.
namespace std {

template <typename Char>
struct char_traits {
    static __SIZE_TYPE__ length(const Char *text) { return __builtin_strlen(text); }
    static bool eq(const Char &a, const Char &b) { return a == b; }
    static const Char *find(const Char *text, __SIZE_TYPE__ count, const Char &character)
    {
        for (__SIZE_TYPE__ i = 0; i < count; ++i) {
            if (text[i] == character)
                return text + i;
        }
        return 0;
    }
    static int compare(const Char *a, const Char *b, __SIZE_TYPE__ count) { return __builtin_memcmp(a, b, count); }
};

template <typename Char, typename Traits, typename Alloc>
class basic_string {
    struct _Rep {
        static __SIZE_TYPE__ _S_empty_rep_storage[];

        void _M_dispose(const Alloc &)
        {
            if (__builtin_expect(this != reinterpret_cast<_Rep *>(&_S_empty_rep_storage), false)) {
                if (exchangeAndAdd(&references, -1) <= 0)
                    CustomFree(this, 0);
            }
        }

        __SIZE_TYPE__ length;
        __SIZE_TYPE__ capacity;
        int references;
    };

public:
    basic_string() : data(reinterpret_cast<Char *>(reinterpret_cast<_Rep *>(&_Rep::_S_empty_rep_storage) + 1)) {}
    basic_string(const Char *text, const Alloc &allocator = Alloc());
    ~basic_string() { (reinterpret_cast<_Rep *>(data) - 1)->_M_dispose(Alloc()); }
    const Char *c_str() const { return data; }
    __SIZE_TYPE__ size() const { return (reinterpret_cast<_Rep *>(data) - 1)->length; }
    __SIZE_TYPE__ find(Char character, __SIZE_TYPE__ position = 0, __SIZE_TYPE__ count = 1) const
    {
        for (; position < size(); ++position) {
            if (data[position] == character)
                return position;
        }
        return npos;
    }
    __SIZE_TYPE__ find(const Char *text, __SIZE_TYPE__ position, __SIZE_TYPE__ count) const
    {
        const __SIZE_TYPE__ length = size();
        const Char *characters = c_str();
        if (count == 0)
            return position <= length ? position : npos;
        if (count <= length) {
            for (; position <= length - count; ++position) {
                if (characters[position] == text[0]
                    && Traits::compare(characters + position + 1, text + 1, count - 1) == 0)
                    return position;
            }
        }
        return npos;
    }
    __SIZE_TYPE__ find(const Char *text, __SIZE_TYPE__ position = 0) const
    {
        return find(text, position, Traits::length(text));
    }

    static const __SIZE_TYPE__ npos = static_cast<__SIZE_TYPE__>(-1);

private:
    Char *data;
};

}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

namespace glf {
struct Rtti;
}

namespace glitch {
namespace core {

template <typename T>
struct vector2d {
    vector2d() {}
    vector2d(T x, T y) : X(x), Y(y) {}
    vector2d(const vector2d &other) : X(other.X), Y(other.Y) {}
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
    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d &other) : X(other.X), Y(other.Y), Z(other.Z) {}
    T dotProduct(const vector3d &other) const { return X * other.X + Y * other.Y + Z * other.Z; }
    T getLength() const { return sqrtf(X * X + Y * Y + Z * Z); }
    __attribute__((used)) vector3d &normalize()
    {
        const T length = X * X + Y * Y + Z * Z;
        if (length == 0)
            return *this;
        const T inverse = 1.0f / sqrtf(length);
        // Inferred: this loop is chosen for its effect on the estimates of GCC, which unrolls it completely.
        for (int i = 0; i < 3; ++i)
            (&X)[i] *= inverse;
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
class IVideoDriver;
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
    virtual void isTaggedForKill() const;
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
    virtual void GetFront() const;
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
    bool isShownOnMap() const { return flags & 0x20; }

private:
    // Partial layout; the meaning of the byte is inferred from cleanCarForMapTracking.
    struct Info {
        unsigned char unknown_00[32];
        bool is_vehicle;
    };

    unsigned int flags;                    // +0x08
    unsigned char unknown_0c[24];
    glitch::scene::ISceneNode *scene_node; // +0x24
    unsigned char unknown_28[36];
    Info *info;                            // +0x4c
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

    iterator begin() { return iterator(_M_impl._M_node._M_next); }
    iterator end() { return iterator(&_M_impl._M_node); }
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

template <typename T, typename Alloc>
class vector {
public:
    typedef __gnu_cxx::__normal_iterator<T *, vector> iterator;

    vector() : start(0), finish(0), end_of_storage(0) {}
    ~vector()
    {
        if (start)
            CustomFree(start, 0);
    }
    iterator begin() { return iterator(start); }
    iterator end() { return iterator(finish); }

private:
    T *start;
    T *finish;
    T *end_of_storage;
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
};

class AnimObject {
public:
    AnimObject();
    ~AnimObject();
    void SetAnim(int animation);
    void UpdateFrame(float elapsed);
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
    static TargetMarker *getInstance()
    {
        static TargetMarker map;
        return &map;
    }

    TargetMarker();
    ~TargetMarker();
    void init(ASprite *sprite, int marker_frame, int target_frame);

private:
    int unknown_00[8]; // The real size is not known.
};

class CameraManager {
public:
    static CameraManager *getInstance();
    glitch::core::vector3d<float> getLookAt() const;
    const glitch::core::vector3d<float> &getPosition() const;
};

class Map {
public:
    float getPixelsPerUnit() const { return pixels_per_unit; }

private:
    int unknown_00[18];
    float pixels_per_unit; // +0x48
};

class Player : public LevelObject {
public:
    static Player *s_player;
};

class GPSManager {
public:
    static GPSManager *getInstance();
    void update(const glitch::core::vector3d<float> &position, bool unknown);
};

class IScriptCommand {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void unknown_10();
    virtual void unknown_14();
    virtual void unknown_18();
    virtual void unknown_1c();
    virtual int getType() const;
};

namespace ScriptCommands {

class StoryWaitCheckpoint : public IScriptCommand {
public:
    const char *getCheckpointName() const;
};

}

class Script {
public:
    IScriptCommand *peekCommand(int index) const;
};

typedef std::vector<Script *, GameAllocator<Script *> > ScriptVector;

class ScriptManager {
public:
    static ScriptManager *getInstance();
    static LevelObject *findObject(const GameString &name);
    void getAvailableMissionScripts(ScriptVector &scripts, bool unknown) const;
    const char *getScriptName(const Script *script) const;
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

// Not matching: 2,076 bytes in both, 42 of 519 words differ. Sections of retail:
//   +0x000..0x130 size of the frame, camera direction: exact but for r7 (north) and r8 (width), which are swapped
//   +0x130..0x27c centred case, angle of an absolute position: same shape, other registers
//   +0x27c..0x2ac two cold blocks, the call of sqrtf and the lower limit of the cosine: exact since round 24
//   +0x2ac..0x818 angle of an object, point inside the map, point on the border: same shape, other registers
// Why: IRA gives the first register to the value with the higher frequency. "north" counts 2000 and "width" 2363
// here, so retail's width has fewer or colder uses. The two cold blocks tie at 2500.
// "used" on normalize() delays its expansion, which set the place of its call of sqrtf (201 words before that).
// Tried: 13 forms of the clamp and the angle helper, 8 of the centred case, 14 of the declarations (attempts 1 to 5 of
// round 11), and before that six orders of the four sizes and seven sets of flags.
// Round 12: "used" on clampCosine() leaves the two cold blocks in the wrong order.
// Round 16, four attempts (16 to 30 forms): both arms of "if (!north)" count 5000, so the call of sqrtf in the first arm
// and the lower limit of the cosine in the second tie at 2500. If the first arm were a little likelier, the two blocks
// would take retail's order and "width" would be used less often. Without effect or worse: the arms exchanged or apart,
// helpers for the second arm, five places for the centred case, five forms of the clamp, the removed test on "north"
// itself, and one __builtin_expect on any of fourteen tests (99% is too strong on "north").
// Round 14, 3 attempts, none better: 32 combinations of the forms of gangstar-mv-decomp, loops that scale the block
// frequencies (20 forms, diagnosis only), and a loop over the two axes of the offset, which changes the size. In the
// profile dump the two arms of "if (!north)" are even because both start with a call, and the two predictions cancel.
// Round 15, 3 attempts, none better: explicit instances of getLength(), rotateXYBy(), rotateBy() and normalize();
// forms of the clamp with statements without a call in front of either arm; and the calls of acos() behind the tests of
// the clamp. Each form left the same words different or changed the size.
// Round 24, 4 attempts (10, 39, 9 and 39 forms). A loop over the three parts in normalize(), which GCC unrolls
// completely, scales all frequencies. The two cold blocks then count 1604 and 1603 and take retail's order. Left are the
// exchanged registers of "north" and "width". The form of that loop matters: counting down or a do loop is worse. Loops in
// the constructors, copies, sums and lengths change the size or nothing. Same code: bools for the tests of the borders,
// of the distance and of the clamp. A bool for "north" moves the second arm in front of the first.
// Round 25, 5 attempts (15, 33, 34, 12 and 18 forms), none better. IRA's memory costs are 12,820 for "north" and 15,170 for
// "width", so width needs about a sixth less weight, or north more. As a diagnosis, __builtin_expect on each of 17 tests in
// either direction never exchanged r7 and r8. An unlikely first border case, an unlikely "special" or an unlikely point
// inside the map lower the cost of width to 14,040, 14,150 and 13,660. Same code: accessors for the size, width as a
// reference, bools and ints for "north", and the border cases left by break, continue or goto. Worse: every other order
// of the four sizes, sizes of type short, a second test of "north", and another number of passes of the loop in normalize().
// Places a position of the world on the map, or on the border of the map when it is too far away.
// Round 21, 4 attempts (searches of 25 to 48 forms), none better. Same code: "X = Y = Z = 0" in the constructors, a helper
// for the test of the borders, a helper for the angle of the second arm, a pure GetPosition(), an explicit instance of
// normalize(), and this function placed in the file of draw2d() with large-unit-insns=1700 or more. Worse: other forms of
// the centered case and of the second test of "centered", and lower limits for the growth of the unit.
glitch::core::vector2d<int> MiniMap::_calculateXYOffset(const glitch::core::vector3d<float> &position,
    const glitch::core::rect<int> &clip, bool north, bool special) const
{
    const float ratio = map->getPixelsPerUnit() / scale;
    glitch::core::vector2d<int> result(0, 0);
    const SpriteFrame *sprite_frame = sprite->GetFrame(frame);
    const SpriteFrameModule *frame_module = sprite->GetFModule(sprite_frame->first_module);
    const SpriteModule *module = sprite->GetModule(frame_module->module);
    const int origin_x = frame_module->x;
    const int origin_y = frame_module->y;
    const int width = module->width;
    const int height = module->height;

    glitch::core::vector3d<float> direction = CameraManager::getInstance()->getLookAt();
    const glitch::core::vector3d<float> camera_position = CameraManager::getInstance()->getPosition();
    direction.X -= camera_position.X;
    direction.Y -= camera_position.Y;
    direction.Z = 0.0f;
    direction.normalize();

    const float pi = 3.14159265f;
    const float half_pi = 1.57079633f;
    const float quarter_pi = 0.785398163f;
    const float three_quarter_pi = 2.35619449f;
    float angle;
    glitch::core::vector3d<float> offset;
    float length;
    bool centered = false;
    if (!north) {
        offset.X = position.X - followed_object->GetPosition().X;
        offset.Y = position.Y - followed_object->GetPosition().Y;
        offset.Z = 0.0f;
        length = offset.getLength();
        centered = length == 0.0f;
        if (centered) {
        show_center:
            result.X = origin_x + (width >> 1);
            result.Y = origin_y + (height >> 1);
            return result;
        }
        angle = acos(clampCosine(offset.dotProduct(direction) / (direction.getLength() * offset.getLength())));
        glitch::core::vector3d<float> rotated = direction;
        rotated.rotateXYBy(90.0, glitch::core::vector3d<float>(0.0f, 0.0f, 0.0f));
        if (offset.dotProduct(rotated) > 0.0f)
            angle = -angle;

        const float distance = ratio * length;
        const float radius = static_cast<int>(
            sqrt(pow((clip.LowerRightCorner.X - clip.UpperLeftCorner.X) * 0.5f, 2)
                 + pow((clip.LowerRightCorner.Y - clip.UpperLeftCorner.Y) * 0.5f, 2)));
        if (distance - 10000.0f < radius) {
            glitch::core::vector2d<float> point(0.0f, distance);
            point.rotateBy((angle + pi) * (180.0f / pi), glitch::core::vector2d<float>(0.0f, 0.0f));
            result.X = width / 2 + static_cast<int>(point.X);
            result.Y = height / 2 + static_cast<int>(point.Y);
            if (result.X > icon_size && result.X < width - icon_size && result.Y > icon_size
                && result.Y < height - icon_size) {
                result.X += origin_x;
                result.Y += origin_y;
                return result;
            }
        }
        if (special) {
            result.X = -1;
            result.Y = -1;
            return result;
        }
    } else {
        angle = acos(clampCosine(direction.dotProduct(position) / (direction.getLength() * position.getLength())));
        if (direction.X > 0.0f)
            angle = -angle;
    }
    // Inferred, as in gangstar-mv-decomp: the test is always false here and GCC removes it, but retail's block
    // order only fits with it.
    if (centered)
        goto show_center;

    if (angle == 0.0f) {
        result = glitch::core::vector2d<int>(width / 2, icon_size);
    } else if (angle == quarter_pi) {
        result = glitch::core::vector2d<int>(width - icon_size, icon_size);
    } else if (angle == half_pi) {
        result = glitch::core::vector2d<int>(width - icon_size, height / 2);
    } else if (angle == three_quarter_pi) {
        result = glitch::core::vector2d<int>(width - icon_size, height - icon_size);
    } else if (angle == pi || angle == -pi) {
        result = glitch::core::vector2d<int>(width / 2, height - icon_size);
    } else if (angle == -three_quarter_pi) {
        result = glitch::core::vector2d<int>(icon_size, height - icon_size);
    } else if (angle == -half_pi) {
        result = glitch::core::vector2d<int>(icon_size, height / 2);
    } else if (angle == -quarter_pi) {
        result.X = icon_size;
        result.Y = result.X;
    } else if (angle > -quarter_pi && angle < quarter_pi) {
        result = glitch::core::vector2d<int>(
            static_cast<int>((width - icon_size * 2) * ((angle + quarter_pi) / half_pi) + icon_size), icon_size);
    } else if (angle > quarter_pi && angle < three_quarter_pi) {
        result = glitch::core::vector2d<int>(width - icon_size,
            static_cast<int>((height - icon_size * 2) * ((angle - quarter_pi) / half_pi) + icon_size));
    } else if (angle > three_quarter_pi || angle < -three_quarter_pi) {
        if (angle < 0.0f) {
            angle = -angle;
            angle -= three_quarter_pi;
        } else {
            angle = -(angle - pi - quarter_pi);
        }
        result = glitch::core::vector2d<int>(
            static_cast<int>((width - icon_size * 2) * (angle / half_pi) + icon_size), height - icon_size);
    } else {
        angle = -angle;
        result = glitch::core::vector2d<int>(icon_size,
            static_cast<int>((height - icon_size * 2) * ((angle - quarter_pi) / half_pi) + icon_size));
    }
    result.X += origin_x;
    result.Y += origin_y;
    return result;
}
