// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Virtual functions carry the names and parameters of retail's vtables. Return types are not part of those names: they
// are inferred, and void may also stand for an unknown one.
// LevelObject also holds slots that retail adds in the derived classes.
extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);
extern "C" float sqrtf(float value);

void CustomFree(void *pointer, int hint);

template <typename T>
class GameAllocator {
};

// The parts of the libstdc++ vector that this file uses.
namespace __gnu_cxx {

template <typename Pointer, typename Container>
class __normal_iterator {
public:
    __normal_iterator() {}
    explicit __normal_iterator(const Pointer &pointer) : current(pointer) {}
    __typeof__(*Pointer()) operator*() const { return *current; }
    Pointer operator->() const { return current; }
    __normal_iterator &operator++()
    {
        ++current;
        return *this;
    }
    __normal_iterator operator+(int count) const { return __normal_iterator(current + count); }
    const Pointer &base() const { return current; }

private:
    Pointer current;
};

template <typename Pointer, typename Container>
inline bool operator!=(const __normal_iterator<Pointer, Container> &a, const __normal_iterator<Pointer, Container> &b)
{
    return a.base() != b.base();
}

}

namespace std {

template <typename T, typename Alloc>
class vector {
public:
    typedef __gnu_cxx::__normal_iterator<T *, vector> iterator;

    ~vector()
    {
        if (first != 0)
            CustomFree(first, 0);
    }

    iterator begin() { return iterator(first); }
    iterator end() { return iterator(last); }
    unsigned int size() const { return last - first; }
    T &operator[](unsigned int index) { return first[index]; }
    void clear() { last = first; }
    void push_back(const T &value);
    iterator erase(iterator from, iterator to);

private:
    T *first;
    T *last;
    T *storage_end;
};

}

namespace glitch {

class IReferenceCounted {
public:
    virtual ~IReferenceCounted();
    virtual void onDelete();

    void grab() const { __sync_add_and_fetch(&references, 1); }
    void drop() const
    {
        if (__sync_sub_and_fetch(&references, 1) == 0) {
            const_cast<IReferenceCounted *>(this)->onDelete();
            delete this;
        }
    }

private:
    mutable int references;
};

inline void intrusive_ptr_add_ref(const IReferenceCounted *object) { object->grab(); }
inline void intrusive_ptr_release(const IReferenceCounted *object) { object->drop(); }

namespace core {

template <typename T>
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
    bool operator==(const vector3d &other) const { return X == other.X && Y == other.Y && Z == other.Z; }
    vector3d operator-(const vector3d &other) const { return vector3d(X - other.X, Y - other.Y, Z - other.Z); }
    T getLengthSQ() const { return X * X + Y * Y + Z * Z; }
    T getLength() const { return sqrtf(getLengthSQ()); }
    T getDistanceFromSQ(const vector3d &other) const;

    T X, Y, Z;
};

template <typename T>
struct dimension2d {
    T Width, Height;
};

template <typename T>
struct rect {
    T getWidth() const { return right - left; }
    T getHeight() const { return bottom - top; }

    T left, top, right, bottom;
};

}

namespace video {

struct SColor {
    unsigned int color;
};

class IBuffer : public IReferenceCounted {
};

class ITexture : public IReferenceCounted {
public:
    unsigned char unknown_08[16];
    core::dimension2d<int> size;
};

class CVertexStreams {
public:
    ~CVertexStreams();
    // Tells whether it was the last reference. Inferred: with the two returns GPS::~GPS releases the vertex streams in the
    // first cold block, as in retail.
    bool removeReference() const
    {
        if (__sync_sub_and_fetch(&references, 1) == 0)
            return true;
        return false;
    }
    void drop() const
    {
        if (removeReference()) {
            this->~CVertexStreams();
            operator delete(const_cast<CVertexStreams *>(this));
        }
    }

private:
    mutable int references;
};

inline void intrusive_ptr_add_ref(const CVertexStreams *streams);
inline void intrusive_ptr_release(const CVertexStreams *streams)
{
    streams->drop();
}

}

}

namespace boost {

template <typename T>
class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
    intrusive_ptr(T *pointer) : px(pointer)
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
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
    operator bool() const { return px != 0; }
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

typedef glitch::core::vector3d<float> Vector3;
typedef std::vector<Vector3, GameAllocator<Vector3> > PointList;
typedef std::vector<glitch::video::SColor, GameAllocator<glitch::video::SColor> > ColorList;
typedef std::vector<unsigned short, GameAllocator<unsigned short> > IndexList;

class TriangleUID {
public:
    TriangleUID() : value(0xffffffff) {}
    TriangleUID(const TriangleUID &other);
    bool operator==(const TriangleUID &other) const
    {
        return triangle == other.triangle && group == other.group && mesh == other.mesh;
    }
    bool operator!=(const TriangleUID &other) const { return !(*this == other); }

    union {
        unsigned int value;
        struct {
            unsigned short unknown_0 : 1;
            unsigned short mesh : 15;
            unsigned short group : 3;
            unsigned short triangle : 13;
        };
    };
};

class PhysicAttributes {
public:
    static TriangleUID GetTriangleFromPos(const Vector3 &position, float &height);
};

class PhysicMgr {
public:
    struct Triangle {
        unsigned char unknown_00[6];
        unsigned char group;
        unsigned char unknown_07[29];
    };

    unsigned char unknown_00[12];
    Triangle *triangles;
};

extern PhysicMgr gPhysicMgr;

class Character;
class LevelObject;
class Vehicle;
namespace Structs {
class GameObjectBasic;
}
namespace glf {
class Rtti;
}
namespace glitch {
namespace collada {
class CColladaFactory;
}
namespace core {
class quaternion;
template <class T> class aabbox3d;
}
namespace scene {
class ISceneNode;
}
namespace video {
class IVideoDriver;
}
}

class LevelObject {
public:
    virtual const glf::Rtti *GetRtti() const;
    virtual glitch::scene::ISceneNode *grabSceneNode(int id, void ***parameters, bool unknown);
    virtual void dropSceneNode();
    virtual void setupSceneNode(int id, glitch::scene::ISceneNode *node, int unknown, void **parameters);
    virtual void enable();
    virtual void disable();
    virtual ~LevelObject();
    virtual void Release();
    virtual int getProperty(int property) const;
    virtual void setProperty(int property, int value);
    virtual bool isTaggedForKill() const;
    virtual void notify(int event, LevelObject *source);
    virtual float getTargetingOffset() const;
    virtual void loadSceneNode(bool forced);
    virtual void WarmUp();
    virtual void OnSpawn();
    virtual void OnDespawn();
    virtual void setSpawnType(int type);
    virtual int getSpawnType();
    virtual int getReputationReward() const;
    virtual int getHighlightOffset() const;
    virtual unsigned short GetMeshID() const;
    virtual unsigned short GetMatID() const;
    virtual unsigned short GetTriID() const;
    virtual int GetTriUID() const;
    virtual bool IsVisible() const;
    virtual Vector3 GetPosition();
    virtual const glitch::core::quaternion &GetRotation() const;
    virtual glitch::core::vector3d<float> GetRight() const;
    virtual glitch::core::vector3d<float> GetFront() const;
    virtual void SetPosition(const glitch::core::vector3d<float> &value);
    virtual void SetRotation(const glitch::core::vector3d<float> &direction);
    virtual void SetRotation(const glitch::core::quaternion &rotation);
    virtual void moveTo(LevelObject *target);
    virtual const void *getBody() const;
    virtual int getMaxHealth() const;
    virtual int getHealth() const;
    virtual bool isDead() const;
    virtual bool isAlive() const;
    virtual float getSpeed() const;
    virtual glitch::core::vector3d<float> getLinearVelocity() const;
    virtual float getHeight() const;
    virtual float getLockScale() const;
    virtual float getLockOffset() const;
    virtual void notifyTargeted(bool targeted, Character *character);
    virtual glitch::scene::ISceneNode *getSkinMesh();
    virtual const glitch::core::aabbox3d<float> &getBoundingBox();
    virtual void Update(int elapsed);
    virtual void Stop();
    virtual void init();
    virtual void clean();
    virtual int applyDamage(int damage, int kind, LevelObject *source, int unknown);
    virtual void debug(glitch::video::IVideoDriver *driver);
    virtual int playSFX(int sound);
    virtual void hide(bool update);
    virtual void show(bool update);
    virtual void notifyDespawned(LevelObject *object);
    virtual void *getSunOcclusion();
    virtual float updateSunOcclusion();
    virtual void onSetLod(unsigned char);
    virtual bool hasLod() const;
    virtual bool canDelete() const;
    virtual void addToDebugger();
    virtual void removeFromDebugger();
    virtual void Load(const Structs::GameObjectBasic &data, glitch::collada::CColladaFactory *factory);
    virtual void accelerate(float amount);
    virtual void brake(float amount) const;
    virtual void turn(bool right, float amount);
    virtual void motionPitch(float pitch);
    virtual bool hasFinishedEnteringVehicle() const;
    virtual void die(bool unknown1, bool unknown2);
    virtual void setWeapon(int type);
    virtual LevelObject *getAttacker() const;
    virtual void updatePhysic(int elapsed);
    virtual void updateSceneNode(int);
    virtual void updateVisibility();
    virtual void render();
    virtual void updateState();
    virtual void setVehicle(Vehicle *newVehicle);
    virtual LevelObject *getVehicle();
    virtual bool isCovered() const;
    virtual void pollForCover();
    virtual bool takeCover(bool unknown);
    virtual bool unknown_150();

    unsigned char unknown_004[0x28];
    PhysicAttributes *physics;
};

class Player : public LevelObject {
public:
    static Player *s_player;

    bool hasState(unsigned long long mask) const { return (state & mask) == mask; }
    bool isInVehicle() const { return hasState(0x100) && hasState(0x800000); }

    unsigned char unknown_030[0x8b8 - 0x30];
    unsigned long long state;
};

class Timer {
public:
    virtual ~Timer();
    virtual void onDelete();
    virtual void getRealTime() const;
    virtual unsigned int getTime();
};

class Device {
public:
    unsigned char unknown_00[0x1c];
    Timer *timer;
};

class Application {
public:
    static Application *s_application;

    unsigned char unknown_00000[0x17abc];
    Device *device;
};

class MiniMap {
public:
    void deregisterForMapTracking(int id);
};

class CHudManager {
public:
    static CHudManager *getInstance()
    {
        static CHudManager s_hudManager;
        return &s_hudManager;
    }

    CHudManager();
    ~CHudManager();
    void deregisterForMapTracking(int id)
    {
        if (mini_map != 0)
            mini_map->deregisterForMapTracking(id);
    }

    unsigned char unknown_00[200];
    MiniMap *mini_map;
};

// Partial layout of the map that the GPS draws on.
class Map {
public:
    boost::intrusive_ptr<glitch::video::ITexture> texture;
    unsigned char unknown_04[44];
    glitch::core::rect<float> bounds;
};

class GPS {
public:
    ~GPS();
    bool setDestination(const Vector3 &position, Map *map);
    void update(bool forced);
    void disableGPS();
    void clean();
    bool isGPSEnabled() const;
    void setWidth(float width);
    void setColor(const glitch::video::SColor &color);
    void show(bool forced);
    void hide(bool forced);
    float getPathLength();

private:
    void _retrievePath(const Vector3 &position, PointList &path, bool unknown);
    void _filterPath(const Vector3 &position, PointList &path);
    void _createGeometry(const PointList &path, PointList &positions, ColorList &colors, IndexList &indices);
    void _computeNewPath(const Vector3 &position);
    void _attachToPath(const Vector3 &position);
    void _updatePath(const Vector3 &position, bool &changed);
    Vector3 _getMapCoordinates(const Vector3 &position);
    void _getClosestPointFrom(const Vector3 &position, const PointList &path, Vector3 &closest, unsigned int &index);
    // The name is inferred. The two returns keep the arrival block of update in line.
    bool hasArrived(const Vector3 &position) const
    {
        if (position.getDistanceFromSQ(destination) < arrival_distance_squared)
            return true;
        return false;
    }
    void _updatePhysicAttributes();

    PhysicAttributes *physics;
    Map *map;
    Vector3 destination;
    Vector3 unknown_14;
    Vector3 last_position;
    Vector3 path_position;
    bool unknown_38;
    bool enabled;
    bool visible;
    bool force_visible;
    float width;
    int unknown_40;
    int unknown_44;
    glitch::video::SColor color;
    PointList path;
    PointList positions;
    ColorList colors;
    IndexList indices;
    PointList unknown_7c;
    PointList unknown_88;
    PointList unknown_94;
    PointList unknown_a0;
    PointList unknown_ac;
    boost::intrusive_ptr<glitch::video::IBuffer> position_buffer;
    boost::intrusive_ptr<glitch::video::IBuffer> color_buffer;
    boost::intrusive_ptr<glitch::video::IBuffer> index_buffer;
    boost::intrusive_ptr<glitch::video::CVertexStreams> streams;
    float update_distance_squared;
    float attach_distance_squared;
    unsigned int attach_interval;
    unsigned int next_attach_time;
    int attach_attempts;
    float arrival_distance_squared;
};

bool GPS::setDestination(const Vector3 &position, Map *map_)
{
    clean();
    map = map_;
    _updatePhysicAttributes();
    if (physics != 0) {
        Vector3 above(position);
        above.Z = 999999.0f;
        float height;
        TriangleUID triangle = physics->GetTriangleFromPos(above, height);
        if (triangle != TriangleUID() && triangle.group != gPhysicMgr.triangles[triangle.triangle].group) {
            enabled = true;
            destination = position;
        }
    }
    if (enabled)
        update(true);
    return enabled;
}

void GPS::_computeNewPath(const Vector3 &position)
{
    _retrievePath(position, path, false);
    _filterPath(position, path);
    _createGeometry(path, positions, colors, indices);
}

void GPS::disableGPS()
{
    clean();
    enabled = false;
}

bool GPS::isGPSEnabled() const
{
    return enabled;
}

void GPS::setWidth(float width_)
{
    width = width_;
}

void GPS::setColor(const glitch::video::SColor &color_)
{
    color = color_;
}

void GPS::show(bool forced)
{
    if (forced)
        force_visible = true;
    if (force_visible)
        visible = true;
}

void GPS::hide(bool forced)
{
    if (forced)
        force_visible = false;
    visible = false;
}

void GPS::_updatePhysicAttributes()
{
    if (Player::s_player != 0 && Player::s_player->isInVehicle())
        physics = Player::s_player->getVehicle()->physics;
    else
        physics = Player::s_player->physics;
}

float GPS::getPathLength()
{
    float length = 0.0f;
    if (path.begin() != path.end()) {
        PointList::iterator point = path.begin();
        Vector3 previous = *point;
        for (++point; point != path.end(); ++point) {
            length += (previous - *point).getLength();
            previous = *point;
        }
    }
    return length;
}

// Converts a world position to a position on the map texture, which has its origin at the top left.
Vector3 GPS::_getMapCoordinates(const Vector3 &position)
{
    const float left = map->bounds.left;
    const float top = map->bounds.top;
    const float width = map->bounds.right - left;
    const float height = map->bounds.bottom - top;
    const glitch::core::dimension2d<int> size = map->texture->size;
    Vector3 result((position.X - left) / width, 1.0f - (position.Y - top) / height, 0.0f);
    result.X *= size.Width;
    result.Y *= size.Height;
    return result;
}

void GPS::update(bool forced)
{
    Player *player = Player::s_player;
    Vector3 position = player->GetPosition();
    if (!player->isInVehicle() || !player->getVehicle()->unknown_150())
        return;
    position = player->getVehicle()->GetPosition();
    position.Z = 0.0f;
    destination.Z = 0.0f;
    unsigned int now;
    if (!forced) {
        now = Application::s_application->device->timer->getTime();
        if (hasArrived(position)) {
            clean();
            return;
        }
    } else {
        _computeNewPath(destination);
        last_position = path_position = position;
        now = Application::s_application->device->timer->getTime();
    }
    if (!visible)
        return;
    if (position.getDistanceFromSQ(path_position) > attach_distance_squared) {
        // The references make the compiler compare the stored time with the current one.
        const unsigned int &next_time = next_attach_time;
        const unsigned int &current_time = now;
        if (next_time < current_time) {
            if (attach_attempts > 5) {
                _computeNewPath(destination);
                attach_attempts = 0;
            } else {
                _attachToPath(position);
            }
            ++attach_attempts;
            next_attach_time = now + attach_interval;
            last_position = path_position = position;
        }
    } else if (visible && position.getDistanceFromSQ(last_position) > update_distance_squared) {
        bool changed;
        _updatePath(position, changed);
        last_position = position;
        if (changed)
            path_position = position;
    }
}

GPS::~GPS()
{
}
