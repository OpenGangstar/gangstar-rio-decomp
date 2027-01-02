// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// The explicit instance of vector3d::operator- and "used" on cross() delay their expansion until after that of
// dotProduct(). This numbers the values as in retail and so decides the order of the operands of the products.
// The same form gives intersectRayTriangle(). Adapted from gangstar-mv-decomp src/game/world/PhysicAttributes.cpp.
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
    vector3d operator-(const vector3d &other) const 
    {
        vector3d result(*this);
        result.X -= other.X;
        result.Y -= other.Y;
        result.Z -= other.Z;
        return result;
    }
    vector3d operator+(const vector3d &other) const;
    vector3d operator*(T scale) const;
    T dotProduct(const vector3d &other) const { return X * other.X + Y * other.Y + Z * other.Z; }
    vector3d crossProduct(const vector3d &other) const;

    T X, Y, Z;
};
template vector3d<float> vector3d<float>::operator-(const vector3d<float> &) const;
} // namespace core
} // namespace glitch
typedef glitch::core::vector3d<float> vector3df;

class PhysicAttributes {
public:
    static bool IntersectRayTriangle(const vector3df &origin, const vector3df &direction, const vector3df &v0,
                                     const vector3df &v1, const vector3df &v2, float *t, vector3df *point);
};

// Stand-in for callers elsewhere in the retail file: without used PhysicAttributes::IntersectRayTriangle does not match.
__attribute__((used)) inline vector3df cross(const vector3df &a, const vector3df &b)
{
    return vector3df(a.Y * b.Z - a.Z * b.Y, a.Z * b.X - a.X * b.Z, a.X * b.Y - a.Y * b.X);
}

// Double-sided Moeller-Trumbore intersection of the segment from origin to origin + direction with a triangle.
bool PhysicAttributes::IntersectRayTriangle(const vector3df &origin, const vector3df &direction, const vector3df &v0,
                                            const vector3df &v1, const vector3df &v2, float *t, vector3df *point)
{
    const float epsilon = 0.000001f;
    const vector3df edge1 = v1 - v0;
    const vector3df edge2 = v2 - v0;
    const vector3df p = cross(direction, edge2);
    const float determinant = edge1.dotProduct(p);
    vector3df q;
    float u, v;
    if (determinant > epsilon) {
        const vector3df offset = origin - v0;
        u = offset.dotProduct(p);
        if (u < 0.0f || u > determinant)
            return false;
        q = offset.crossProduct(edge1);
        v = direction.dotProduct(q);
        if (v < 0.0f || u + v > determinant)
            return false;
    } else if (determinant < -epsilon) {
        const vector3df offset = origin - v0;
        u = offset.dotProduct(p);
        if (u > 0.0f || u < determinant)
            return false;
        q = offset.crossProduct(edge1);
        v = direction.dotProduct(q);
        if (v > 0.0f || u + v < determinant)
            return false;
    } else {
        return false;
    }
    const float distance = q.dotProduct(edge2) * (1.0f / determinant);
    if (distance < 0.0f || distance > 1.0f)
        return false;
    *t = distance;
    if (point)
        *point = origin + direction * distance;
    return true;
}
