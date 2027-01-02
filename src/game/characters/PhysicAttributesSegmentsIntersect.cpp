// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "PhysicAttributes.h"

// Whether the segments a-b and c-d meet in the plane of X and Y. Segments without a length meet nothing. Both of these tests
// are one condition, which decides the registers of the whole function.
bool PhysicAttributes::SegmentsIntersect(const vector3df &a, const vector3df &b, const vector3df &c, const vector3df &d)
{
    const bool isPoint = (a.X == b.X && a.Y == b.Y) || (c.X == d.X && c.Y == d.Y);
    if (isPoint)
        return false;
    const float denominator = (d.Y - c.Y) * (b.X - a.X) - (d.X - c.X) * (b.Y - a.Y);
    const float numeratorA = (d.X - c.X) * (a.Y - c.Y) - (d.Y - c.Y) * (a.X - c.X);
    const float numeratorB = (b.X - a.X) * (a.Y - c.Y) - (b.Y - a.Y) * (a.X - c.X);
    if (denominator != 0.0f) {
        const float u = numeratorA / denominator;
        const float v = numeratorB / denominator;
        return u >= 0.0f && u <= 1.0f && v >= 0.0f && v <= 1.0f;
    }
    return numeratorA == 0.0f && numeratorB == 0.0f;
}
