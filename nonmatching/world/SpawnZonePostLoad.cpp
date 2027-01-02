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

// The names of unused virtual functions are left out.
class LevelObject {
public:
    virtual void unknownSlot000();
    virtual void unknownSlot004();
    virtual void unknownSlot008();
    virtual void unknownSlot00c();
    virtual void unknownSlot010();
    virtual void unknownSlot014();
    virtual void unknownSlot018();
    virtual void unknownSlot01c();
    virtual void unknownSlot020();
    virtual void unknownSlot024();
    virtual void unknownSlot028();
    virtual void unknownSlot02c();
    virtual void unknownSlot030();
    virtual void unknownSlot034();
    virtual void unknownSlot038();
    virtual void PostLoad();
    virtual void unknownSlot040();
    virtual void unknownSlot044();
    virtual void unknownSlot048();
    virtual void unknownSlot04c();
    virtual void unknownSlot050();
    virtual void unknownSlot054();
    virtual void unknownSlot058();
    virtual void unknownSlot05c();
    virtual void unknownSlot060();
    virtual void unknownSlot064();
    virtual void unknownSlot068();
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
    virtual void PostLoad();

private:
    aabbox3df box;
    unsigned char unknown_b0[16];
    std::vector<SpawnPointInfo> points;
    unsigned char unknown_cc[24];
    bool unknown_e4;
};

// NONMATCHING: collects the points of a zone. 1,056 bytes as in retail and the same instructions, but the blocks stand in
// another order: retail places the body of the first loop (get the triangle, add the point) before the test of
// subkind for kind 1 and the second loop, this version after them. Retail also has the iterator in r5 and the point in
// r4, exchanged here. GCC orders both by the estimated frequency, so retail must have expected the body of the first loop
// more often. A branch hint on isPointInside() there gives the registers of retail but not the order.
// Tried: 25 forms of the choice of the kind (the one with "kind != 1 ||" gives 1,060 bytes), six of isPointInside() and
// 32 of the loops.
// Round 12: a scratch copy against the original libstdc++ 4.4.3 headers gave 816 or 2,696 bytes, because push_back() and
// isPointInside() are then inlined together or not at all. One attempt with the triangle declared before the height gave
// 1,064 bytes (first loop) and 1,060 bytes (both loops), with the block order unchanged.
void SpawnZone::PostLoad()
{
    if (kind == 2 || kind == 5) {
        for (std::vector<SpawnPoint *>::iterator it = gSpawnMgr.spawnPoints.begin(); it != gSpawnMgr.spawnPoints.end(); ++it) {
            SpawnPoint *point = *it;
            if (point->metatype != 437 && subkind == point->subkind) {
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
