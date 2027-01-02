// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// GPS::_createGeometry does not match yet: 10,080 bytes, retail 9,944. 2,016 of the 2,486 instructions agree when
// registers are ignored, 1,254 agree exactly. No fitted parameter is needed: with the plain flags GCC inlines 13 of the
// 22 calls of the point list's push_back(), as many as retail.
// Sections by retail offset, as exact / other registers, offsets or targets / different:
//   0x0000 points on the map       82 /  94 /  16    0x1240 right turn, indices    146 / 105 /  29
//   0x0300 first row, positions    81 /  10 /   6    0x16a0 slow paths, points      90 /  48 /  46
//   0x0484 corner, left turn      165 /  35 /   1    0x1980 slow paths, points      25 /  48 / 151
//   0x07a8 left turn, indices     111 /  62 /  19    0x1d00 slow paths, points      92 / 116 /  48
//   0x0aa8 last row               178 /  39 /   0    0x2100 slow paths, points     118 /  47 /  91
//   0x0e0c normals                 58 /  86 /  28    0x2500 slow paths, checks      39 /  49 /  30
//   0x10bc right turn, points      69 /  23 /   5
// The better form is in GPSWhole.cpp (2,265 exact instructions), which builds all GPS functions as one file.
// Round 17: with explicit instances of push_back() for the points and for the indices, in the container code of
// GPSWhole.cpp, a file with this function alone also leaves retail's call, but then has 10,064 bytes.
// Main cause of the differences from 0x07a8 on: the calls in the corner have equal priority for the inliner. Retail
// leaves the call for "point + miter * inner" of the left turn, ours the sixth one of the right turn. The choice
// depends on the other push_back() calls of the translation unit; GPSWhole.cpp lists retail's callers.
// Tried and worse: the corner cases in the other order, a variable for the first vertex of a row, corner loops from 0,
// indexing in place of the references point, before and after, a "continue" at the end of the normals loop.
#define GAME_VECTOR_GROWTH
#include "../../src/game/core/LibraryContainers.h"

extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);
extern "C" float sqrtf(float value);
extern "C" double atan2(double y, double x);

namespace glitch {

class IReferenceCounted {
public:
    virtual ~IReferenceCounted();
    virtual void onDelete();

    void grab() const { __sync_add_and_fetch(&references, 1); }
    void drop() const
    {
        if (__sync_sub_and_fetch(&references, 1) == 0) {
            const_cast<IReferenceCounted *>(this)->onDelete();
            delete this;
        }
    }

private:
    mutable int references;
};

inline void intrusive_ptr_add_ref(const IReferenceCounted *object) { object->grab(); }
inline void intrusive_ptr_release(const IReferenceCounted *object) { object->drop(); }

namespace core {

template <typename T>
class vector3d {
public:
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
    bool operator==(const vector3d &other) const { return X == other.X && Y == other.Y && Z == other.Z; }
    vector3d operator-(const vector3d &other) const
    {
        vector3d result(*this);
        result -= other;
        return result;
    }
    bool operator!=(const vector3d &other) const { return X != other.X || Y != other.Y || Z != other.Z; }
    vector3d operator+(const vector3d &other) const
    {
        vector3d result(*this);
        result += other;
        return result;
    }
    vector3d operator*(T factor) const { return vector3d(X * factor, Y * factor, Z * factor); }
    vector3d &operator+=(const vector3d &other)
    {
        X += other.X;
        Y += other.Y;
        Z += other.Z;
        return *this;
    }
    vector3d &operator-=(const vector3d &other)
    {
        X -= other.X;
        Y -= other.Y;
        Z -= other.Z;
        return *this;
    }
    vector3d &operator*=(T factor)
    {
        X *= factor;
        Y *= factor;
        Z *= factor;
        return *this;
    }
    T dot(const vector3d &other) const { return X * other.X + Y * other.Y + Z * other.Z; }
    T getLengthSQ() const { return X * X + Y * Y + Z * Z; }
    T getLength() const { return sqrtf(getLengthSQ()); }
    T getDistanceFromSQ(const vector3d &other) const
    {
        return vector3d(X - other.X, Y - other.Y, Z - other.Z).getLengthSQ();
    }
    vector3d &normalize()
    {
        const T length = getLengthSQ();
        if (length != 0)
            *this *= 1 / sqrtf(length);
        return *this;
    }
    T getDistanceFrom(const vector3d &other) const { return vector3d(X - other.X, Y - other.Y, Z - other.Z).getLength(); }

    T X, Y, Z;
};

template <typename T>
struct dimension2d {
    T Width, Height;
};

template <typename T>
struct rect {
    T getWidth() const { return right - left; }
    T getHeight() const { return bottom - top; }

    T left, top, right, bottom;
};

}

namespace video {

class SColor {
public:
    SColor() {}
    SColor(unsigned int alpha, unsigned int red, unsigned int green, unsigned int blue)
    {
        r = red;
        g = green;
        b = blue;
        a = alpha;
    }

    union {
        struct {
            unsigned char r, g, b, a;
        };
        unsigned int value;
    };
};

class IBuffer : public IReferenceCounted {
};

class ITexture : public IReferenceCounted {
public:
    unsigned char unknown_08[16];
    core::dimension2d<int> size;
};

class CVertexStreams {
public:
    ~CVertexStreams();
    void drop() const
    {
        if (!__sync_sub_and_fetch(&references, 1)) {
            this->~CVertexStreams();
            operator delete(const_cast<CVertexStreams *>(this));
        }
    }

private:
    mutable int references;
};

inline void intrusive_ptr_add_ref(const CVertexStreams *streams);
inline void intrusive_ptr_release(const CVertexStreams *streams)
{
    streams->drop();
}

}

}

namespace boost {

template <typename T>
class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
    intrusive_ptr(T *pointer) : px(pointer)
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    intrusive_ptr(const intrusive_ptr &other) : px(other.px)
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    ~intrusive_ptr()
    {
        if (px)
            intrusive_ptr_release(px);
    }
    intrusive_ptr &operator=(const intrusive_ptr &other)
    {
        intrusive_ptr(other).swap(*this);
        return *this;
    }
    intrusive_ptr &operator=(T *pointer)
    {
        intrusive_ptr(pointer).swap(*this);
        return *this;
    }
    T *operator->() const
    {
        if (!(px != 0))
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__, "px != 0");
        return px;
    }
    T *get() const { return px; }
    operator bool() const { return px != 0; }
    void swap(intrusive_ptr &other)
    {
        T *previous = px;
        px = other.px;
        other.px = previous;
    }

private:
    T *px;
};

}

typedef glitch::core::vector3d<float> Vector3;
typedef std::vector<Vector3, GameAllocator<Vector3> > PointList;
typedef std::vector<glitch::video::SColor, GameAllocator<glitch::video::SColor> > ColorList;
typedef std::vector<unsigned short, GameAllocator<unsigned short> > IndexList;

// Retail calls these two functions, explicit instances keep GCC from inlining them early.
template size_t PointList::_M_check_len(size_t count, const char *message) const;
template void ColorList::push_back(const glitch::video::SColor &value);

class PhysicAttributes {
public:
    unsigned char unknown_00[0x58];
    int unknown_58;
};

// Partial layout of the map that the GPS draws on.
class Map {
public:
    boost::intrusive_ptr<glitch::video::ITexture> texture;
    unsigned char unknown_04[44];
    glitch::core::rect<float> bounds;
};

class GPS {
public:
    ~GPS();
    bool setDestination(const Vector3 &position, Map *map);
    void update(bool forced);
    void disableGPS();
    void clean();
    bool isGPSEnabled() const;
    void setWidth(float width);
    void setColor(const glitch::video::SColor &color);
    void show(bool forced);
    void hide(bool forced);
    float getPathLength();

private:
    void _retrievePath(const Vector3 &position, PointList &path, bool unknown);
    void _filterPath(const Vector3 &position, PointList &path);
    void _createGeometry(const PointList &path, PointList &positions, ColorList &colors, IndexList &indices);
    void _computeNewPath(const Vector3 &position);
    void _attachToPath(const Vector3 &position);
    void _updatePath(const Vector3 &position, bool &changed);
    Vector3 _getMapCoordinates(const Vector3 &position);
    void _getClosestPointFrom(const Vector3 &position, const PointList &path, Vector3 &closest, unsigned int &index);
    void _updatePhysicAttributes();

    PhysicAttributes *physics;
    Map *map;
    Vector3 destination;
    Vector3 unknown_14;
    Vector3 last_position;
    Vector3 path_position;
    bool unknown_38;
    bool enabled;
    bool visible;
    bool force_visible;
    float width;
    int unknown_40;
    int unknown_44;
    glitch::video::SColor color;
    PointList path;
    PointList positions;
    ColorList colors;
    IndexList indices;
    PointList unknown_7c;
    PointList unknown_88;
    PointList unknown_94;
    PointList unknown_a0;
    PointList unknown_ac;
    boost::intrusive_ptr<glitch::video::IBuffer> position_buffer;
    boost::intrusive_ptr<glitch::video::IBuffer> color_buffer;
    boost::intrusive_ptr<glitch::video::IBuffer> index_buffer;
    boost::intrusive_ptr<glitch::video::CVertexStreams> streams;
    float update_distance_squared;
    float attach_distance_squared;
    unsigned int attach_interval;
    unsigned int next_attach_time;
    int attach_attempts;
    float arrival_distance_squared;
};

namespace {

const float PI = 3.14159265359f;

}

// Builds a band along the path. Each row has four vertices: the transparent edge, the two sides of the band
// and the other edge. At a corner two vertices of the inner side are shared.
void GPS::_createGeometry(const PointList &path, PointList &positions, ColorList &colors, IndexList &indices)
{
    positions.clear();
    indices.clear();
    colors.clear();
    if (!map || path.size() <= 1)
        return;

    const glitch::core::rect<float> bounds = map->bounds;
    const float map_width = bounds.getWidth();
    const float map_height = bounds.getHeight();
    const glitch::core::dimension2d<int> size = map->texture->size;
    PointList points;
    const int count = path.size();
    for (int i = 0; i < count; ++i)
        points.push_back(Vector3((path[i].X - bounds.left) / map_width * size.Width,
                                 (1.0f - (path[i].Y - bounds.top) / map_height) * size.Height, 0.0f));

    const glitch::video::SColor edge(0, 0, 0, 0);
    const int last = count - 1;
    PointList normals;
    int i = 0;
    while (i++ < last) {
        Vector3 direction = points[i] - points[i - 1];
        direction.normalize();
        normals.push_back(Vector3(-direction.Y, direction.X, 0.0f));
    }

    const float inner = width;
    const float outer = width + 1.0f;
    positions.push_back(points[0] - normals[0] * outer);
    positions.push_back(points[0] - normals[0] * inner);
    positions.push_back(points[0] + normals[0] * inner);
    positions.push_back(points[0] + normals[0] * outer);
    colors.push_back(edge);
    colors.push_back(color);
    colors.push_back(color);
    colors.push_back(edge);

    for (int i = 1; i != last; ++i) {
        const Vector3 &point = points[i];
        const Vector3 &before = normals[i - 1];
        const Vector3 &after = normals[i];
        Vector3 miter = before + after;
        miter.normalize();
        const float projection = before.dot(miter);
        if (projection != 0)
            miter *= 1.0f / projection;
        float angle = atan2(after.Y, after.X) - atan2(before.Y, before.X);
        while (angle < -PI)
            angle += 2 * PI;
        while (angle > PI)
            angle -= 2 * PI;
        if (angle >= 0) {
            positions.push_back(point - before * outer);
            positions.push_back(point - before * inner);
            colors.push_back(edge);
            colors.push_back(color);
            positions.push_back(point - after * outer);
            positions.push_back(point - after * inner);
            positions.push_back(point + miter * inner);
            positions.push_back(point + miter * outer);
            colors.push_back(edge);
            colors.push_back(color);
            colors.push_back(color);
            colors.push_back(edge);
            indices.push_back((i - 1) * 6 + 4);
            indices.push_back((i - 1) * 6);
            indices.push_back((i - 1) * 6 + 5);
            indices.push_back((i - 1) * 6 + 5);
            indices.push_back((i - 1) * 6);
            indices.push_back((i - 1) * 6 + 1);
            indices.push_back((i - 1) * 6 + 5);
            indices.push_back((i - 1) * 6 + 1);
            indices.push_back((i - 1) * 6 + 8);
            indices.push_back((i - 1) * 6 + 8);
            indices.push_back((i - 1) * 6 + 1);
            indices.push_back((i - 1) * 6 + 2);
            indices.push_back((i - 1) * 6 + 8);
            indices.push_back((i - 1) * 6 + 2);
            indices.push_back((i - 1) * 6 + 9);
            indices.push_back((i - 1) * 6 + 9);
            indices.push_back((i - 1) * 6 + 2);
            indices.push_back((i - 1) * 6 + 3);
            indices.push_back((i - 1) * 6 + 6);
            indices.push_back((i - 1) * 6 + 4);
            indices.push_back((i - 1) * 6 + 7);
            indices.push_back((i - 1) * 6 + 7);
            indices.push_back((i - 1) * 6 + 4);
            indices.push_back((i - 1) * 6 + 5);
            indices.push_back((i - 1) * 6 + 7);
            indices.push_back((i - 1) * 6 + 5);
            indices.push_back((i - 1) * 6 + 8);
        } else {
            positions.push_back(point + before * inner);
            positions.push_back(point + before * outer);
            colors.push_back(color);
            colors.push_back(edge);
            positions.push_back(point - miter * outer);
            positions.push_back(point - miter * inner);
            positions.push_back(point + after * inner);
            positions.push_back(point + after * outer);
            colors.push_back(edge);
            colors.push_back(color);
            colors.push_back(color);
            colors.push_back(edge);
            indices.push_back((i - 1) * 6 + 6);
            indices.push_back((i - 1) * 6);
            indices.push_back((i - 1) * 6 + 7);
            indices.push_back((i - 1) * 6 + 7);
            indices.push_back((i - 1) * 6);
            indices.push_back((i - 1) * 6 + 1);
            indices.push_back((i - 1) * 6 + 7);
            indices.push_back((i - 1) * 6 + 1);
            indices.push_back((i - 1) * 6 + 4);
            indices.push_back((i - 1) * 6 + 4);
            indices.push_back((i - 1) * 6 + 1);
            indices.push_back((i - 1) * 6 + 2);
            indices.push_back((i - 1) * 6 + 4);
            indices.push_back((i - 1) * 6 + 2);
            indices.push_back((i - 1) * 6 + 5);
            indices.push_back((i - 1) * 6 + 5);
            indices.push_back((i - 1) * 6 + 2);
            indices.push_back((i - 1) * 6 + 3);
            indices.push_back((i - 1) * 6 + 7);
            indices.push_back((i - 1) * 6 + 4);
            indices.push_back((i - 1) * 6 + 8);
            indices.push_back((i - 1) * 6 + 8);
            indices.push_back((i - 1) * 6 + 4);
            indices.push_back((i - 1) * 6 + 9);
            indices.push_back((i - 1) * 6 + 9);
            indices.push_back((i - 1) * 6 + 4);
            indices.push_back((i - 1) * 6 + 5);
        }
    }

    positions.push_back(points[last] - normals[last - 1] * outer);
    positions.push_back(points[last] - normals[last - 1] * inner);
    positions.push_back(points[last] + normals[last - 1] * inner);
    positions.push_back(points[last] + normals[last - 1] * outer);
    colors.push_back(edge);
    colors.push_back(color);
    colors.push_back(color);
    colors.push_back(edge);
    indices.push_back((last - 1) * 6 + 4);
    indices.push_back((last - 1) * 6);
    indices.push_back((last - 1) * 6 + 5);
    indices.push_back((last - 1) * 6 + 5);
    indices.push_back((last - 1) * 6);
    indices.push_back((last - 1) * 6 + 1);
    indices.push_back((last - 1) * 6 + 5);
    indices.push_back((last - 1) * 6 + 1);
    indices.push_back(last * 6);
    indices.push_back(last * 6);
    indices.push_back((last - 1) * 6 + 1);
    indices.push_back((last - 1) * 6 + 2);
    indices.push_back(last * 6);
    indices.push_back((last - 1) * 6 + 2);
    indices.push_back((last - 1) * 6 + 7);
    indices.push_back((last - 1) * 6 + 7);
    indices.push_back((last - 1) * 6 + 2);
    indices.push_back((last - 1) * 6 + 3);
}
