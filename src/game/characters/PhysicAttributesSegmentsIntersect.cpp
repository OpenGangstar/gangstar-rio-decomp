// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "PhysicAttributes.h"

// Whether the segments a-b and c-d meet in the plane of X and Y. Segments without a length meet nothing. Both of these tests
// are one condition, which decides the registers of the whole function.
bool PhysicAttributes::SegmentsIntersect(const vector3df &a, const vector3df &b, const vector3df &c, const vector3df &d)
{
    const bool isPoint = (a.v[0] == b.v[0] && a.v[1] == b.v[1]) || (c.v[0] == d.v[0] && c.v[1] == d.v[1]);
    if (isPoint)
        return false;
    const float denominator = (d.v[1] - c.v[1]) * (b.v[0] - a.v[0]) - (d.v[0] - c.v[0]) * (b.v[1] - a.v[1]);
    const float numeratorA = (d.v[0] - c.v[0]) * (a.v[1] - c.v[1]) - (d.v[1] - c.v[1]) * (a.v[0] - c.v[0]);
    const float numeratorB = (b.v[0] - a.v[0]) * (a.v[1] - c.v[1]) - (b.v[1] - a.v[1]) * (a.v[0] - c.v[0]);
    if (denominator != 0.0f) {
        const float u = numeratorA / denominator;
        const float v = numeratorB / denominator;
        return u >= 0.0f && u <= 1.0f && v >= 0.0f && v <= 1.0f;
    }
    return numeratorA == 0.0f && numeratorB == 0.0f;
}
