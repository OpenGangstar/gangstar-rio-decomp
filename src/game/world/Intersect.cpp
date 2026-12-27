// FLAGS: -fno-strict-aliasing
namespace glitch { namespace core {
template <class T> class vector3d {
public:
    T X, Y, Z;
};

template <class T> class aabbox3d {
public:
    vector3d<T> MinEdge;
    vector3d<T> MaxEdge;
};
} }

template <class T> static inline T minimum(T a, T b) { return a > b ? b : a; }
template <class T> static inline T maximum(T a, T b) { return a < b ? b : a; }

// Tests a circle against the horizontal extent of a box; Z is ignored.
bool Intersect(const glitch::core::vector3d<float> &center, float radius, const glitch::core::aabbox3d<float> &box)
{
    float left = minimum(box.MinEdge.X, box.MaxEdge.X);
    float right = maximum(box.MinEdge.X, box.MaxEdge.X);
    float bottom = minimum(box.MinEdge.Y, box.MaxEdge.Y);
    float top = maximum(box.MinEdge.Y, box.MaxEdge.Y);

    float nearestX = center.X > right ? right : center.X < left ? left : center.X;
    float nearestY = center.Y > top ? top : center.Y < bottom ? bottom : center.Y;
    float dx = center.X - nearestX;
    float dy = center.Y - nearestY;
    return radius * radius > dx * dx + dy * dy;
}
