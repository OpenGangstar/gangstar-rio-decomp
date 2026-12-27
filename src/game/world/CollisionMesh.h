// Shared declarations of the CollisionMesh units. Partial views of the engine types they use.
// Adapted from gangstar-mv-decomp src/game/world/PhysicAttributes.cpp; offsets and logic follow Rio.
#ifndef COLLISION_MESH_H
#define COLLISION_MESH_H

#include <float.h>

void CustomFree(void *memory, int pool);

template <class T> class GameAllocator {
public:
    void deallocate(T *memory, unsigned int) { CustomFree(memory, 0); }
};

namespace std {
template <class T, class Allocator>
class vector {
public:
    vector() : first(0), last(0), capacityEnd(0) {}
    ~vector()
    {
        if (first)
            Allocator().deallocate(first, 0);
    }

    unsigned int size() const { return last - first; }
    T &operator[](unsigned int index) { return first[index]; }
    const T &operator[](unsigned int index) const { return first[index]; }

private:
    T *first;
    T *last;
    T *capacityEnd;
};
}

namespace glitch {
namespace core {
template <class T>
class vector3d {
public:
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d<T> &other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d<T> &operator=(const vector3d<T> &other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }
    vector3d<T> operator+(const vector3d<T> &other) const;
    vector3d<T> operator-(const vector3d<T> &other) const { return vector3d<T>(X - other.X, Y - other.Y, Z - other.Z); }
    vector3d<T> operator*(T scale) const;
    T dotProduct(const vector3d<T> &other) const { return X * other.X + Y * other.Y + Z * other.Z; }
    vector3d<T> crossProduct(const vector3d<T> &other) const;
    vector3d<T> &normalize();

    T X, Y, Z;
};

template <class T>
class line3d {
public:
    vector3d<T> start;
    vector3d<T> end;
};

template <class T>
class aabbox3d {
public:
    aabbox3d() : MinEdge(FLT_MAX, FLT_MAX, FLT_MAX), MaxEdge(-FLT_MAX, -FLT_MAX, -FLT_MAX) {}

    bool isPointInside(const vector3d<T> &point) const
    {
        return point.X >= MinEdge.X && point.X <= MaxEdge.X && point.Y >= MinEdge.Y && point.Y <= MaxEdge.Y
            && point.Z >= MinEdge.Z && point.Z <= MaxEdge.Z;
    }
    // False only when the segment lies outside the box.
    bool intersectsWithSegment(const line3d<T> &line) const
    {
        if (isPointInside(line.start) || isPointInside(line.end))
            return true;
        T first = 0;
        T last = 1;
        return intersectsWithLine_impl_1d(MinEdge.X, MaxEdge.X, line.start.X, line.end.X, first, last)
            && intersectsWithLine_impl_1d(MinEdge.Y, MaxEdge.Y, line.start.Y, line.end.Y, first, last)
            && intersectsWithLine_impl_1d(MinEdge.Z, MaxEdge.Z, line.start.Z, line.end.Z, first, last);
    }
    static bool intersectsWithLine_impl_1d(T minimum, T maximum, T start, T end, T &first, T &last);

    void reset()
    {
        MinEdge.X = FLT_MAX;
        MinEdge.Y = FLT_MAX;
        MinEdge.Z = FLT_MAX;
        MaxEdge.X = -FLT_MAX;
        MaxEdge.Y = -FLT_MAX;
        MaxEdge.Z = -FLT_MAX;
    }
    void addInternalPoint(T x, T y, T z)
    {
        if (x > MaxEdge.X)
            MaxEdge.X = x;
        if (y > MaxEdge.Y)
            MaxEdge.Y = y;
        if (z > MaxEdge.Z)
            MaxEdge.Z = z;
        if (x < MinEdge.X)
            MinEdge.X = x;
        if (y < MinEdge.Y)
            MinEdge.Y = y;
        if (z < MinEdge.Z)
            MinEdge.Z = z;
    }
    void addInternalPoint(const vector3d<T> &point) { addInternalPoint(point.X, point.Y, point.Z); }

    vector3d<T> MinEdge;
    vector3d<T> MaxEdge;
};

template <class T>
class CMatrix4 {
public:
    void transformVect(vector3d<T> &out, const vector3d<T> &in) const
    {
        out.X = in.X * M[0] + in.Y * M[4] + in.Z * M[8] + M[12];
        out.Y = in.X * M[1] + in.Y * M[5] + in.Z * M[9] + M[13];
        out.Z = in.X * M[2] + in.Y * M[6] + in.Z * M[10] + M[14];
    }

    T M[16];
};
}
}

typedef glitch::core::vector3d<float> Vector3;

class CollisionMesh {
public:
    CollisionMesh();
    ~CollisionMesh();
    const glitch::core::aabbox3d<float> &getAABB() const;
    void transform(const glitch::core::CMatrix4<float> &matrix);
    bool intersectRayTriangle(const Vector3 &origin, const Vector3 &direction, unsigned int triangle, float &t,
                              Vector3 &hit, Vector3 *normal) const;
    bool intersectLine(const glitch::core::line3d<float> &line, float &position, Vector3 &hit, Vector3 *normal) const;

private:
    struct Triangle {
        int a, b, c;
    };

    std::vector<Vector3, GameAllocator<Vector3> > vertices;
    std::vector<Vector3, GameAllocator<Vector3> > transformed;
    std::vector<Triangle, GameAllocator<Triangle> > triangles;
    glitch::core::aabbox3d<float> box;
};

#endif
