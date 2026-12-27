namespace glitch {
namespace core {

template <typename T>
class vector3d {
public:
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}

    vector3d<T> operator-(const vector3d<T> &other) const
    {
        return vector3d<T>(X - other.X, Y - other.Y, Z - other.Z);
    }
    T dotProduct(const vector3d<T> &other) const
    {
        return X * other.X + Y * other.Y + Z * other.Z;
    }

    T X;
    T Y;
    T Z;
};

}
}

typedef glitch::core::vector3d<float> Vector3;

// Barycentric test, excluding the triangle's edges.
bool IsPointInsideTriangle(const Vector3 &point, const Vector3 &a, const Vector3 &b, const Vector3 &c)
{
    Vector3 v0 = c - a;
    Vector3 v1 = b - a;
    Vector3 v2 = point - a;
    float dot00 = v0.dotProduct(v0);
    float dot01 = v0.dotProduct(v1);
    float dot02 = v0.dotProduct(v2);
    float dot11 = v1.dotProduct(v1);
    float dot12 = v1.dotProduct(v2);
    float invDenom = 1.0f / (dot00 * dot11 - dot01 * dot01);
    float u = (dot11 * dot02 - dot01 * dot12) * invDenom;
    float v = (dot00 * dot12 - dot01 * dot02) * invDenom;
    return u > 0.0f && v > 0.0f && u + v < 1.0f;
}
