// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Adapted from the Miami Vindication reconstruction.
#define PHYSIC_VECTOR_OPERATORS_CALLED
#include "../../src/game/characters/PhysicAttributes.h"

namespace glf {
class Console {
public:
    static void Println(const char *format, ...);
};
} // namespace glf

static inline vector3df difference(const vector3df &a, const vector3df &b)
{
    vector3df result(a);
    result.X -= b.X;
    result.Y -= b.Y;
    result.Z -= b.Z;
    return result;
}

static inline vector3df getCenter(const vector3df &a, const vector3df &b, const vector3df &c)
{
    vector3df sum(a.X + b.X, a.Y + b.Y, a.Z + b.Z);
    sum += c;
    return sum / 3.0f;
}

// NONMATCHING: retail keeps `index` in sl and `crossing` in fp, this swaps them; 12 of 349 words. The allocator serves
// them by the sum of their block frequencies: here crossing 2403, this 2387, index 2307; retail needs index, this,
// crossing. A plain `if` for the outside test gives that order, but moves the test of `exact` out of line (1400 bytes);
// a helper with returns gives index, crossing, this. Attempts: 6 (forms of the outside test, of the message test and of
// the return order, 70 variants in all).
// Round 11, six attempts: with only the tests of u and v (or of u, v and the first of w) named and the rest in the
// `if`, both registers are right, but the constant is then returned through a VFP register (1,388 bytes). Without
// effect: named edge tests, forms of the result, a height per edge, forms of the message test.
// Round 14, three attempts (146 forms): a helper with returns for the outside test and a named message test put `index`
// into sl, but then `this` is in fp and `crossing` in r9, again 12 words. Retail needs index, this, crossing; no form
// gives it. Without effect: other forms of the edge tests, a helper for the message test.
// Round 16, three attempts (40, 40 and 48 forms), no effect or more differences: the outside test split into a flag and
// a condition at every place, the message test as a flag, the results in one variable, other forms of the three edge
// tests.
// Round 18, six attempts (48, 45, 35, 40, 40 and 46 forms), none better. Three conditions are now known, all on
// estimated frequencies: the test of `index` needs more than about 2300, so that `index` comes before `crossing`; the
// block order needs that test below 2000 or from 4000 to 4999; the last block needs less than about 148, or the height
// goes to a VFP register. A plain `if` gives 5135 and 82. With the weights u and v from a helper that is expanded late
// ("used", as in SetHeightAttributes) it is 4613 and 73 and the three registers are right, but then the block of the
// area (4686) falls through into the test of u > 1, because 2343 is above the limit of 2000 (1,396 bytes, 101 words).
// Without effect: groups of the six tests in helpers, one result variable for the edges, one file with
// GetTriangleFromPos that shares the helper.
// Round 20, six attempts (40, 42, 48, 48, 48 and 48 forms), none better. X and Y of vertex 0 copied in front of the
// weights, v and w assigned inside the condition and the message test as a named flag with an early return give all
// instructions in retail's order, and `index` in sl, with the weights expanded late; but `this` and `crossing` are then
// exchanged and the operands of some products are swapped (1,396 bytes, 25 words). There the estimates are 5217 for the
// area, 1513 for u > 1 and 48 for the last block. Worse: the edge stages left through a loop, as nested conditions or
// through helpers, a late helper for u > 1, the vertices by value.
// Round 22, six attempts (31, 48, 48, 48, 48 and 20 forms), none better. The function has no loop to write as do-while.
// With the message test as an early return, `if (index == 0 || !exact)`, all three registers are right, but the test of
// `exact` moves out of line (1,400 bytes). With the test in a helper that gives true or false they are right too, but
// the constant 999999 is set twice (1,404 bytes, two instructions differ in kind). Without a hint the best form with
// retail's order has 17 words: `index` and `crossing` exchanged and five products with swapped operands. Without effect
// or worse: a hint on the outside test, other tests of the recursive results, other ways to leave after the message.
// Round 26, six attempts (24, 42, 26, 48, 48 and 42 forms); the text is unchanged. All 12 words are the exchange of
// `index` and `crossing`. 1: the crossing test in a template helper with an explicit instance. 2: a statement between
// the test of a recursive height and its return. 3 and 4: nested tests. With all three edge tests written as
// `if (product < 0.0f) { if (!crossing || SegmentsIntersect(...)) {...} }`, the outside test as a plain `if` and
// `if (index != 0 && exact) return 999999.0f;` in front of the message, all three registers and all blocks are right.
// Only the result then goes through a VFP register (1,388 bytes, 5 instructions of another kind): the allocator gives
// it a cost of 2400 in a core register and 2392 in a VFP register. 5: other forms of the result and of the nested
// tests, no effect. 6: the crossing test left by `break` raises the cost in a core register to 5810 and more.
// Round 27, six attempts on the nested text and one on the order of `index` and `crossing`; the text is unchanged.
// 1: 24 forms of the last result. 2: 42 forms with the recursive height in a helper. 3: 28 forms that did not compile.
// 4: the same 28, corrected: the crossing test in a helper that is expanded late, much worse. 5: 36 forms with a second
// variable for some of the heights: the result is then in a core register, but the test of `exact` moves out of line.
// 6: one branch hint on `w > 1.0f`, not kept: the same. So the blocks of the nested text are only right while the
// result is in a VFP register, and the nested text is no way to retail. 7: 48 forms with a plain outside test and
// `(height = ...) != 999999.0f` in the condition of some edges, to bring the test of `index` between 4000 and 4999, as
// round 18 asks: 11 instructions of another kind at best.
// Open: a form with the plain outside test whose test of `index` has a frequency of 4000 to 4999; it has 5135 now.

// The height of the ground below a position, seen from the triangle that the record holds. When the position has left
// the triangle, the search goes on in the neighbour behind the crossed edge.
float PhysicAttributes::GetHeight(int index, const vector3df &position, bool crossing, bool exact)
{
    PhysicInfo &info = m_infos[index];
    const vector3df pa = difference(position, info.vertex0);
    const vector3df pb = difference(position, info.vertex1);
    const vector3df pc = difference(position, info.vertex2);
    const vector3df ab = difference(info.vertex1, info.vertex0);
    const vector3df bc = difference(info.vertex2, info.vertex1);
    const vector3df ca = difference(info.vertex0, info.vertex2);

    info.triangle.getFlags()->lastUsed = s_currentUsed;

    float height;
    if (pa.Y * ab.X - pa.X * ab.Y < 0.0f &&
        (!crossing || SegmentsIntersect(info.position, position, info.vertex0, info.vertex1))) {
        height = GetHeightForTriangleUID(index, info.triangle.getTriangle().neighbors[0], &info, position, crossing);
        if (height != 999999.0f)
            return height;
    }
    if (pb.Y * bc.X - pb.X * bc.Y < 0.0f &&
        (!crossing || SegmentsIntersect(info.position, position, info.vertex1, info.vertex2))) {
        height = GetHeightForTriangleUID(index, info.triangle.getTriangle().neighbors[1], &info, position, crossing);
        if (height != 999999.0f)
            return height;
    }
    if (pc.Y * ca.X - pc.X * ca.Y < 0.0f &&
        (!crossing || SegmentsIntersect(info.position, position, info.vertex2, info.vertex0))) {
        height = GetHeightForTriangleUID(index, info.triangle.getTriangle().neighbors[2], &info, position, crossing);
        if (height != 999999.0f)
            return height;
    }

    const float inverse = 1.0f / (ab.X * -ca.Y + ab.Y * ca.X);
    const float u = ((position.X - info.vertex1.X) * (info.vertex1.Y - info.vertex2.Y) -
                     (info.vertex1.X - info.vertex2.X) * (position.Y - info.vertex1.Y)) * inverse;
    const float v = ((position.X - info.vertex2.X) * (info.vertex2.Y - info.vertex0.Y) -
                     (info.vertex2.X - info.vertex0.X) * (position.Y - info.vertex2.Y)) * inverse;
    const float w = 1.0f - v - u;
    const bool outside = u < 0.0f || u > 1.0f || v < 0.0f || v > 1.0f || w < 0.0f || w > 1.0f;
    if (outside) {
        if (index == 0 || !exact) {
            const vector3df center = getCenter(info.vertex0, info.vertex1, info.vertex2);
            glf::Console::Println("ERROR: barycentric coord found is outside current triangle. "
                                  "Current triangle center pos is: %f %f %f\n",
                                  center.X, center.Y, center.Z);
            int material = 0;
            SetHeightAttributes(position, info, 0.0f, material);
        }
        return 999999.0f;
    }
    return ab.Z * v + info.vertex0.Z - w * ca.Z;
}
