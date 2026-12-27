// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "../../src/game/characters/PhysicAttributes.h"

// Not matching: only the VFP register numbers differ; retail holds b.X in s12 and b.Y in s14; 18 of 68 words. The
// allocator orders these values by block frequency. A plain `if` for the first test gives retail's registers for b, but
// moves the block of the first return. The two nested tests give retail's block order without -fno-tree-vrp.
bool PhysicAttributes::SegmentsIntersect(const vector3df &a, const vector3df &b, const vector3df &c,
                                         const vector3df &d)
{
    const bool firstIsPoint = a.X == b.X && a.Y == b.Y;
    if (firstIsPoint)
        return false;
    const bool secondIsPoint = c.X == d.X && c.Y == d.Y;
    if (secondIsPoint)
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
