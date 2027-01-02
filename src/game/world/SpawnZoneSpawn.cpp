// FLAGS: -O3 -fno-strict-aliasing
// Adapted in part from the matched Miami Vindication SpawnPoint.cpp. The
// container declarations follow src/game/core/Structs.h; the string keeps its
// reference counting inline here, as retail does.
typedef __SIZE_TYPE__ size_t;

extern "C" long lrand48();
extern "C" void *memmove(void *destination, const void *source, size_t size);

void *CustomAlloc(size_t size);
void *CustomAlloc(size_t size, const char *file, int line, int hint);
void CustomFree(void *memory, int hint);

inline void *operator new(size_t, void *place) throw() { return place; }

template <class T>
class GameAllocator {
public:
    GameAllocator() {}
    GameAllocator(const GameAllocator &) {}
    ~GameAllocator() {}

    size_t max_size() const { return size_t(-1) / sizeof(T); }
    T *allocate(size_t count) { return static_cast<T *>(CustomAlloc(count * sizeof(T))); }
    void deallocate(T *memory, size_t) { CustomFree(memory, 0); }
    void construct(T *place, const T &value) { ::new (place) T(value); }
    void destroy(T *object) { object->~T(); }
};

namespace __gnu_cxx {

template <class Pointer, class Container>
class __normal_iterator {
public:
    explicit __normal_iterator(const Pointer &pointer) : current(pointer) {}
    const Pointer &base() const { return current; }
    __typeof__(*Pointer()) &operator*() const { return *current; }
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

private:
    Pointer current;
};

template <class Pointer, class Container>
inline bool operator!=(const __normal_iterator<Pointer, Container> &left,
                       const __normal_iterator<Pointer, Container> &right)
{
    return left.base() != right.base();
}

}

namespace std {

void __throw_length_error(const char *message) __attribute__((noreturn));

template <class T>
inline const T &max(const T &a, const T &b)
{
    return a < b ? b : a;
}

template <class Char>
struct char_traits;

int exchangeAndAdd(int *value, int amount); // unnamed in retail
void atomicAdd(int *value, int amount);     // unnamed in retail

template <class Char, class Traits, class Alloc>
class basic_string {
    struct _Rep {
        size_t length;
        size_t capacity;
        int references;

        static size_t _S_empty_rep_storage[];
        static _Rep &empty() { return *reinterpret_cast<_Rep *>(&_S_empty_rep_storage); }

        Char *text() { return reinterpret_cast<Char *>(this + 1); }
        bool isLeaked() const { return references < 0; }
        void _M_destroy(const Alloc &allocator)
        {
            Alloc(allocator).deallocate(reinterpret_cast<Char *>(this), 0);
        }
        void _M_dispose(const Alloc &allocator)
        {
            if (__builtin_expect(this != &empty(), false)) {
                if (exchangeAndAdd(&references, -1) <= 0)
                    _M_destroy(allocator);
            }
        }
        Char *_M_refcopy()
        {
            if (__builtin_expect(this != &empty(), false))
                atomicAdd(&references, 1);
            return text();
        }
        Char *_M_clone(const Alloc &allocator, size_t extra = 0);
        Char *_M_grab(const Alloc &first, const Alloc &second)
        {
            return (!isLeaked() && first == second) ? _M_refcopy() : _M_clone(first);
        }
    };

public:
    basic_string() : data(_Rep::empty().text()) {}
    ~basic_string() { rep()->_M_dispose(this->get_allocator()); }

    basic_string &operator=(const basic_string &other) { return assign(other); }
    basic_string &assign(const basic_string &other)
    {
        if (rep() != other.rep()) {
            const Alloc allocator = this->get_allocator();
            Char *copy = other.rep()->_M_grab(allocator, other.get_allocator());
            rep()->_M_dispose(allocator);
            data = copy;
        }
        return *this;
    }
    Alloc get_allocator() const { return Alloc(); }

private:
    _Rep *rep() const { return reinterpret_cast<_Rep *>(data) - 1; }

    Char *data;
};

template <class T, class Alloc = GameAllocator<T> >
class vector {
public:
    typedef __gnu_cxx::__normal_iterator<T *, vector> iterator;

    vector() : first(0), last(0), limit(0) {}
    vector(const vector &other);
    ~vector()
    {
        destroy(first, last);
        deallocate(first, limit - first);
    }

    vector &operator=(const vector &other);

    iterator begin() { return iterator(first); }
    iterator end() { return iterator(last); }
    size_t size() const { return size_t(last - first); }
    size_t max_size() const { return Alloc().max_size(); }
    bool empty() const { return first == last; }
    T &operator[](size_t index) { return *(first + index); }
    const T &operator[](size_t index) const { return *(first + index); }
    T &back() { return *(last - 1); }
    const T &back() const { return *(last - 1); }

    void push_back(const T &value)
    {
        if (last != limit) {
            Alloc().construct(last, value);
            ++last;
        } else
            _M_insert_aux(end(), value);
    }
    void pop_back()
    {
        --last;
        Alloc().destroy(last);
    }
    void resize(size_t count, T value = T())
    {
        if (count < size())
            erase_at_end(first + count);
        else
            _M_fill_insert(end(), count - size(), value);
    }
    void clear() { erase_at_end(first); }
    iterator erase(iterator position)
    {
        if (position.base() + 1 != last)
            copy_down(position.base() + 1, last, position.base());
        --last;
        Alloc().destroy(last);
        return position;
    }
    void resizeRecord(size_t count); // unnamed in retail

    void _M_insert_aux(iterator position, const T &value);
    void _M_fill_insert(iterator position, size_t count, const T &value);

private:
    static void destroy(T *from, T *to)
    {
        for (; from != to; ++from)
            from->~T();
    }
    T *allocate(size_t count) { return count != 0 ? Alloc().allocate(count) : 0; }
    void deallocate(T *memory, size_t count)
    {
        if (memory)
            Alloc().deallocate(memory, count);
    }
    // For element types that memmove may copy, as std::copy does.
    static void copy_down(T *from, T *to, T *result)
    {
        memmove(result, from, (to - from) * sizeof(T));
    }
    void erase_at_end(T *position)
    {
        destroy(position, last);
        last = position;
    }
    size_t _M_check_len(size_t count, const char *message) const
    {
        if (max_size() - size() < count)
            __throw_length_error(message);
        const size_t length = size() + max(size(), count);
        return (length < size() || length > max_size()) ? max_size() : length;
    }
    static T *copy(T *from, T *to, T *result)
    {
        for (; from != to; ++from, ++result)
            Alloc().construct(result, *from);
        return result;
    }

    T *first;
    T *last;
    T *limit;
};

// The unrolled search that libstdc++ uses for random access iterators.
template <class Iterator, class T>
inline Iterator find(Iterator first, Iterator last, const T &value)
{
    int trips = (last.base() - first.base()) >> 2;
    for (; trips > 0; --trips) {
        if (*first == value)
            return first;
        ++first;
        if (*first == value)
            return first;
        ++first;
        if (*first == value)
            return first;
        ++first;
        if (*first == value)
            return first;
        ++first;
    }
    switch (last.base() - first.base()) {
    case 3:
        if (*first == value)
            return first;
        ++first;
    case 2:
        if (*first == value)
            return first;
        ++first;
    case 1:
        if (*first == value)
            return first;
        ++first;
    case 0:
    default:
        return last;
    }
}

template <class Iterator>
inline void iter_swap(Iterator a, Iterator b)
{
    __typeof__(*a) value = *a;
    *a = *b;
    *b = value;
}

template <class Iterator>
inline void random_shuffle(Iterator first, Iterator last)
{
    if (first != last) {
        for (Iterator i(first.base() + 1); i != last; ++i)
            iter_swap(i, Iterator(first.base() + lrand48() % ((i.base() - first.base()) + 1)));
    }
}

}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > String;

template <class T>
inline bool operator==(const GameAllocator<T> &, const GameAllocator<T> &)
{
    return true;
}

namespace glitch {
namespace core {
template <class T> struct vector3d {
    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    T getDistanceSQ(const vector3d &other) const
    {
        return vector3d(X - other.X, Y - other.Y, Z - other.Z).getLengthSQ();
    }
    T getLengthSQ() const { return X * X + Y * Y + Z * Z; }

    T X, Y, Z;
};

class quaternion {
public:
    vector3d<float> operator*(const vector3d<float> &vector) const;

private:
    float X, Y, Z, W;
};

template <class T> struct aabbox3d {
    // An empty box: every point that is added extends it.
    aabbox3d()
        : MinEdge(3.4028234663852886e+38f, 3.4028234663852886e+38f, 3.4028234663852886e+38f),
          MaxEdge(-3.4028234663852886e+38f, -3.4028234663852886e+38f, -3.4028234663852886e+38f)
    {
    }
    aabbox3d(const vector3d<T> &minimum, const vector3d<T> &maximum) : MinEdge(minimum), MaxEdge(maximum) {}

    vector3d<T> MinEdge;
    vector3d<T> MaxEdge;
};
}
}

typedef glitch::core::vector3d<float> vector3df;
typedef glitch::core::aabbox3d<float> aabbox3df;

inline void *operator new(size_t size, const char *file, int line, int tag)
{
    return CustomAlloc(size, file, line, tag);
}

struct Rtti;
class DataStream {
public:
    int ReadInt();
};

struct TriangleUID {
    TriangleUID() : value(0xffffffff), unknown_04(0) {}
    TriangleUID(const TriangleUID &other) : value(other.value), unknown_04(other.unknown_04) {}

    union {
        unsigned int value;
        struct {
            unsigned int unknown : 1;
            unsigned int triangle : 15;
            unsigned int mesh : 3;
            unsigned int room : 13;
        };
    };
    int unknown_04;
};

vector3df GetRandomPosInsideTriangle(const TriangleUID &triangle);
bool Intersect(const vector3df &center, float radius, const aabbox3df &box);

namespace Structs {
struct GameObjectBasic {
    GameObjectBasic() {}
    ~GameObjectBasic();
    void Read(DataStream &stream);

    int unknown_00;
    String name;
    int unknown_08;
    std::vector<int> unknown_0c;
    int unknown_18[4];
    String unknown_28;
    int unknown_2c;
    String unknown_30;
    String unknown_34;
    int unknown_38[11];
};

struct SpawnPoint : GameObjectBasic {
    void Read(DataStream &stream)
    {
        GameObjectBasic::Read(stream);
        unknown_64 = stream.ReadInt();
        unknown_68.resizeRecord(stream.ReadInt());
        for (int i = 0; i < unknown_68.size(); ++i)
            unknown_68[i] = stream.ReadInt();
        unknown_74 = stream.ReadInt();
    }

    int unknown_64;
    std::vector<int> unknown_68;
    int unknown_74;
};

struct SpawnZone : SpawnPoint {
    void Read(DataStream &stream)
    {
        SpawnPoint::Read(stream);
        zoneType = stream.ReadInt();
        unknown_7c = stream.ReadInt();
        unknown_80 = stream.ReadInt();
        boxMax[0] = stream.ReadInt();
        boxMax[1] = stream.ReadInt();
        boxMax[2] = stream.ReadInt();
        boxMin[0] = stream.ReadInt();
        boxMin[1] = stream.ReadInt();
        boxMin[2] = stream.ReadInt();
    }

    int zoneType;
    int unknown_7c;
    int unknown_80;
    int boxMax[3];
    int boxMin[3];
};
}

class LevelObject;

class LevelObjectPrimaryBase {
public:
    virtual const Rtti *GetRtti() const = 0;
};

class LevelObjectNotifier {
public:
    virtual void notify(int event, LevelObject *source) = 0;
};

namespace glitch {
namespace scene {
class ISceneNode;
}

namespace video {
class IVideoDriver;
}
}

class Character;
class Vehicle;
class b2Body;
typedef void (*SceneNodeCleanup)(int, glitch::scene::ISceneNode *, int, void **);

// The names and the parameters of the virtual functions are those of the retail virtual table; their return types are
// inferred.
class LevelObject : public LevelObjectPrimaryBase, public LevelObjectNotifier {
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
    virtual void notify(int event, LevelObject *source);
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
    virtual glitch::core::vector3d<float> GetPosition() const;
    virtual const glitch::core::quaternion &GetRotation() const;
    virtual glitch::core::vector3d<float> GetRight() const;
    virtual glitch::core::vector3d<float> GetFront() const;
    virtual void SetPosition(const glitch::core::vector3d<float> &);
    virtual void SetRotation(const glitch::core::vector3d<float> &);
    virtual void SetRotation(const glitch::core::quaternion &);
    virtual void moveTo(LevelObject *);
    virtual b2Body *getBody() const;
    virtual int getMaxHealth() const;
    virtual int getHealth() const;
    virtual bool isDead() const;
    virtual bool isAlive() const;
    virtual float getSpeed() const;
    virtual glitch::core::vector3d<float> getLinearVelocity() const;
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
    virtual void notifyInRange();
    virtual void notifyOutOfRange();

    unsigned char unknown_08[72];
    int metatype;
    unsigned char unknown_54[52];
};

struct SpawnPointInfo {
    unsigned char unknown_00[16];
    glitch::core::quaternion rotation;
    LevelObject *owner;
    TriangleUID triangle;
};

namespace Metatype {
enum Enum { INVALID = -1 };
}

class SpawnPoint : public LevelObject {
public:
    SpawnPoint(bool isZone, bool unknown);
    virtual ~SpawnPoint() {}
    virtual const Rtti *GetRtti() const;
    virtual void Release();
    void Load(const Structs::SpawnPoint &data);

    static LevelObject *getSpawnObject(Metatype::Enum metatype);
    LevelObject *SpawnCop(const SpawnPointInfo &info, int level);

    int kind;
    unsigned char unknown_8c[12];
};

struct SpawnInfo {
    unsigned char unknown_00[16];
    float radius;
    float minDistanceSquared;
    float maxDistanceSquared;
    vector3df innerCenter;
    vector3df outerCenter;
};

extern SpawnInfo gSpawnInfos[];

inline const SpawnInfo &getSpawnInfo(int kind)
{
    switch (kind) {
    case 0:
        // Indexing with kind instead of 0 merges this case with the default
        // case only after branch probabilities are set, as in retail: the
        // default code then comes first.
        return gSpawnInfos[kind];
    case 1:
        return gSpawnInfos[1];
    case 2:
        return gSpawnInfos[2];
    case 3:
        return gSpawnInfos[3];
    case 4:
        return gSpawnInfos[4];
    case 5:
        return gSpawnInfos[5];
    default:
        return gSpawnInfos[0];
    }
}

class SpawnZone;

class SpawnMetatype {
public:
    void Grab(SpawnZone *zone);
    void Drop();

    unsigned char unknown_00[20];
    std::vector<int> variants;
    unsigned char unknown_20[24];
};

class SpawnMgr {
public:
    void Add(SpawnZone *zone);
    bool IsForceRespawn();

    unsigned char unknown_0000[160];
    SpawnMetatype metatypes[1024]; // the count follows from the offset of zones
    std::vector<SpawnZone *> zones;
};

extern SpawnMgr gSpawnMgr;

struct NavTriangle {
    unsigned char unknown_00[18];
    unsigned char unknown_12 : 6;
    unsigned char laneCount : 2;
    unsigned char unknown_13[13];
};

struct NavMesh {
    NavTriangle *triangles;
    unsigned char unknown_04[24];
};

struct NavRoom {
    unsigned char unknown_00[8];
    NavMesh *meshes;
    unsigned char unknown_0c[24];
};

class PhysicMgr {
public:
    unsigned char unknown_00[12];
    NavRoom *rooms;
};

extern PhysicMgr gPhysicMgr;

class WantedLevelManager {
public:
    static WantedLevelManager *getInstance();

    int unknown_00;
    int level;
};

struct MetatypeInfo { // the name is inferred
    unsigned char unknown_00[36];
    std::vector<int> locks; // the name is inferred
    unsigned char unknown_30[8];
};

class GameObjectManager {
public:
    static GameObjectManager sGom;

    unsigned char unknown_00[16];
    MetatypeInfo *metatypes;
};

class Player : public LevelObject {
public:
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

class NPC;

class SpawnZone : public SpawnPoint {
public:
    static const Rtti sRtti;

    static SpawnZone *New(bool unknown);
    static SpawnZone *NewAndLoad(DataStream &stream, bool unknown);
    static SpawnZone *NewAndLoad(const Structs::SpawnZone &data, bool unknown);
    static void Remove(SpawnZone *zone);

    SpawnZone(bool unknown);
    virtual ~SpawnZone();
    virtual const Rtti *GetRtti() const { return &sRtti; }
    virtual void Release();
    virtual void notifyInRange();
    virtual void notifyOutOfRange();
    virtual void Load(const Structs::SpawnZone &data);

    int Spawn(const SpawnPointInfo &info, const vector3df &position, int unknown_1, int unknown_2, bool cop);
    void PostLoad(LevelObject *object, const SpawnPointInfo &info, const vector3df &position, int unknown_1, int unknown_2, NPC *leader);
    bool IsVisible() const;
    bool IsPointVisible(const vector3df &position) const;
    static bool IsPointVisible(int kind, const vector3df &position);
    vector3df GetFront(const SpawnPointInfo &info) const;
    vector3df GetPedestrianPos(const SpawnPointInfo &info, float time, bool unknown);
    int peekSpawnedMetatype(const SpawnPointInfo &info) const;
    int ComputeLaneCount(TriangleUID uid);

private:
    aabbox3df box;
    std::vector<int> unknown_b0;
    String name;
    std::vector<int> unknown_c0;
    int unknown_cc;
    int unknown_d0;
    int unknown_d4;
    vector3df unknown_d8;
    bool unknown_e4;
};

// Whether a variant still has to be unlocked. The name is inferred.
template <class Info> inline bool isLocked(const Info &info)
{
    return !info.locks.empty() && info.locks[0] >= 0;
}

// These explicit instances keep an offline copy, so GCC expands the calls late. That decides the order of the constants
// and of the instructions in the loop.
template bool isLocked<MetatypeInfo>(const MetatypeInfo &);
template size_t std::vector<int>::size() const;
template void std::random_shuffle(std::vector<int>::iterator, std::vector<int>::iterator);

// Spawns a police officer, or a random free variant of the metatype of the zone.
int SpawnZone::Spawn(const SpawnPointInfo &info, const vector3df &position, int unknown_1, int unknown_2, bool cop)
{
    int type = metatype;
    if (info.owner)
        type = info.owner->metatype;
    LevelObject *object;
    if (!cop) {
        std::vector<int> &variants = gSpawnMgr.metatypes[type].variants;
        std::random_shuffle(variants.begin(), variants.end());
        Player::s_player->getVehicle();
        object = 0;
        for (int i = 0; i < variants.size(); ++i) {
            const int variant = gSpawnMgr.metatypes[type].variants[i];
            if (variant == -1)
                continue;
            const MetatypeInfo &metatypeInfo = GameObjectManager::sGom.metatypes[variant];
            if (isLocked(metatypeInfo))
                continue;
            object = getSpawnObject(static_cast<Metatype::Enum>(variant));
            if (object)
                break;
        }
        if (object)
            PostLoad(object, info, position, unknown_1, unknown_2, 0);
    } else {
        object = SpawnCop(info, WantedLevelManager::getInstance()->level);
        if (object)
            PostLoad(object, info, position, unknown_1, unknown_2, 0);
    }
    return 1;
}
