// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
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
    vector3d operator+(const vector3d &other) const;
    vector3d operator-(const vector3d &other) const;
    vector3d operator*(T factor) const;

    T X, Y, Z;
};
}
}

typedef glitch::core::vector3d<float> vector3df;

struct TriangleUID {
    TriangleUID(const TriangleUID &other) : value(other.value) {}
    vector3df getHeightmapPosition(int corner) const;

    union {
        unsigned int value;
        struct {
            unsigned int unknown : 1;
            unsigned int triangle : 15;
            unsigned int mesh : 3;
            unsigned int room : 13;
        };
    };
};

class LevelObject;

struct SpawnPointInfo {
    int unknown_00;
    vector3df position;
    float rotation[4];
    LevelObject *owner;
    TriangleUID triangle;
    int unknown_28;
};

struct NavTriangle {
    unsigned char unknown_00[18];
    // The numbers count the edges from 1; 0 means none. The names are inferred.
    unsigned char borderEdge : 2;
    unsigned char laneEdge : 2;
    unsigned char unknown_12 : 2;
    unsigned char laneCount : 2;
    unsigned char unknown_13[13];
};

struct NavMesh {
    NavTriangle *triangles;
    unsigned char unknown_04[24];
};

struct NavRoom {
    unsigned char roadMesh; // the name is inferred
    unsigned char unknown_01[7];
    NavMesh *meshes;
    unsigned char unknown_0c[24];
};

class PhysicMgr {
public:
    unsigned char unknown_00[12];
    NavRoom *rooms;
};

extern PhysicMgr gPhysicMgr;

class SpawnZone {
public:
    int ComputeLaneCount(TriangleUID triangle);
    vector3df GetMovingCarPos(const SpawnPointInfo &info, int lane);
};

// NONMATCHING: 880 bytes, the right size; 12 words differ. Before the second call of the first branch retail already
// starts the division for the third corner; GCC does so after the call here.
vector3df SpawnZone::GetMovingCarPos(const SpawnPointInfo &info, int lane)
{
    vector3df position = info.position;
    const TriangleUID triangle = info.triangle;
    if (triangle.mesh == gPhysicMgr.rooms[triangle.room].roadMesh) {
        const int laneCount = ComputeLaneCount(triangle);
        const float across = (2.0f * lane - 1.0f) / (2.0f * laneCount);
        const float along = lrand48() * (1.0f / 2147483648.0f);
        const NavTriangle &data = gPhysicMgr.rooms[triangle.room].meshes[triangle.mesh].triangles[triangle.triangle];
        const int laneEdge = data.laneEdge;
        const int borderEdge = data.borderEdge;
        if (laneEdge != 0) {
            vector3df a, b, c;
            const int corner = laneEdge - 1;
            a = triangle.getHeightmapPosition((corner + 1) % 3);
            b = triangle.getHeightmapPosition((corner + 2) % 3);
            c = triangle.getHeightmapPosition(corner % 3);
            position = vector3df(b.X + along * across * (c.X - b.X) + (1.0f - across) * (a.X - b.X),
                                 b.Y + along * across * (c.Y - b.Y) + (1.0f - across) * (a.Y - b.Y),
                                 b.Z + along * across * (c.Z - b.Z) + (1.0f - across) * (a.Z - b.Z));
        } else if (borderEdge != 0) {
            vector3df a, b, c;
            a = triangle.getHeightmapPosition((borderEdge - 1) % 3);
            b = triangle.getHeightmapPosition(borderEdge % 3);
            c = triangle.getHeightmapPosition((borderEdge + 1) % 3);
            position = b + (c - b) * ((1.0f - across) * along) + (a - b) * across;
        }
    }
    return position;
}
