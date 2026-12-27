// FLAGS: -O3 -fno-strict-aliasing -fsigned-char

typedef __SIZE_TYPE__ size_t;

void operator delete[](void *memory) throw();
void *CustomAlloc(size_t size, const char *file, int line, int category);

inline void *operator new[](size_t size, const char *file, int line, int category)
{
    return CustomAlloc(size, file, line, category);
}

namespace glitch {
namespace core {

template <class T>
class vector3d {
public:
    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d &other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d &operator/=(T value);
    vector3d &operator-=(const vector3d &other)
    {
        X -= other.X;
        Y -= other.Y;
        Z -= other.Z;
        return *this;
    }
    vector3d operator+(const vector3d &other) const
    {
        return vector3d(X + other.X, Y + other.Y, Z + other.Z);
    }

    T X;
    T Y;
    T Z;
};

template <class T>
class aabbox3d {
public:
    vector3d<T> getCenter() const
    {
        vector3d<T> center = MinEdge + MaxEdge;
        center /= T(2);
        return center;
    }

    vector3d<T> MinEdge;
    vector3d<T> MaxEdge;
};

}
}

typedef glitch::core::vector3d<float> vector3df;
typedef glitch::core::aabbox3d<float> aabbox3df;

extern bool gFastSunOcclusion;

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

// 156 bytes against 164: retail also stores X and Y of box.MinEdge in the result before it adds
// the offsets; this build drops those two stores.
vector3df SunOcclusionVolume::GetPointPosition(int x, int y, int z) const
{
    if (cellSize == 0)
        return box.getCenter();
    vector3df position = box.MinEdge;
    position.X += cellSize * x;
    position.Y += cellSize * y;
    position.Z += cellSize * z;
    return position;
}

static inline float lerp(float from, float to, float t)
{
    return from + t * (to - from);
}

// 800 bytes against 792: the instructions agree up to the last interpolation, where this build
// keeps the near value and the result in different registers and copies one to the other. Tried:
// one or several result variables, compound assignments, inline helpers and -fno-tree-ter.
// Interpolates between the cells around a position. The fast mode skips the Z axis.
float SunOcclusionVolume::GetLinearPoint(const vector3df &position, int direction, bool) const
{
    float result;
    if (cellSize == 0) {
        result = GetPoint(0, 0, 0, direction);
    } else {
        const float inverse = 1.0f / cellSize;
        float cellX = (position.X - box.MinEdge.X) * inverse;
        float cellY = (position.Y - box.MinEdge.Y) * inverse;
        float cellZ = (position.Z - box.MinEdge.Z) * inverse;
        if (cellX < 0)
            cellX = 0;
        if (cellY < 0)
            cellY = 0;
        if (cellZ < 0)
            cellZ = 0;
        if (cellX >= sizeX)
            cellX = sizeX - 1;
        if (cellY >= sizeY)
            cellY = sizeY - 1;
        if (cellZ >= sizeZ)
            cellZ = sizeZ - 1;
        const int x = cellX;
        const int y = cellY;
        const int z = cellZ;
        const float fractionX = cellX - x;
        const float fractionY = cellY - y;
        if (gFastSunOcclusion) {
            result = GetPoint(x, y, z, direction);
            result += fractionY * (GetPoint(x, y + 1, z, direction) - result);
            float far = GetPoint(x + 1, y, z, direction);
            far += fractionY * (GetPoint(x + 1, y + 1, z, direction) - far);
            result += fractionX * (far - result);
        } else {
            const float fractionZ = cellZ - z;
            result = lerp(GetPoint(x, y, z, direction), GetPoint(x, y, z + 1, direction), fractionZ);
            float far = lerp(GetPoint(x + 1, y, z, direction), GetPoint(x + 1, y, z + 1, direction), fractionZ);
            const float p01 = lerp(GetPoint(x, y + 1, z, direction), GetPoint(x, y + 1, z + 1, direction), fractionZ);
            const float p11 = lerp(GetPoint(x + 1, y + 1, z, direction), GetPoint(x + 1, y + 1, z + 1, direction), fractionZ);
            result = lerp(result, p01, fractionY);
            far = lerp(far, p11, fractionY);
            result = lerp(result, far, fractionX);
        }
    }
    return result;
}
