// FLAGS: -O3 -fno-strict-aliasing
// Retail passes vectors by hidden reference and copies them member by member
// here, so this vector3d declares its copy functions.
namespace glitch {
namespace core {
template <class T> struct vector3d {
    vector3d() {}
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

template <class T> struct aabbox3d {
    bool isPointInside(const vector3d<T> &p) const
    {
        bool inside = MinEdge.X <= p.X && p.X <= MaxEdge.X;
        inside &= MinEdge.Y <= p.Y && p.Y <= MaxEdge.Y;
        inside &= MinEdge.Z <= p.Z && p.Z <= MaxEdge.Z;
        return inside;
    }
    vector3d<T> MinEdge;
    vector3d<T> MaxEdge;
};
struct quaternion { float X, Y, Z, W; };
}

}

typedef glitch::core::vector3d<float> vector3df;
typedef glitch::core::aabbox3d<float> aabbox3df;

template <class T> class GameAllocator {};
namespace std {
template <class Pointer> class normal_iterator {
public:
    explicit normal_iterator(const Pointer &pointer) : current(pointer) {}
    const Pointer &base() const { return current; }
    __typeof__(*Pointer()) &operator*() const { return *current; }
    normal_iterator &operator++()
    {
        ++current;
        return *this;
    }

private:
    Pointer current;
};

template <class Pointer>
inline bool operator!=(const normal_iterator<Pointer> &left, const normal_iterator<Pointer> &right)
{
    return left.base() != right.base();
}

template <class T, class A = GameAllocator<T> > class vector {
public:
    typedef normal_iterator<T *> iterator;
    iterator begin() { return iterator(first); }
    iterator end() { return iterator(last); }
    void push_back(const T &value);
    unsigned int size() const { return static_cast<unsigned int>(last - first); }
    const T &operator[](unsigned int index) const { return *(first + index); }

private:
    T *first;
    T *last;
    T *limit;
};
}

namespace glitch {
namespace scene {
class ISceneNode;
}
}

class Rtti;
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

    unsigned char unknown_04[76];
    int metatype;
    unsigned char unknown_54[24];
    vector3df position;
    unsigned char unknown_78[16];
};

// The union keeps variables of this type out of shared stack slots, as in retail.
struct TriangleUID {
    TriangleUID() {}
    TriangleUID(const TriangleUID &other) : value(other.value) {}

    union {
        unsigned int value;
        struct {
            unsigned short tile;
            unsigned short index;
        };
    };
};
struct SpawnPointInfo {
    int unknown_00;
    vector3df position;
    glitch::core::quaternion rotation;
    LevelObject *owner;
    TriangleUID triangle;
    float area;
};
class PhysicAttributes {
public:
    static TriangleUID GetTriangleFromPos(const vector3df &position, float &height);
    static void FillPointsFromZone(int kind, int subkind, const aabbox3df &box, std::vector<SpawnPointInfo> &points);
};
float AreaFromTri(TriangleUID &triangle);
class SpawnPoint : public LevelObject {
public:
    int kind;
    int subkind;
    unsigned char unknown_90[8];
};
class SpawnMgr {
public:
    unsigned char unknown_0000[57504];
    std::vector<SpawnPoint *> zones;
    std::vector<SpawnPoint *> spawnPoints;
};
extern SpawnMgr gSpawnMgr;

class SpawnZone : public SpawnPoint {
public:
    void PostLoad();

private:
    aabbox3df box;
    unsigned char unknown_b0[16];
    std::vector<SpawnPointInfo> points;
    unsigned char unknown_cc[24];
    bool unknown_e4;
};

// Collects the points of a zone. The local "wanted" gives its two tests even chances, so GCC expects the body of the first
// loop more often and places it before the second loop, as in retail.
void SpawnZone::PostLoad()
{
    if (kind == 2 || kind == 5) {
        for (std::vector<SpawnPoint *>::iterator it = gSpawnMgr.spawnPoints.begin(); it != gSpawnMgr.spawnPoints.end(); ++it) {
            SpawnPoint *point = *it;
            const bool wanted = point->metatype != 437 && subkind == point->subkind;
            if (wanted) {
                const vector3df position = point->GetPosition();
                if (box.isPointInside(position)) {
                    float height = -999999.0f;
                    TriangleUID triangle = PhysicAttributes::GetTriangleFromPos(position, height);
                    SpawnPointInfo info = {0, position};
                    info.rotation = point->GetRotation();
                    info.owner = point;
                    info.triangle = triangle;
                    info.area = 1.0f;
                    points.push_back(info);
                }
            }
        }
    } else if (kind == 1 && subkind == 2) {
        for (std::vector<SpawnPoint *>::iterator it = gSpawnMgr.spawnPoints.begin(); it != gSpawnMgr.spawnPoints.end(); ++it) {
            SpawnPoint *point = *it;
            if (point->subkind == 2) {
                const vector3df position = point->GetPosition();
                if (box.isPointInside(position)) {
                    float height;
                    TriangleUID triangle = PhysicAttributes::GetTriangleFromPos(position, height);
                    if (triangle.value != 0xffffffff) {
                        SpawnPointInfo info = {0, position};
                        info.rotation = point->GetRotation();
                        info.owner = point;
                        info.triangle = triangle;
                        info.area = AreaFromTri(triangle);
                        points.push_back(info);
                    }
                }
            }
        }
    } else if (kind != 4) {
        PhysicAttributes::FillPointsFromZone(kind, subkind, box, points);
    }
}
