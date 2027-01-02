// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Virtual functions carry the names and parameters of retail's vtables. Return types are not part of those names: they
// are inferred, and void may also stand for an unknown one.
extern "C" void __assert2(const char *file, int line, const char *function, const char *condition);

void CustomFree(void *memory, int type);

int subtractAndFetch(int *value, int amount); // unnamed in retail; name inferred

namespace glitch {

namespace core {

template<class T> class vector2d {
public:
    T X;
    T Y;
};

template<class T> class dimension2d {
public:
    T Width;
    T Height;
};

template<class T> class vector3d {
public:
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
    T getLengthSQ() const { return X * X + Y * Y + Z * Z; }

    T X;
    T Y;
    T Z;
};

template<class T> class rect {
public:
    T getWidth() const { return LowerRightCorner.X - UpperLeftCorner.X; }
    T getHeight() const { return LowerRightCorner.Y - UpperLeftCorner.Y; }

    vector2d<T> UpperLeftCorner;
    vector2d<T> LowerRightCorner;
};

template<class T> inline T clamp(T value, T low, T high)
{
    return value < low ? low : (value < high ? value : high);
}

}

namespace video {

class CMaterial {
public:
    ~CMaterial();
    void removeFromRootSceneNode() const;

    bool drop() const
    {
        if (subtractAndFetch(&references, 1) == 0) {
            delete this;
            return true;
        }
        return false;
    }

    mutable int references;
};

inline void intrusive_ptr_release(const CMaterial *material)
{
    if (material->references == 2)
        material->removeFromRootSceneNode();
    material->drop();
}

class ITexture {
public:
    const core::dimension2d<int> &getSize() const { return size; }

private:
    unsigned char unknown_00[24];
    core::dimension2d<int> size;
};

}

}

namespace boost {

template<class T> class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
    ~intrusive_ptr()
    {
        if (px)
            intrusive_ptr_release(px);
    }

    T *operator->() const
    {
        if (!px)
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__,
                      "px != 0");
        return px;
    }

private:
    T *px;
};

}

template<class T> class GameAllocator;

namespace std {

template<class T> class ArrayIterator {
public:
    explicit ArrayIterator(T *element) : element(element) {}
    T &operator*() const { return *element; }
    ArrayIterator &operator++()
    {
        ++element;
        return *this;
    }
    ArrayIterator operator+(int offset) const { return ArrayIterator(element + offset); }
    int operator-(const ArrayIterator &other) const { return element - other.element; }
    bool operator!=(const ArrayIterator &other) const { return element != other.element; }

    T *element;
};

template<class T, class Allocator> class vector {
public:
    typedef ArrayIterator<T> iterator;

    ~vector()
    {
        if (first)
            CustomFree(first, 0);
    }

    iterator begin() { return iterator(first); }
    iterator end() { return iterator(last); }
    unsigned int size() const { return last - first; }
    bool empty() const { return first == last; }
    void push_back(const T &value);

    iterator erase(iterator position)
    {
        if (position + 1 != end()) {
            T *element = position.element;
            for (int count = last - (element + 1); count > 0; --count, ++element)
                element[0] = element[1];
        }
        --last;
        return position;
    }

private:
    T *first;
    T *last;
    T *limit;
};

}

typedef glitch::core::vector3d<float> Vector3;

class Map {
public:
    boost::intrusive_ptr<glitch::video::ITexture> texture;
    unsigned char unknown_04[44];
    glitch::core::rect<float> bounds; // name inferred
};

class GPS {
public:
    ~GPS();
    bool setDestination(const Vector3 &destination, Map *map);
    void disableGPS();
    void hide(bool hide);
    void show(bool show);
    bool isGPSEnabled() const;
    void update(bool force);
    float getPathLength();
};

class LevelObject {
public:
unsigned char unknown_00[80];
int metatype;;
};

struct MetatypeInfo {
    unsigned char unknown_00[16];
    int type;
    unsigned char unknown_14[36];
};

class GameObjectManager {
public:
    // Both names are inferred from the tests in GPSManager::update.
    bool isCar(int metatype) const { return metatypes[metatype].type == 4; }
    bool isMotorcycle(int metatype) const { return metatypes[metatype].type == 5; }

    static GameObjectManager sGom;

private:
    unsigned char unknown_00[16];
    MetatypeInfo *metatypes;
};

class BoundingBox;
class Character;
class Rtti;
class Vehicle;
class b2Body;
namespace Structs {
class GameObjectBasic;
}
namespace glitch {
namespace collada {
class CColladaFactory;
}
namespace core {
class quaternion;
}
namespace scene {
class ISceneNode;
}
namespace video {
class IVideoDriver;
}
}

class Player {
public:
    virtual const Rtti *GetRtti() const;
    virtual glitch::scene::ISceneNode *grabSceneNode(int id, void ***parameters, bool unknown);
    virtual void dropSceneNode();
    virtual void setupSceneNode(int id, glitch::scene::ISceneNode *node, int unknown, void **parameters);
    virtual void enable();
    virtual void disable();
    virtual ~Player();
    virtual void Release();
    virtual int getProperty(int property) const;
    virtual void setProperty(int property, int value);
    virtual bool isTaggedForKill() const;
    virtual void notify(int event, LevelObject *source);
    virtual int getTargetingOffset() const;
    virtual void loadSceneNode(bool unknown);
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
    virtual Vector3 GetPosition() const;
    virtual const glitch::core::quaternion &GetRotation() const;
    virtual glitch::core::vector3d<float> GetRight() const;
    virtual glitch::core::vector3d<float> GetFront() const;
    virtual void SetPosition(const glitch::core::vector3d<float> &);
    virtual void SetRotation(const glitch::core::vector3d<float> &direction);
    virtual void SetRotation(const glitch::core::quaternion &rotation);
    virtual void moveTo(LevelObject *other);
    virtual b2Body *getBody() const;
    virtual int getMaxHealth() const;
    virtual int getHealth() const;
    virtual bool isDead() const;
    virtual bool isAlive() const;
    virtual float getSpeed() const;
    virtual Vector3 getLinearVelocity() const;
    virtual float getHeight() const;
    virtual float getLockScale() const;
    virtual float getLockOffset() const;
    virtual void notifyTargeted(bool targeted, Character *character);
    virtual glitch::scene::ISceneNode *getSkinMesh();
    virtual const BoundingBox &getBoundingBox();
    virtual void Update(int elapsed);
    virtual void Stop();
    virtual void init();
    virtual void clean();
    virtual int applyDamage(int damage, int type, LevelObject *attacker, int unknown);
    virtual void debug(glitch::video::IVideoDriver *driver);
    virtual bool playSFX(int sound);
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
    virtual void turn(bool right, float intensity);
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

    static Player *s_player;
};

class GPSManager {
public:
    GPSManager();
    ~GPSManager();

    static GPSManager *getInstance();
    void setManualDestination(const glitch::core::vector2d<int> &point);
    void disableManualGPS();
    bool setMissionDestination(const Vector3 &destination);
    void unsetMissionDestination(const Vector3 &destination);
    void disableMissionGPS();
    void hideMissionGPS(bool hide);
    void showMissionGPS(bool show);
    void update(const Vector3 &position, bool force);
    Vector3 _getMapToWorldCoordinates(const glitch::core::vector2d<int> &point) const;
    float getManualPathLength();
    float getMissionPathLength();

private:
    GPS *missionGPS;
    GPS *manualGPS;
    Map *map;
    unsigned char unknown_0c[52];
    boost::intrusive_ptr<glitch::video::CMaterial> material;
    std::vector<Vector3, GameAllocator<Vector3> > missionDestinations;
};

GPSManager *GPSManager::getInstance()
{
    static GPSManager s_instance;
    return &s_instance;
}

void GPSManager::setManualDestination(const glitch::core::vector2d<int> &point)
{
    manualGPS->setDestination(_getMapToWorldCoordinates(point), map);
}

void GPSManager::disableManualGPS()
{
    manualGPS->disableGPS();
}

bool GPSManager::setMissionDestination(const Vector3 &destination)
{
    const bool found = missionGPS->setDestination(destination, map);
    missionDestinations.push_back(destination);
    if (missionDestinations.size() > 1)
        missionGPS->disableGPS();
    return found;
}

void GPSManager::unsetMissionDestination(const Vector3 &destination)
{
    for (std::vector<Vector3, GameAllocator<Vector3> >::iterator i = missionDestinations.begin();
         i != missionDestinations.end(); ++i) {
        if ((destination - *i).getLengthSQ() < 10000.0f) {
            missionDestinations.erase(i);
            break;
        }
    }
    if (missionDestinations.size() == 0)
        missionGPS->disableGPS();
}

void GPSManager::disableMissionGPS()
{
    missionGPS->disableGPS();
}

void GPSManager::hideMissionGPS(bool hide)
{
    missionGPS->hide(hide);
}

void GPSManager::showMissionGPS(bool show)
{
    missionGPS->show(show);
}

void GPSManager::update(const Vector3 &, bool force)
{
    LevelObject *vehicle = Player::s_player->getVehicle();
    if (!vehicle)
        return;
    const int metatype = vehicle->metatype;
    if (!(GameObjectManager::sGom.isCar(metatype) || GameObjectManager::sGom.isMotorcycle(metatype)
          || metatype == 5))
        return;
    if (missionGPS->isGPSEnabled())
        missionGPS->update(force);
    if (manualGPS->isGPSEnabled())
        manualGPS->update(force);
}

float GPSManager::getManualPathLength()
{
    return manualGPS->getPathLength();
}

float GPSManager::getMissionPathLength()
{
    return missionGPS->getPathLength();
}

Vector3 GPSManager::_getMapToWorldCoordinates(const glitch::core::vector2d<int> &point) const
{
    const Map *world = map;
    const Vector3 low(world->bounds.UpperLeftCorner.X, world->bounds.UpperLeftCorner.Y, 0.0f);
    const Vector3 high(world->bounds.LowerRightCorner.X, world->bounds.LowerRightCorner.Y, 0.0f);
    const Vector3 extent = high - low;
    const glitch::core::dimension2d<int> size = world->texture->getSize();
    const int left = point.X;
    const int right = size.Width;
    const int top = point.Y;
    const int bottom = size.Height;
    const int x = glitch::core::clamp(left, 0, right);
    const int y = glitch::core::clamp(top, 0, bottom);
    return Vector3((static_cast<float>(x) / right - 0.5f) * extent.X,
                   (0.5f - static_cast<float>(y) / bottom) * extent.Y, 0.0f);
}
