// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Reused from gangstar-mv-decomp (src/game/hud/MiniMap.cpp) and adapted to Rio.

void *CustomAlloc(unsigned int size);
void *CustomAlloc(unsigned int size, const char *file, int line, int hint);

inline void *operator new(__SIZE_TYPE__ size, const char *file, int line, int hint)
{
    return CustomAlloc(size, file, line, hint);
}

inline void *operator new(__SIZE_TYPE__, void *pointer) throw() { return pointer; }

void CustomFree(void *pointer, int hint);

template <typename T>
class GameAllocator {
};

// The parts of the reference-counted libstdc++ string that this file uses.
namespace std {

}

namespace glf {
}

namespace glitch {
namespace core {

template <typename T>
struct vector2d {

    T X, Y;
};

template <typename T>
struct vector3d {
    vector3d(const vector3d &other) : X(other.X), Y(other.Y), Z(other.Z) {}

    T X, Y, Z;
};

}

namespace scene {
}

namespace video {
}

namespace collada {
}
}

namespace Structs {
}

class LevelObject;

// The two bases own the virtual tables at +0 and +4; their retail names are not known.

// Virtual functions follow the retail table. Return types that this file does not use are void.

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
    T *operator->() const { return &static_cast<_Node *>(_M_node)->_M_data; }
    _List_iterator &operator++()
    {
        _M_node = _M_node->_M_next;
        return *this;
    }
    bool operator!=(const _List_iterator &other) const { return _M_node != other._M_node; }

    _List_node_base *_M_node;
};

template <typename T, typename Alloc>
class _List_base {
protected:
    struct _List_impl : public Alloc {
        _List_node_base _M_node;
    };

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

}

// Sprite data holds its 16-bit fields without alignment.

class ASprite {
public:
};

class AnimObject {
public:
    AnimObject();
    ~AnimObject();
    void SetAnim(int animation);
    void setSprite(ASprite *sprite_) { sprite = sprite_; }

private:
    int unknown_00[4];
    int animation; // +0x10
    int unknown_14[5];
    ASprite *sprite;
};

namespace ScriptCommands {

}

namespace EvVButton {
namespace ButtonType {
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
    virtual ~MiniMap();
    virtual void update(double elapsed);
    virtual void draw2d() const;
    void registerForMapTracking(glitch::core::vector3d<float> position, int icon, bool animated);
    void deregisterAllForMapTracking();

private:
    enum { NO_ICON = -1, MISSION_ICON = 36, STORY_MISSION_ICON = 41 };

    typedef std::list<TrackedObject, GameAllocator<TrackedObject> > TrackedObjectList;

    TrackedObjectList tracked_objects; // +0x7c
};

#define MINI_MAP_FILE \
    "e:\\HRP\\GangstarRio\\project_vs2008/../sources_spec/Game/HUD/Elements/MiniMap.cpp"

MiniMap::~MiniMap()
{
    for (TrackedObjectList::iterator tracked = tracked_objects.begin(); tracked != tracked_objects.end(); ++tracked) {
        delete tracked->icon;
        tracked_objects.erase(tracked);
    }
}

void MiniMap::registerForMapTracking(glitch::core::vector3d<float> position, int icon_id, bool animated)
{
    if (icon_id == NO_ICON)
        return;
    const glitch::core::vector3d<float> tracked_position = position; // Copied before the icon is allocated.
    AnimObject *icon = new (MINI_MAP_FILE, 196, 1) AnimObject();
    icon->setSprite(sprite);
    icon->SetAnim(icon_id);
    tracked_objects.push_back(TrackedObject(tracked_position, icon, animated));
}

void MiniMap::deregisterAllForMapTracking()
{
    TrackedObjectList::iterator tracked = tracked_objects.begin();
    TrackedObjectList::iterator end = tracked_objects.end();
    for (; tracked != end; ++tracked)
        delete tracked->icon;
    tracked_objects.clear();
}
