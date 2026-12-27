// FLAGS: -O3 -fno-strict-aliasing -fsigned-char

namespace glitch {
namespace core {
template <class T> struct vector3d {
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d &operator=(const vector3d &other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }

    T X, Y, Z;
};
}
}
typedef glitch::core::vector3d<float> vector3df;

// Horizontal coordinates are stored in units of four.
struct HeightmapVertex {
    vector3df toPosition() const { return vector3df(x * 4, y * 4, z); }

    short x;
    short y;
    short z;
};

struct HeightmapTriangle {
    unsigned char unknown_00[12];
    unsigned short vertices[3];
    unsigned short wrongWay;
    int neighborsFlag;
    unsigned char unknown_18[8];
};

struct HeightmapLayer {
    HeightmapTriangle *triangles;
    unsigned char unknown_04[20];
    bool hasIntersections;
};

struct HeightmapSegment {
    unsigned char mainLayer;
    int unknown_04;
    HeightmapLayer *layers;
    int unknown_0c[2];
    HeightmapVertex *vertices;
    int unknown_18[3];
};

struct PhysicMgr {
    unsigned char unknown_00[12];
    HeightmapSegment *segments;
    unsigned char unknown_10[28];
    unsigned short *neighborsFlags;
};

extern PhysicMgr gPhysicMgr;

// Names one triangle of the height map.
class TriangleUID {
public:
    void getHeightmapPositions(vector3df &a, vector3df &b, vector3df &c) const
    {
        vector3df *positions[3] = { &a, &b, &c };
        const HeightmapSegment &segment = getSegment();
        const unsigned short *vertices = getTriangle().vertices;
        for (int i = 0; i < 3; ++i)
            *positions[i] = segment.vertices[vertices[i]].toPosition();
    }

private:
    const HeightmapSegment &getSegment() const { return gPhysicMgr.segments[m_segment]; }
    const HeightmapLayer &getLayer() const { return getSegment().layers[m_layer]; }
    const HeightmapTriangle &getTriangle() const { return getLayer().triangles[m_triangle]; }

    unsigned short m_unknown_00 : 1;
    unsigned short m_triangle : 15;
    unsigned short m_layer : 3;
    unsigned short m_segment : 13;
};

float GetArea(const vector3df &a, const vector3df &b, const vector3df &c);

// The area of a triangle of the height map.
float AreaFromTri(TriangleUID &triangle)
{
    vector3df a;
    vector3df b;
    vector3df c;
    triangle.getHeightmapPositions(a, b, c);
    return GetArea(a, b, c);
}
