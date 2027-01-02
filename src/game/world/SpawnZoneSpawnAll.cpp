// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param hot-bb-frequency-fraction=200
//
// The last parameter is fitted and only the matching bytes support it. Without it GCC keeps the start and the end of the
// list that the test of the limit has read over the end of the loop (1880 bytes). Retail reads both again, because the way
// out of the loop counts as cold there. Its estimated frequency is 39 of 10000 here and would have to be below 10.
//
// __insertion_sort has its body here, as in libstdc++ 4.4.3, although it stays a call: it is the second caller of
// __unguarded_linear_insert, so GCC expands that function and its copies later. This gives the order of the operands in
// the comparison of two heights. Retail holds the same copy of __insertion_sort at 0x518c84.
//
// SpawnZone::Spawn for a whole zone: finds the points where an object may appear, and tries them in the order of their
// height. Partial layouts; members without a retail accessor have inferred names.
#include <stddef.h>

extern "C" long lrand48();

namespace glitch {
namespace core {
template <class T> struct vector3d {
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

    T X, Y, Z;
};

struct quaternion {
    quaternion() : X(0.0f), Y(0.0f), Z(0.0f), W(1.0f) {}
    quaternion &operator=(const quaternion &other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        W = other.W;
        return *this;
    }

    float X, Y, Z, W;
};
}

namespace os {
class Randomizer {
public:
    static int rand();
};
}
}

typedef glitch::core::vector3d<float> vector3df;

template <class T> class GameAllocator {};

namespace __gnu_cxx {
template <typename T> struct iterator_value;
template <typename T> struct iterator_value<T *> { typedef T type; };

template <typename Iterator, typename Container>
class __normal_iterator {
public:
    typedef int difference_type;
    typedef typename iterator_value<Iterator>::type value_type;

    __normal_iterator() : current() {}
    explicit __normal_iterator(const Iterator &position) : current(position) {}
    __typeof__(**(Iterator *)0) &operator*() const { return *current; }
    __normal_iterator &operator++()
    {
        ++current;
        return *this;
    }
    __normal_iterator &operator--()
    {
        --current;
        return *this;
    }
    __normal_iterator operator+(const difference_type &count) const { return __normal_iterator(current + count); }
    const Iterator &base() const { return current; }

private:
    Iterator current;
};

template <typename Iterator, typename Container>
inline bool operator==(const __normal_iterator<Iterator, Container> &left,
                       const __normal_iterator<Iterator, Container> &right)
{
    return left.base() == right.base();
}

template <typename Iterator, typename Container>
inline bool operator!=(const __normal_iterator<Iterator, Container> &left,
                       const __normal_iterator<Iterator, Container> &right)
{
    return left.base() != right.base();
}

template <typename Iterator, typename Container>
inline typename __normal_iterator<Iterator, Container>::difference_type operator-(
    const __normal_iterator<Iterator, Container> &left, const __normal_iterator<Iterator, Container> &right)
{
    return left.base() - right.base();
}
}

namespace std {
// The parts of libstdc++'s vector that are used here, in the shape of GCC 4.4.
template <class T, class Alloc = GameAllocator<T> >
class vector : private Alloc {
public:
    typedef __gnu_cxx::__normal_iterator<T *, vector> iterator;

    size_t size() const { return finish - start; }
    iterator begin() { return iterator(start); }
    iterator end() { return iterator(finish); }
    T &operator[](size_t index) { return start[index]; }
    T &back() { return *(finish - 1); }
    void resize(size_t count, T value = T())
    {
        if (count < size())
            _M_erase_at_end(start + count);
        else
            insertCopies(end(), count - size(), value);
    }
    void _M_erase_at_end(T *position)
    {
        for (T *place = position; place != finish; ++place)
            place->~T();
        finish = position;
    }

private:
    // Unnamed in retail: _M_fill_insert, compiled for the only list that uses it.
    static void insertCopies(iterator position, size_t count, const T &value);

    T *start;
    T *finish;
    T *endOfStorage;
};

template <typename Iterator, typename Size>
void __introsort_loop(Iterator first, Iterator last, Size depthLimit);

template <typename Iterator, typename T>
inline void __unguarded_linear_insert(Iterator last, T value)
{
    Iterator next = last;
    --next;
    while (value < *next) {
        *last = *next;
        last = next;
        --next;
    }
    *last = value;
}

template <typename Iterator>
inline Iterator copy_backward(Iterator first, Iterator last, Iterator result)
{
    for (int count = last - first; count > 0; --count)
        *--result = *--last;
    return result;
}

template <typename Iterator>
void __insertion_sort(Iterator first, Iterator last)
{
    if (first == last)
        return;
    for (Iterator i = first + 1; i != last; ++i) {
        typename Iterator::value_type value = *i;
        if (value < *first) {
            std::copy_backward(first, i, i + 1);
            *first = value;
        } else {
            std::__unguarded_linear_insert(i, value);
        }
    }
}

template <typename Iterator, typename T>
inline void __unguarded_insertion_sort(Iterator first, Iterator last, T *)
{
    for (Iterator i = first; i != last; ++i)
        std::__unguarded_linear_insert(i, T(*i));
}

template <typename Iterator>
inline void __final_insertion_sort(Iterator first, Iterator last)
{
    if (last - first > 16) {
        std::__insertion_sort(first, first + 16);
        std::__unguarded_insertion_sort(first + 16, last, &*first);
    } else {
        std::__insertion_sort(first, last);
    }
}

inline int __lg(int value)
{
    return sizeof(int) * 8 - 1 - __builtin_clz(value);
}

template <typename Iterator>
inline void sort(Iterator first, Iterator last)
{
    if (first != last) {
        std::__introsort_loop(first, last, std::__lg(last - first) * 2);
        std::__final_insertion_sort(first, last);
    }
}
}

struct Rtti;
class Vehicle;

namespace glitch {
namespace core {
template <typename T> class aabbox3d;
}

namespace collada {
class CColladaFactory;
}

namespace scene {
class ISceneNode;
}

namespace video {
class IVideoDriver;
}
}

namespace Structs {
struct GameObjectBasic;
}

class Character;
class b2Body;
typedef void (*SceneNodeCleanup)(int, glitch::scene::ISceneNode *, int, void **);

// The names and the parameters of the virtual functions are those of the retail virtual table; their return types are
// inferred.
class LevelObject {
public:
    virtual const Rtti *GetRtti() const;
    virtual glitch::scene::ISceneNode *grabSceneNode(int, void ***, bool);
    virtual void dropSceneNode();
    virtual SceneNodeCleanup setupSceneNode(int, glitch::scene::ISceneNode *, int, void **);
    virtual void enable();
    virtual void disable();
    virtual ~LevelObject();
    virtual void Release();
    virtual int getProperty(int) const;
    virtual void setProperty(int, int);
    virtual bool isTaggedForKill() const;
    virtual void notify(int, LevelObject *);
    virtual int getTargetingOffset() const;
    virtual void loadSceneNode(bool);
    virtual void WarmUp();
    virtual void OnSpawn();
    virtual void OnDespawn();
    virtual void setSpawnType(int);
    virtual int getSpawnType();
    virtual int getReputationReward() const;
    virtual int getHighlightOffset() const;
    virtual unsigned short GetMeshID() const;
    virtual unsigned short GetMatID() const;
    virtual unsigned short GetTriID() const;
    virtual int GetTriUID() const;
    virtual bool IsVisible() const;
    virtual vector3df GetPosition() const;
    virtual const glitch::core::quaternion &GetRotation() const;
    virtual vector3df GetRight() const;
    virtual vector3df GetFront() const;
    virtual void SetPosition(const vector3df &);
    virtual void SetRotation(const vector3df &);
    virtual void SetRotation(const glitch::core::quaternion &);
    virtual void moveTo(LevelObject *);
    virtual b2Body *getBody() const;
    virtual int getMaxHealth() const;
    virtual int getHealth() const;
    virtual bool isDead() const;
    virtual bool isAlive() const;
    virtual float getSpeed() const;
    virtual vector3df getLinearVelocity() const;
    virtual float getHeight() const;
    virtual float getLockScale() const;
    virtual float getLockOffset() const;
    virtual void notifyTargeted(bool, Character *);
    virtual glitch::scene::ISceneNode *getSkinMesh();
    virtual const glitch::core::aabbox3d<float> &getBoundingBox();
    virtual void Update(int);
    virtual void Stop();
    virtual void init();
    virtual void clean();
    virtual int applyDamage(int, int, LevelObject *, int);
    virtual void debug(glitch::video::IVideoDriver *);
    virtual int playSFX(int);
    virtual void hide(bool);
    virtual void show(bool);
    virtual void notifyDespawned(LevelObject *);
    virtual void *getSunOcclusion();
    virtual float updateSunOcclusion();
    virtual unsigned char onSetLod(unsigned char);
    virtual bool hasLod() const;
    virtual bool canDelete() const;
    virtual void addToDebugger();
    virtual void removeFromDebugger();

    unsigned char unknown_04[32];
    void *sceneNode;
    unsigned char unknown_28[40];
    int metatype;
    unsigned char unknown_54[52];
};


class Player : public LevelObject {
public:
    virtual void Load(const Structs::GameObjectBasic &, glitch::collada::CColladaFactory *);
    virtual void accelerate(float);
    virtual void brake(float) const;
    virtual void turn(bool, float);
    virtual void motionPitch(float);
    virtual bool hasFinishedEnteringVehicle() const;
    virtual void die(bool, bool);
    virtual void setWeapon(int);
    virtual LevelObject *getAttacker() const;
    virtual void updatePhysic(int);
    virtual void updateSceneNode(int);
    virtual void updateVisibility();
    virtual void render();
    virtual void updateState();
    virtual void setVehicle(Vehicle *);
    virtual Vehicle *getVehicle() const;
    static Player *s_player;
};

// Names one triangle of the height map. All bits set means no triangle.
struct TriangleUID {
    TriangleUID() : value(-1) {}
    TriangleUID(const TriangleUID &other) : value(other.value) {}

    int value;
};

vector3df GetRandomPosInsideTriangle(const TriangleUID &triangle);

namespace SpawnType {
enum Enum { CIVILIAN = 0, CAR = 1 }; // the names are inferred
}

struct SpawnPointInfo {
    // The names are inferred from the way in which a place is found.
    enum { RANDOM = 1, SIDEWALK = 2, ROAD = 3 };

    unsigned char placement;
    vector3df position;
    glitch::core::quaternion rotation;
    LevelObject *owner;
    TriangleUID triangle;
    float area;
};

struct PossibleSpawn {
    PossibleSpawn() {}

    // Puts the highest place first.
    bool operator<(const PossibleSpawn &other) const { return other.offset.Z < offset.Z; }

    SpawnPointInfo info;
    vector3df position;
    vector3df offset; // From the player.
    int lane;
    int laneCount;
};

extern std::vector<PossibleSpawn> gPossibleSpawns;
extern unsigned int gMaxSpawnPossibilities;

class SpawnPoint : public LevelObject {
public:
    int kind;
    unsigned char unknown_8c[12];
};

class SpawnZone : public SpawnPoint {
public:
    int Spawn(SpawnType::Enum type, bool isCop);
    int Spawn(const SpawnPointInfo &info, const vector3df &position, int lane, int laneCount, bool isCop);
    bool canSpawn(const SpawnPointInfo &info, const vector3df &position, int lane, int laneCount) const;
    int ComputeLaneCount(TriangleUID triangle);
    vector3df GetMovingCarPos(const SpawnPointInfo &info, int lane);
    vector3df GetPedestrianPos(const SpawnPointInfo &info, float along, bool unknown);

private:
    float box[6];
    std::vector<const SpawnPointInfo *> visiblePoints;
};

int SpawnZone::Spawn(SpawnType::Enum type, bool isCop)
{
    if (kind != type)
        return 0;

    lrand48();
    const vector3df playerPosition = Player::s_player->GetPosition();
    gPossibleSpawns.resize(0);
    for (size_t i = 0; i < visiblePoints.size(); ++i) {
        const SpawnPointInfo &info = *visiblePoints[i];
        vector3df position;
        int lane = 1;
        int laneCount = 1;
        if (info.placement == SpawnPointInfo::RANDOM) {
            position = GetRandomPosInsideTriangle(info.triangle);
        } else if (info.placement == SpawnPointInfo::ROAD) {
            laneCount = ComputeLaneCount(info.triangle);
            lane = glitch::os::Randomizer::rand() % laneCount + 1;
            position = GetMovingCarPos(info, lane);
        } else if (info.placement == SpawnPointInfo::SIDEWALK) {
            position = GetRandomPosInsideTriangle(info.triangle);
            position = GetPedestrianPos(info, lrand48() * (1.0f / 2147483648.0f), true);
        } else {
            position = info.position;
        }
        if (!canSpawn(info, position, lane, laneCount))
            continue;
        gPossibleSpawns.resize(gPossibleSpawns.size() + 1);
        PossibleSpawn &spawn = gPossibleSpawns.back();
        spawn.info = info;
        spawn.position = position;
        spawn.offset = vector3df(position.X - playerPosition.X, position.Y - playerPosition.Y,
                                 position.Z - playerPosition.Z);
        spawn.lane = lane;
        spawn.laneCount = laneCount;
        if (gPossibleSpawns.size() >= gMaxSpawnPossibilities)
            break;
    }

    std::sort(gPossibleSpawns.begin(), gPossibleSpawns.end());
    for (int i = 0; i < gPossibleSpawns.size(); ++i) {
        const PossibleSpawn &spawn = gPossibleSpawns[i];
        const int result = Spawn(spawn.info, spawn.position, spawn.lane, spawn.laneCount, isCop);
        if (result)
            return result;
    }
    return 0;
}
