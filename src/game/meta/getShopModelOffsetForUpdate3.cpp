// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// The written operator= decides the order of the stores: the implicit one is split into members from the last to the first.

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
    vector3d operator+(const vector3d &other) const { return vector3d(X + other.X, Y + other.Y, Z + other.Z); }

    T X, Y, Z;
};
}
}
typedef glitch::core::vector3d<float> vector3df;

// Moves the models of some items of the third update, so that they stand in the middle of the shop's view.
vector3df getShopModelOffsetForUpdate3(int item)
{
    vector3df offset(0.0f, 0.0f, 0.0f);
    if (item == 311)
        offset.Z += 6.0f;
    if (item == 520) {
        offset.X -= 30.0f;
        offset.Z -= 15.0f;
    }
    if (item == 336)
        offset.Z -= 30.0f;
    if (item == 522)
        offset = offset + vector3df(0.0f, 0.0f, -18.0f);
    if (item == 273)
        offset = offset + vector3df(0.0f, 0.0f, 10.0f);
    if (item == 324)
        offset = offset + vector3df(0.0f, 0.0f, 20.0f);
    if (item == 20)
        offset = offset + vector3df(0.0f, 0.0f, 10.0f);
    if (item == 160)
        offset = offset + vector3df(0.0f, 0.0f, 10.0f);
    if (item == 300)
        offset = offset + vector3df(0.0f, 0.0f, 10.0f);
    return offset;
}
