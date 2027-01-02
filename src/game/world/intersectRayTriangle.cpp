// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// The explicit instance of vector3d::operator- and "used" on cross() delay their expansion until after that of
// dotProduct(). This numbers the SSA names of the products as in retail and so decides the order of their operands.
// Adapted from gangstar-mv-decomp src/game/world/PhysicAttributes.cpp.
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
    vector3d operator-(const vector3d &other) const { return vector3d(X - other.X, Y - other.Y, Z - other.Z); }
    vector3d operator+(const vector3d &other) const;
    vector3d operator*(T scale) const;
    T dotProduct(const vector3d &other) const { return X * other.X + Y * other.Y + Z * other.Z; }
    vector3d crossProduct(const vector3d &other) const;

    T X, Y, Z;
};
}
}

namespace glitch { namespace core {
template vector3d<float> vector3d<float>::operator-(const vector3d<float> &) const;
} }
typedef glitch::core::vector3d<float> vector3df;

// Stand-in for callers elsewhere in the retail file: without used intersectRayTriangle does not match.
__attribute__((used)) inline vector3df cross(const vector3df &a, const vector3df &b)
{
    return vector3df(a.Y * b.Z - a.Z * b.Y, a.Z * b.X - a.X * b.Z, a.X * b.Y - a.Y * b.X);
}

// Single-sided Moeller-Trumbore intersection of a ray with vert[0..2].
bool intersectRayTriangle(const vector3df &orig, const vector3df &dir, const vector3df *vert, float &t, vector3df &out)
{
    const float epsilon = 0.000001f;
    const vector3df v0 = vert[0];
    const vector3df v1 = vert[1];
    const vector3df v2 = vert[2];
    vector3df edge1 = v1 - v0;
    vector3df edge2 = v2 - v0;
    vector3df pvec = cross(dir, edge2);
    float det = edge1.dotProduct(pvec);
    vector3df tvec, qvec;
    float u, v;

    if (det > epsilon) {
        tvec = orig - v0;
        u = tvec.dotProduct(pvec);
        if (u < 0.0f || u > det)
            return false;
        qvec = tvec.crossProduct(edge1);
        v = dir.dotProduct(qvec);
        if (v < 0.0f || u + v > det)
            return false;
    } else {
        return false;
    }

    float inverse = 1.0f / det;
    t = qvec.dotProduct(edge2) * inverse;
    out = orig + dir * t;
    return true;
}
