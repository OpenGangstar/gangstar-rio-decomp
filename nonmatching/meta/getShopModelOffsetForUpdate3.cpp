// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Not matching: 252 bytes, retail 248. The tests, constants and jump threading agree. Retail keeps 0.0f in one
// register for the X and Y stores of items 324, 20 and 160, so that those stores are conditional instructions;
// here GCC loads 0.0f again in each branch. Tried: else-if chains and returns, separate tests, operator+ and
// operator+= written by member and through a copy, constructed vectors, and a separate test for item 160.

namespace glitch {
namespace core {
template <class T> struct vector3d {
    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d &other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d &operator+=(const vector3d &other)
    {
        X += other.X;
        Y += other.Y;
        Z += other.Z;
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
    if (item == 311) {
        offset.Z += 6.0f;
    }
    if (item == 520) {
        offset.X -= 30.0f;
        offset.Z -= 15.0f;
        return offset;
    }
    if (item == 336) {
        offset.Z -= 30.0f;
        return offset;
    }
    if (item == 522) {
        offset = offset + vector3df(0.0f, 0.0f, -18.0f);
    }
    if (item == 273) {
        offset = offset + vector3df(0.0f, 0.0f, 10.0f);
    }
    if (item == 324) {
        offset = offset + vector3df(0.0f, 0.0f, 20.0f);
    } else if (item == 20 || item == 160) {
        offset = offset + vector3df(0.0f, 0.0f, 10.0f);
    } else if (item == 300) {
        offset = offset + vector3df(0.0f, 0.0f, 10.0f);
    }
    return offset;
}
