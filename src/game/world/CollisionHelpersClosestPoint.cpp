// FLAGS: -O3 -fsigned-char -fno-strict-aliasing
// Reused from gangstar-mv-decomp (src/game/world/CollisionHelpers.cpp) and adapted to Rio.
// The other helpers are in CollisionHelpers.cpp.

namespace glitch {
namespace core {

template <typename T>
struct vector3d {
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
    vector3d operator+(const vector3d &other) const;
    vector3d operator-(const vector3d &other) const { return vector3d(X - other.X, Y - other.Y, Z - other.Z); }
    vector3d operator*(const T factor) const;
    bool operator==(const vector3d &other) const { return X == other.X && Y == other.Y && Z == other.Z; }
    T dotProduct(const vector3d &other) const { return X * other.X + Y * other.Y + Z * other.Z; }

    T X, Y, Z;
};

template <typename T>
struct line3d {
    vector3d<T> start;
    vector3d<T> end;
};

}
}

typedef glitch::core::vector3d<float> vector3df;
typedef glitch::core::line3d<float> line3df;

namespace CollisionHelpers {
vector3df getClosestPoint(const line3df &line, const vector3df &point);
}

// Closest point on a segment by projection onto the segment direction. The
// clamp tests compare the unnormalised projection with the squared length,
// so the comparisons flip when the length is not positive.
vector3df CollisionHelpers::getClosestPoint(const line3df &line, const vector3df &point)
{
    if (!(line.start == line.end)) {
        const vector3df offset = point - line.start;
        const vector3df direction = line.end - line.start;
        const float length_squared = direction.dotProduct(direction);
        const float projection = offset.dotProduct(direction);
        // The hint puts the branch for a positive length last, as in retail.
        if (__builtin_expect(length_squared > 0.0f, 0)) {
            if (projection < 0.0f)
                return line.start;
            if (length_squared < projection)
                return line.end;
        } else {
            if (projection > 0.0f)
                return line.start;
            if (length_squared > projection)
                return line.end;
        }
        const float ratio = projection / length_squared;
        vector3df closest;
        closest = line.start + direction * ratio;
        return closest;
    }
    return line.start;
}
