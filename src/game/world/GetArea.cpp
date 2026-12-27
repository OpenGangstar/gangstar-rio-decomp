// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
extern "C" float sqrtf(float value);

namespace glitch {
namespace core {
template <class T>
class vector3d {
public:
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}

    vector3d operator-(const vector3d &other) const { return vector3d(X - other.X, Y - other.Y, Z - other.Z); }
    vector3d crossProduct(const vector3d &other) const
    {
        return vector3d(Y * other.Z - Z * other.Y, Z * other.X - X * other.Z, X * other.Y - Y * other.X);
    }
    T getLength() const { return sqrtf(X * X + Y * Y + Z * Z); }

    T X, Y, Z;
};
}
}

typedef glitch::core::vector3d<float> vector3df;

// The area of a triangle.
float GetArea(const vector3df &a, const vector3df &b, const vector3df &c)
{
    return (b - a).crossProduct(c - a).getLength() * 0.5f;
}
