// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Reused from gangstar-mv-decomp (src/game/world/MeshCollision.cpp).
namespace glitch {
namespace core {

template <typename T>
struct vector3d {
    vector3d() : X(0), Y(0), Z(0) {}
    T getDistanceFromSQ(const vector3d &other) const;

    T X, Y, Z;
};

template <typename T>
struct line3d {
    vector3d<T> start, end;
};

template <typename T>
struct triangle3d {
    bool getIntersectionWithLine(const vector3d<T> &point, const vector3d<T> &direction, vector3d<T> &intersection) const;

    vector3d<T> a, b, c;
};

}

namespace scene {
class IMesh;
class ISceneNode;
}
}

class MeshCollision {
public:
    MeshCollision(const glitch::scene::IMesh *mesh, const glitch::scene::ISceneNode *node);
    bool checkCollision(const glitch::core::triangle3d<float> &triangle, const glitch::core::line3d<float> &line) const;

private:
    const glitch::scene::ISceneNode *node;
    const glitch::scene::IMesh *mesh;
    // isRayCollideMesh caches the bounds, squared length and direction of the ray.
    mutable float lower_x, upper_x, lower_y, upper_y, lower_z, upper_z;
    mutable float length_squared;
    mutable glitch::core::vector3d<float> ray_direction;
};

MeshCollision::MeshCollision(const glitch::scene::IMesh *mesh_, const glitch::scene::ISceneNode *node_)
    : node(node_), mesh(mesh_)
{
}

// Rejects a triangle outside the cached bounds of the ray, then requires the hit point to lie within
// the length of the ray of both end points. The hints give the cold blocks their retail order.
bool MeshCollision::checkCollision(const glitch::core::triangle3d<float> &triangle,
                                   const glitch::core::line3d<float> &line) const
{
    if (lower_x > triangle.a.X && lower_x > triangle.b.X && __builtin_expect(lower_x > triangle.c.X, 1))
        return false;
    if (upper_x < triangle.a.X && upper_x < triangle.b.X && upper_x < triangle.c.X)
        return false;
    if (lower_y > triangle.a.Y && lower_y > triangle.b.Y && lower_y > triangle.c.Y)
        return false;
    if (upper_y < triangle.a.Y && upper_y < triangle.b.Y && upper_y < triangle.c.Y)
        return false;
    if (lower_z > triangle.a.Z && __builtin_expect(lower_z > triangle.b.Z, 0)
        && __builtin_expect(lower_z > triangle.c.Z, 1))
        return false;
    if (upper_z < triangle.a.Z && upper_z < triangle.b.Z && upper_z < triangle.c.Z)
        return false;

    glitch::core::vector3d<float> intersection;
    bool result = false;
    if (triangle.getIntersectionWithLine(line.start, ray_direction, intersection)) {
        const float from_start = intersection.getDistanceFromSQ(line.start);
        const float to_end = intersection.getDistanceFromSQ(line.end);
        result = from_start < length_squared && to_end < length_squared;
    }
    return result;
}
