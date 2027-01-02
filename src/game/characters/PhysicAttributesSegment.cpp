// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Adapted from the Miami Vindication reconstruction, where one function does the work of both parts.
#define PHYSIC_VECTOR_OPERATORS_CALLED
#define PHYSIC_CROSS_PRODUCT_CALLED
#include "PhysicAttributes.h"

namespace glitch {
namespace core {
template <class T> class triangle3d {
public:
    triangle3d(const vector3d<T> &a, const vector3d<T> &b, const vector3d<T> &c) : pointA(a), pointB(b), pointC(c) {}

    bool getIntersectionWithLine(const vector3d<T> &linePoint, const vector3d<T> &lineDirection,
                                 vector3d<T> &intersection) const;

    vector3d<T> pointA;
    vector3d<T> pointB;
    vector3d<T> pointC;
};
} // namespace core
} // namespace glitch

typedef glitch::core::line3d<float> line3df;

static inline vector3df difference(const vector3df &a, const vector3df &b)
{
    vector3df result(a);
    result.v[0] -= b.v[0];
    result.v[1] -= b.v[1];
    result.v[2] -= b.v[2];
    return result;
}

static inline bool isBehind(const plane3df &plane, const vector3df &point)
{
    const float distance = plane.Normal.dotProduct(point) + plane.D;
    if (distance < -0.000001f)
        return false;
    if (distance > 0.000001f)
        return true;
    return false;
}

static inline bool isBetweenPoints(const vector3df &point, const vector3df &begin, const vector3df &end)
{
    const float length = (end - begin).getLengthSQ();
    return point.getDistanceFromSQ(begin) <= length && point.getDistanceFromSQ(end) <= length;
}

static inline bool getIntersectionWithLimitedLine(const glitch::core::triangle3d<float> &triangle, const line3df &line,
                                                  vector3df &intersection)
{
    return triangle.getIntersectionWithLine(line.start, difference(line.end, line.start), intersection)
        && isBetweenPoints(intersection, line.start, line.end);
}

static inline float cross(const vector3df &a, const vector3df &b)
{
    return a.v[0] * b.v[1] - a.v[1] * b.v[0];
}

// One step of the segment walk: marks the current triangle as visited, tests it against the segment when the
// segment's vertical plane crosses it, and goes on behind the edge through which the segment leaves.
bool PhysicAttributes::IntersectSegmentWithHeightMap(PhysicInfo &info, const plane3df &plane, const vector3df &start,
                                                     const vector3df &end, vector3df *point, vector3df *normal)
{
    const vector3df a = info.vertex0;
    const vector3df b = info.vertex1;
    const vector3df c = info.vertex2;
    const vector3df pa = difference(end, a);
    const vector3df pb = difference(end, b);
    const vector3df pc = difference(end, c);
    const vector3df ab = difference(b, a);
    const vector3df bc = difference(c, b);
    const vector3df ca = difference(a, c);
    const vector3df direction = difference(end, start);
    const vector3df sa = difference(a, start);
    const vector3df sb = difference(b, start);
    const vector3df sc = difference(c, start);

    info.triangle.getFlags()->lastUsed = s_currentUsed;

    if (isBehind(plane, a) || isBehind(plane, b) || isBehind(plane, c)) {
        const glitch::core::triangle3d<float> triangle(a, b, c);
        const line3df line(start.v[0], start.v[1], start.v[2], end.v[0], end.v[1], end.v[2]);
        vector3df hit;
        if (getIntersectionWithLimitedLine(triangle, line, hit)) {
            if (normal)
                *normal = ab.crossProduct(bc).normalize();
            if (point)
                *point = hit;
            return true;
        }
    }

    if (pa.v[1] * ab.v[0] - pa.v[0] * ab.v[1] < 0.0f
        && cross(direction, sa) * cross(direction, sb) < 0.0f) {
        const int result = IntersectSegmentWithTriEdge(info.triangle.getTriangle().neighbors[0], info, plane, start,
                                                       end, point, normal);
        if (result != 2)
            return result != 0;
    }
    if (pb.v[1] * bc.v[0] - pb.v[0] * bc.v[1] < 0.0f
        && cross(direction, sb) * cross(direction, sc) < 0.0f) {
        const int result = IntersectSegmentWithTriEdge(info.triangle.getTriangle().neighbors[1], info, plane, start,
                                                       end, point, normal);
        if (result != 2)
            return result != 0;
    }
    if (pc.v[1] * ca.v[0] - pc.v[0] * ca.v[1] < 0.0f
        && cross(direction, sc) * cross(direction, sa) < 0.0f) {
        const int result = IntersectSegmentWithTriEdge(info.triangle.getTriangle().neighbors[2], info, plane, start,
                                                       end, point, normal);
        if (result != 2)
            return result != 0;
    }
    return false;
}
