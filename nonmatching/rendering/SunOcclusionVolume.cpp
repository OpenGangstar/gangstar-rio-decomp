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

static inline float lerp(float from, float to, float t)
{
    return from + t * (to - from);
}

// NONMATCHING: 800 bytes, retail 792. The instructions agree up to the last interpolation of the two modes. There GCC
// expands the difference into the register of the result, so the near value needs a register of its own and a copy at
// the end; retail keeps both in s22. With the four values of the fast mode read before its interpolations the size is
// 792 and the copy is gone, but retail interpolates each pair at once (37 words differ). Tried: named, nested, changed
// and constant values, one or several results, early returns, twelve forms of lerp(), an inline function for the plane
// and one for the last step, and single optimization flags.
// Round 9, two attempts of 28 and 33 variants: a shared last step is 788 bytes; the slow mode as the first branch, or the
// single cell as the last one, is 796. The expanded instructions are right. The copy comes from the register allocator,
// which gives the near value and the result two registers, because no copy and no PHI joins them.
// Round 11, one attempt of 37 variants: five forms of the fast mode, three of the slow mode, interpolation in place, by
// value, by reference and in single steps, and an array for the two lines. All have 800 bytes and the same differences.
// Round 13, four attempts: other exits and branch orders, the result in a structure, a union or an array, other tests of
// the cell size, and lerp() expanded late change nothing useful. In the allocator's dump the near and the far value of
// the fast mode have the same priority; the far value is assigned first and takes s22. Retail's registers would follow
// if the result were one register variable in the whole function, which would put the far value into s16.
// Round 15, two attempts (41 and 30 variants): forms of the clamping, of the vector arithmetic, loops, updates by
// reference and helpers for one line give the same copy. Cause, from the dump of the allocator: the near value after its
// update and the far value of the fast mode have equal priority (cost 9270, three uses each). On a tie GCC pushes the one
// with the lower number first, here the near value, so the far value is coloured before it and takes s22. One more use
// of the near value, or one register for it before and after the update, would give retail's s22 and s16.
// Round 16, one attempt of 27 variants: near and far declared in either order, in the block or at the start of the function,
// only one of them named, and the difference as a value of its own. All have 800 bytes and the copy.
// Round 21, six attempts. The two extra instructions are the copies of the near value and of the result. Fifty combinations of
// lerp() for the two modes, 50 of updates in the function with helpers that are expanded early, 49 with helpers that are
// expanded late, and a structure, union or array for the near value give the same copies. If the near value is updated by a
// function that is really called, near and result share s22 and the far value gets s16 as in retail, but the calls are wrong.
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
