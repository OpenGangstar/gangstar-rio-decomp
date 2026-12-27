// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param inline-unit-growth=0 --param large-unit-insns=2900
// The two parameters are fitted: retail inlines 13 of the 22 calls of the point list's push_back(), this limit gives
// the same number. With the plain flags GCC inlines 15 and the function has 10,992 bytes.
//
// GPS::_createGeometry does not match yet: 10,172 bytes, retail 9,944. 1,857 of the 2,486 instructions agree when
// registers are ignored, and the code is exact only up to 0xc. Known differences:
// - one of the inlined push_back() calls is not the same: retail calls it for the point on the inner side of the miter
//   when the path turns left, ours inlines that one
// - retail counts the vertices of the row in the loop from 0, ours keeps the number of the next row and subtracts 6
// - retail tests the end of the loop that fills the normals at its top
// Tried: the corner cases in the other order, copies of the normals, direct indexing (all worse), i != last (the same),
// an int for the first vertex (worse).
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
    const glitch::core::dimension2d<int> size = map->texture->size;
    PointList points;
    const int count = path.size();
    for (int i = 0; i < count; ++i)
        points.push_back(Vector3((path[i].X - bounds.left) / bounds.getWidth() * size.Width,
                                 (1.0f - (path[i].Y - bounds.top) / bounds.getHeight()) * size.Height, 0.0f));

    const glitch::video::SColor edge(0, 0, 0, 0);
    const int last = count - 1;
    PointList normals;
    for (int i = 0; i < last; ++i) {
        Vector3 direction = points[i + 1] - points[i];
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

    unsigned short base = 0;
    for (int i = 1; i < last; ++i) {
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
            indices.push_back(base + 4);
            indices.push_back(static_cast<unsigned short>(base));
            indices.push_back(base + 5);
            indices.push_back(base + 5);
            indices.push_back(static_cast<unsigned short>(base));
            indices.push_back(base + 1);
            indices.push_back(base + 5);
            indices.push_back(base + 1);
            indices.push_back(base + 8);
            indices.push_back(base + 8);
            indices.push_back(base + 1);
            indices.push_back(base + 2);
            indices.push_back(base + 8);
            indices.push_back(base + 2);
            indices.push_back(base + 9);
            indices.push_back(base + 9);
            indices.push_back(base + 2);
            indices.push_back(base + 3);
            indices.push_back(base + 6);
            indices.push_back(base + 4);
            indices.push_back(base + 7);
            indices.push_back(base + 7);
            indices.push_back(base + 4);
            indices.push_back(base + 5);
            indices.push_back(base + 7);
            indices.push_back(base + 5);
            indices.push_back(base + 8);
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
            indices.push_back(base + 6);
            indices.push_back(static_cast<unsigned short>(base));
            indices.push_back(base + 7);
            indices.push_back(base + 7);
            indices.push_back(static_cast<unsigned short>(base));
            indices.push_back(base + 1);
            indices.push_back(base + 7);
            indices.push_back(base + 1);
            indices.push_back(base + 4);
            indices.push_back(base + 4);
            indices.push_back(base + 1);
            indices.push_back(base + 2);
            indices.push_back(base + 4);
            indices.push_back(base + 2);
            indices.push_back(base + 5);
            indices.push_back(base + 5);
            indices.push_back(base + 2);
            indices.push_back(base + 3);
            indices.push_back(base + 7);
            indices.push_back(base + 4);
            indices.push_back(base + 8);
            indices.push_back(base + 8);
            indices.push_back(base + 4);
            indices.push_back(base + 9);
            indices.push_back(base + 9);
            indices.push_back(base + 4);
            indices.push_back(base + 5);
        }
        base += 6;
    }

    positions.push_back(points[last] - normals[last - 1] * outer);
    positions.push_back(points[last] - normals[last - 1] * inner);
    positions.push_back(points[last] + normals[last - 1] * inner);
    positions.push_back(points[last] + normals[last - 1] * outer);
    colors.push_back(edge);
    colors.push_back(color);
    colors.push_back(color);
    colors.push_back(edge);
    base = (last - 1) * 6;
    indices.push_back(base + 4);
    indices.push_back(static_cast<unsigned short>(base));
    indices.push_back(base + 5);
    indices.push_back(base + 5);
    indices.push_back(static_cast<unsigned short>(base));
    indices.push_back(base + 1);
    indices.push_back(base + 5);
    indices.push_back(base + 1);
    indices.push_back(last * 6);
    indices.push_back(last * 6);
    indices.push_back(base + 1);
    indices.push_back((last - 1) * 6 + 2);
    indices.push_back(last * 6);
    indices.push_back((last - 1) * 6 + 2);
    indices.push_back(base + 7);
    indices.push_back(base + 7);
    indices.push_back((last - 1) * 6 + 2);
    indices.push_back(base + 3);
}
