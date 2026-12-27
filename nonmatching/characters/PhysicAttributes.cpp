// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "../../src/game/characters/PhysicAttributes.h"

// NONMATCHING: 272 bytes, 18 of 68 words differ: only VFP register numbers; retail holds b.X in s12 and b.Y in s14.
// The allocator serves these values by the sum of their block frequencies. Retail needs a.X, then the denominator, c.X
// and b.X. With f for the block of the second test and g for the body (the entry counts 1000) that is
// 4.5g >= 2f + 2g > 2000 + g, so f = 750 and g = 603: the second pair of tests is estimated as 50 and 39 percent.
// This form gives g = 457, a plain `if` for the second pair gives g = 491, and a plain `if` for the first pair gives
// f = 805, g = 603 and moves the block of the first return.
// Attempts: 6 (named, nested, positive and helper forms of both tests, a shared result, returns in either order).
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
