// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Reused from gangstar-mv-decomp (src/game/hud/MiniMap.cpp) and adapted to Rio.
extern "C" float fabsf(float);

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

// The parts of the reference-counted libstdc++ string that this file uses.
namespace std {

template <typename T>
struct char_traits;

template <typename Char, typename Traits, typename Alloc>
class basic_string {
    struct _Rep {
        static __SIZE_TYPE__ _S_empty_rep_storage[];

        void dispose()
        {
            if (this != reinterpret_cast<_Rep *>(&_S_empty_rep_storage)) {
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
    ~basic_string() { (reinterpret_cast<_Rep *>(data) - 1)->dispose(); }
    const Char *c_str() const { return data; }
    __SIZE_TYPE__ size() const { return (reinterpret_cast<_Rep *>(data) - 1)->length; }
    __SIZE_TYPE__ find(Char character) const
    {
        const __SIZE_TYPE__ length = size();
        for (__SIZE_TYPE__ position = 0; position < length; ++position) {
            if (data[position] == character)
                return position;
        }
        return npos;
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

    T X, Y;
};

template <typename T>
struct vector3d {
    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d &other) : X(other.X), Y(other.Y), Z(other.Z) {}

    T X, Y, Z;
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
    bool isHiddenOnMap() const { return flags & 0x20; }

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
    _List_node_base *next;
    _List_node_base *previous;

    void hook(_List_node_base *position); // Unnamed in retail.
    void unhook();                        // Unnamed in retail.
};

template <typename T>
struct _List_node : _List_node_base {
    T value;
};

template <typename T, typename Alloc>
class list {
public:
    list() { reset(); }
    ~list() { freeNodes(); }
    void clear()
    {
        freeNodes();
        reset();
    }

    class iterator {
    public:
        explicit iterator(_List_node_base *node_) : node(node_) {}
        T &operator*() const { return static_cast<_List_node<T> *>(node)->value; }
        T *operator->() const { return &static_cast<_List_node<T> *>(node)->value; }
        iterator &operator++()
        {
            node = node->next;
            return *this;
        }
        bool operator!=(const iterator &other) const { return node != other.node; }

        _List_node_base *node;
    };

    iterator begin() { return iterator(root.next); }
    iterator end() { return iterator(&root); }
    void push_back(const T &value)
    {
        _List_node<T> *node = static_cast<_List_node<T> *>(CustomAlloc(sizeof(_List_node<T>)));
        new (&node->value) T(value);
        node->hook(&root);
    }
    iterator erase(iterator position)
    {
        iterator following(position.node->next);
        position.node->unhook();
        CustomFree(static_cast<_List_node<T> *>(position.node), 0);
        return following;
    }

private:
    void reset()
    {
        root.next = &root;
        root.previous = &root;
    }
    void freeNodes()
    {
        _List_node<T> *node = static_cast<_List_node<T> *>(root.next);
        while (node != &root) {
            _List_node<T> *released = node;
            node = static_cast<_List_node<T> *>(node->next);
            CustomFree(released, 0);
        }
    }

    _List_node_base root;
};

template <typename T, typename Alloc>
class vector {
public:
    typedef T *iterator;

    vector() : start(0), finish(0), end_of_storage(0) {}
    ~vector()
    {
        if (start)
            CustomFree(start, 0);
    }
    iterator begin() { return start; }
    iterator end() { return finish; }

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

class Map;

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

#define MINI_MAP_FILE \
    "e:\\HRP\\GangstarRio\\project_vs2008/../sources_spec/Game/HUD/Elements/MiniMap.cpp"

MiniMap::MiniMap(ASprite *sprite_, int frame_, int marker_frame, int target_frame, int north_frame_)
    : VirtualButton(sprite_, frame_, EvVButton::ButtonType::MINI_MAP, true, 0, 0), followed_object(0), icon_size(6),
      scale(1.0f), unknown_90(0), unknown_94(0), unknown_98(0), unknown_9c(0), minimum_speed(20.0f),
      maximum_speed(100.0f), minimum_scale(0.6f), maximum_scale(1.2f), north_frame(north_frame_), map(0)
{
    TargetMarker::getInstance()->init(sprite_, marker_frame, target_frame);
    const float margin = icon_size;
    const glitch::core::vector2d<float> upper_left(touch_region.upper_left);
    const glitch::core::vector2d<float> inset(margin + upper_left.X, margin + upper_left.Y);
    const glitch::core::vector2d<float> lower_right(touch_region.lower_right);
    touch_region.upper_left = inset;
    touch_region.lower_right.X = lower_right.X - margin;
    touch_region.lower_right.Y = lower_right.Y - margin;
}

void MiniMap::deregisterForMapTracking(int icon)
{
    if (icon == NO_ICON)
        return;
    for (TrackedObjectList::iterator tracked = tracked_objects.begin(); tracked != tracked_objects.end(); ++tracked) {
        if (icon == tracked->icon->getAnimation()) {
            delete tracked->icon;
            tracked_objects.erase(tracked);
            return;
        }
    }
}

void MiniMap::cleanCarForMapTracking()
{
    for (TrackedObjectList::iterator tracked = tracked_objects.begin(); tracked != tracked_objects.end(); ++tracked) {
        if (tracked->object && !tracked->object->hasSceneNode() && tracked->object->isVehicle()) {
            delete tracked->icon;
            tracked_objects.erase(tracked);
            return;
        }
    }
}

void MiniMap::deregisterForMapTracking(LevelObject *object)
{
    if (object->getMapIcon() == NO_ICON)
        return;
    for (TrackedObjectList::iterator tracked = tracked_objects.begin(); tracked != tracked_objects.end(); ++tracked) {
        if (object == tracked->object) {
            delete tracked->icon;
            tracked_objects.erase(tracked);
            return;
        }
    }
}

// Zooms the map with the speed of the followed object and advances the animated icons.
void MiniMap::update(double elapsed)
{
    if (!followed_object || !(flags & VISIBLE))
        return;

    const float ZOOM_RATE = 0.29999998f; // Per second; the retail constant is one step below 0.3f.

    const float speed = followed_object->getSpeed();
    const float range = maximum_scale - minimum_scale;
    float target = maximum_scale;
    if (speed <= minimum_speed) {
        target = minimum_scale;
    } else if (speed < maximum_speed) {
        const float ratio = (speed - minimum_speed) / (maximum_speed - minimum_speed);
        target = minimum_scale + range * ratio;
    }
    const float difference = target - scale;
    const float step = elapsed * ZOOM_RATE * 0.001f;
    if (fabsf(difference / range) > step)
        scale += difference > 0.0f ? step : -step;
    else
        scale = target;

    for (TrackedObjectList::iterator tracked = tracked_objects.begin(); tracked != tracked_objects.end(); ++tracked) {
        if (tracked->animated)
            tracked->icon->UpdateFrame(elapsed);
    }
    GPSManager::getInstance()->update(Player::s_player->GetPosition(), false);
}

void MiniMap::setMap(Map *map_)
{
    map = map_;
}

// Tells whether a position lies on or outside the inner border of the map frame.
bool MiniMap::_isOnBorder(glitch::core::vector2d<int> position) const
{
    const SpriteFrame *map_frame = sprite->GetFrame(frame);
    const SpriteFrameModule *frame_module = sprite->GetFModule(map_frame->first_module);
    const SpriteModule *module = sprite->GetModule(frame_module->module);
    const int width = module->width;
    const int height = module->height;
    const int x = frame_module->x;
    const int y = frame_module->y;
    const int size = icon_size;
    return position.X <= x + size || position.X >= x + width - size || position.Y <= y + size
           || position.Y >= y + height - size;
}
