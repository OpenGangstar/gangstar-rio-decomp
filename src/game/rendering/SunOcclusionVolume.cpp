// FLAGS: -O3 -fno-strict-aliasing -fsigned-char

typedef __SIZE_TYPE__ size_t;

void operator delete[](void *memory) throw();
void *CustomAlloc(size_t size, const char *file, int line, int category);

inline void *operator new[](size_t size, const char *file, int line, int category)
{
    return CustomAlloc(size, file, line, category);
}

inline void *operator new(size_t size, const char *file, int line, int category)
{
    return CustomAlloc(size, file, line, category);
}

extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);
extern bool gFastSunOcclusion;

namespace boost {

template <class T>
class intrusive_ptr {
public:
    T *operator->() const
    {
        // The file name and line are those retail passes to the assertion.
        if (px == 0)
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__, "px != 0");
        return px;
    }

private:
    T *px;
};

}

namespace glitch {
namespace io {

class IReadFile {
public:
    // The names of the unused virtual functions are not known.
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual int read(void *buffer, unsigned int size);
};

}

namespace core {

template <class T>
class vector3d {
public:
    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d &other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d &operator/=(T value)
    {
        const T inverse = T(1) / value;
        X *= inverse;
        Y *= inverse;
        Z *= inverse;
        return *this;
    }
    vector3d &operator-=(const vector3d &other)
    {
        X -= other.X;
        Y -= other.Y;
        Z -= other.Z;
        return *this;
    }

    T X;
    T Y;
    T Z;
};

template <class T>
class aabbox3d {
public:
    aabbox3d(T minX, T minY, T minZ, T maxX, T maxY, T maxZ) : MinEdge(minX, minY, minZ), MaxEdge(maxX, maxY, maxZ) {}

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
    static SunOcclusionVolume *Load(boost::intrusive_ptr<glitch::io::IReadFile> &file, int version);
    void CreatePoints();
    float GetLinearPoint(const vector3df &position, int direction, bool unused) const;
    float GetPoint(int x, int y, int z, int direction) const;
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

SunOcclusionVolume::SunOcclusionVolume(int id, aabbox3df box, float cellSize, int directions)
    : box(box), cellSize(cellSize), id(id), directions(directions)
{
    vector3df extent = box.MaxEdge;
    extent -= box.MinEdge;
    if (cellSize == 0) {
        sizeX = 1;
        sizeY = 1;
        sizeZ = 1;
    } else {
        sizeX = int(extent.X / cellSize + 0.5f) + 1;
        sizeY = int(extent.Y / cellSize + 0.5f) + 1;
        sizeZ = int(extent.Z / cellSize + 0.5f) + 1;
    }
    cellCount = sizeX * sizeY * sizeZ;
}

SunOcclusionVolume::~SunOcclusionVolume()
{
    delete[] points;
}

SunOcclusionVolume *SunOcclusionVolume::Load(boost::intrusive_ptr<glitch::io::IReadFile> &file, int version)
{
    int id;
    float minX, minY, minZ, maxX, maxY, maxZ;
    file->read(&id, 4);
    file->read(&minX, 4);
    file->read(&minY, 4);
    file->read(&minZ, 4);
    file->read(&maxX, 4);
    file->read(&maxY, 4);
    file->read(&maxZ, 4);
    aabbox3df box(minX, minY, minZ, maxX, maxY, maxZ);
    float cellSize;
    file->read(&cellSize, 4);
    int directions = 1;
    if (version > 1)
        file->read(&directions, 4);
    SunOcclusionVolume *volume = new ("e:\\HRP\\GangstarRio\\project_vs2008/../sources/Game/SunOcclusion/SunOcclusionVolume.cpp", 77, 1)
        SunOcclusionVolume(id, box, cellSize, directions);
    int unused; // Read and ignored; its meaning is not known.
    file->read(&unused, 4);
    volume->CreatePoints();
    const int bitCount = volume->cellCount * volume->directions;
    file->read(volume->points, (bitCount + 7) / 8);
    return volume;
}

void SunOcclusionVolume::CreatePoints()
{
    // The file name and line are those retail passes to the allocator.
    points = new ("e:\\HRP\\GangstarRio\\project_vs2008/../sources/Game/SunOcclusion/SunOcclusionVolume.cpp", 135, 2)
        unsigned char[(cellCount * directions + 7) / 8];
}

float SunOcclusionVolume::GetPoint(int x, int y, int z, int direction) const
{
    if (x < 0)
        x = 0;
    if (y < 0)
        y = 0;
    if (z < 0)
        z = 0;
    if (x >= sizeX)
        x = sizeX - 1;
    if (y >= sizeY)
        y = sizeY - 1;
    if (z >= sizeZ)
        z = sizeZ - 1;
    const int index = direction * cellCount + (z * sizeY + y) * sizeX + x;
    return (points[index / 8] >> (index & 7)) & 1u;
}
