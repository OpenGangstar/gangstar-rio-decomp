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

        // "used" delays the expansion, so that the cold release of a script name stays a call as in retail.
        // Stand-in for callers elsewhere in the retail file: without used MiniMap::registerForMapTracking does not match.
        __attribute__((used)) void _M_dispose(const Alloc &)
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
    ~basic_string() { (reinterpret_cast<_Rep *>(data) - 1)->_M_dispose(this->get_allocator()); }
    Alloc get_allocator() const { return Alloc(); }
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
    bool isShownOnMap() const { if (flags & 0x20) return true; return false; }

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
    // An inferred helper: the search has to be expanded early for the block frequencies of the caller.
    bool isTracked(LevelObject *object)
    {
        TrackedObjectList::iterator tracked = tracked_objects.begin();
        for (;;) {
            if (tracked == tracked_objects.end())
                return false;
            if (object == tracked->object)
                return true;
            ++tracked;
        }
    }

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

// Adds an object to the map unless it is there already. The icon of a mission starts with the script that waits for
// a checkpoint at the object; story missions have an "S" in the name of their script.
void MiniMap::registerForMapTracking(LevelObject *object, bool animated)
{
    if (object->getMapIcon() == NO_ICON)
        return;
    if (isTracked(object))
        return;
    if (object->isShownOnMap()) {
        AnimObject *icon = new (MINI_MAP_FILE, 128, 1) AnimObject();
        icon->setSprite(sprite);
        if (object->getMapIcon() != MISSION_ICON) {
            icon->SetAnim(object->getMapIcon());
        } else {
            bool found = false;
            {
                ScriptManager *manager = ScriptManager::getInstance();
                ScriptVector scripts;
                manager->getAvailableMissionScripts(scripts, false);
                for (ScriptVector::iterator script = scripts.begin(); script != scripts.end(); ++script) {
                    int index = 0;
                    IScriptCommand *command;
                    do {
                        command = (*script)->peekCommand(index++);
                        if (command->getType() == COMMAND_STORY_WAIT_CHECKPOINT) {
                            if (object
                                == ScriptManager::findObject(
                                    static_cast<ScriptCommands::StoryWaitCheckpoint *>(command)
                                        ->getCheckpointName())) {
                                GameString name(ScriptManager::getInstance()->getScriptName(*script));
                                if (name.size() != 0 && name.find("S", 0, 1) != GameString::npos)
                                    icon->SetAnim(STORY_MISSION_ICON);
                                else
                                    icon->SetAnim(MISSION_ICON);
                                found = true;
                            }
                        }
                    } while (command->getType() == COMMAND_STORY_WAIT_CHECKPOINT
                             || command->getType() == COMMAND_END);
                }
            }
            // A hint in place of "if (!found) return;": it only turns the branch at the end of the search round.
            switch (found) {
            case false:
                return;
            default:
                break;
            }
        }
        tracked_objects.push_back(TrackedObject(object, icon, animated));
    }
}
