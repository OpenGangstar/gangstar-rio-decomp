// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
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

class Player {
public:
    virtual void slot_00();
    virtual void slot_04();
    virtual void slot_08();
    virtual void slot_0c();
    virtual void slot_10();
    virtual void slot_14();
    virtual void slot_18();
    virtual void slot_1c();
    virtual void slot_20();
    virtual void slot_24();
    virtual void slot_28();
    virtual void slot_2c();
    virtual void slot_30();
    virtual void slot_34();
    virtual void slot_38();
    virtual void slot_3c();
    virtual void slot_40();
    virtual void slot_44();
    virtual void slot_48();
    virtual void slot_4c();
    virtual void slot_50();
    virtual void slot_54();
    virtual void slot_58();
    virtual void slot_5c();
    virtual void slot_60();
    virtual void slot_64();
    virtual void slot_68();
    virtual void slot_6c();
    virtual void slot_70();
    virtual void slot_74();
    virtual void slot_78();
    virtual void slot_7c();
    virtual void slot_80();
    virtual void slot_84();
    virtual void slot_88();
    virtual void slot_8c();
    virtual void slot_90();
    virtual void slot_94();
    virtual void slot_98();
    virtual void slot_9c();
    virtual void slot_a0();
    virtual void slot_a4();
    virtual void slot_a8();
    virtual void slot_ac();
    virtual void slot_b0();
    virtual void slot_b4();
    virtual void slot_b8();
    virtual void slot_bc();
    virtual void slot_c0();
    virtual void slot_c4();
    virtual void slot_c8();
    virtual void slot_cc();
    virtual void slot_d0();
    virtual void slot_d4();
    virtual void slot_d8();
    virtual void slot_dc();
    virtual void slot_e0();
    virtual void slot_e4();
    virtual void slot_e8();
    virtual void slot_ec();
    virtual void slot_f0();
    virtual void slot_f4();
    virtual void slot_f8();
    virtual void slot_fc();
    virtual void slot_100();
    virtual void slot_104();
    virtual void slot_108();
    virtual void slot_10c();
    virtual void slot_110();
    virtual void slot_114();
    virtual void slot_118();
    virtual void slot_11c();
    virtual void slot_120();
    virtual void slot_124();
    virtual void slot_128();
    virtual void slot_12c();
    virtual void slot_130();
    virtual void slot_134();
    virtual void slot_138();
    virtual void slot_13c();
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
