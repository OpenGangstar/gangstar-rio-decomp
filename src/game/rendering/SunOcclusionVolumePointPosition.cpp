// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-early-inlining
// -fno-early-inlining is fitted and stands for other callers or larger helpers in retail's file, which are not known:
// without it 34 of the 41 words of SunOcclusionVolume::GetPointPosition() differ.

namespace glitch {
namespace core {

template <class T>
class vector3d {
public:
    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d &other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d &operator/=(T value);
    vector3d &operator=(const vector3d &other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }
    vector3d &operator+=(const vector3d &other)
    {
        X += other.X;
        Y += other.Y;
        Z += other.Z;
        return *this;
    }
    vector3d operator+(const vector3d &other) const
    {
        vector3d result(*this);
        result += other;
        return result;
    }

    T X;
    T Y;
    T Z;
};

template <class T>
class aabbox3d {
public:
    vector3d<T> MinEdge;
    vector3d<T> MaxEdge;
};

}
}

typedef glitch::core::vector3d<float> vector3df;
typedef glitch::core::aabbox3d<float> aabbox3df;

// A box divided into cells, with one bit per cell and sun direction: whether the sun is visible.
class SunOcclusionVolume {
public:
    SunOcclusionVolume(int id, aabbox3df box, float cellSize, int directions);
    ~SunOcclusionVolume();
    void CreatePoints();
    float GetPoint(int x, int y, int z, int direction) const;
    float GetLinearPoint(const vector3df &position, int direction, bool unused) const;
    vector3df GetPointPosition(int x, int y, int z) const;

private:
    // All member names are inferred.
    unsigned char *points;
    aabbox3df box;
    float cellSize; // 0 stands for a single cell.
    int sizeX;
    int sizeY;
    int sizeZ;
    int cellCount;
    int id;
    int directions;
};

// Returns the corner of a cell, or the center of the box if it is a single cell. Both cases share
// one variable, so GCC builds it in the caller's memory.
vector3df SunOcclusionVolume::GetPointPosition(int x, int y, int z) const
{
    vector3df position;
    if (cellSize == 0) {
        position = box.MinEdge + box.MaxEdge;
        position /= 2.0f;
    } else {
        const float size = cellSize;
        position = box.MinEdge;
        position.X += size * x;
        position.Y += size * y;
        position.Z += size * z;
    }
    return position;
}
