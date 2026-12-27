// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Reused from gangstar-mv-decomp (src/game/world/PhysicAttributes.cpp).
namespace glitch {
namespace core {

template <typename T>
struct vector3d {
    vector3d() {}
    T &operator[](int axis) { return (&X)[axis]; }
    const T &operator[](int axis) const { return (&X)[axis]; }

    T X, Y, Z;
};

}
}

typedef glitch::core::vector3d<float> vector3df;

static inline float dot(const vector3df &a, const vector3df &b)
{
    return a[0] * b[0] + a[1] * b[1] + a[2] * b[2];
}

// Plane/box overlap test of the Akenine-Moller triangle/box algorithm: the box corners
// nearest to and farthest from the plane are found per axis.
bool planeBoxOverlap(const vector3df &normal, const vector3df &vert, const vector3df &maxbox)
{
    vector3df vmin;
    vector3df vmax;
    for (int q = 0; q < 3; ++q) {
        const float v = vert[q];
        if (normal[q] > 0.0f) {
            vmin[q] = -maxbox[q] - v;
            vmax[q] = maxbox[q] - v;
        } else {
            vmin[q] = maxbox[q] - v;
            vmax[q] = -maxbox[q] - v;
        }
    }
    if (dot(normal, vmin) > 0.0f)
        return false;
    return dot(normal, vmax) >= 0.0f;
}
