// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Triangle/box overlap test of the Akenine-Moller algorithm.
// 4 of 302 words differ, all in the last AXISTEST_Z12: two pairs of conditional moves stand in the other order. All
// other tests match, AXISTEST_Y1 included, with the plain order() helper. AXISTEST_Z12 keeps the inverted comparison:
// with order(p2, p1) the compiler turns "p2 < p1" into "p1 > p2", because p1 is calculated first (10 words).
// Round 13, one attempt with 15 forms, each also with -fno-unit-at-a-time, which changes nothing: calculating p2 before
// p1 in AXISTEST_Z12 exchanges the registers of the two products (26 words with order(), 30 with the inverted form).
// Before round 12 the choice stood in the macros as "if (!(p0 < p1))"; that gives 6 words, in Y1 and the last Z12.
// The order of the two conditional results there follows from the order of the blocks, and the registers from the order
// in which the edges meet; only an inline function with the plain comparison gives both.
// Round 14, five attempts: 32 forms of a helper for AXISTEST_Z12 alone, 27 helpers, projections and operand orders, 16
// combinations of the order of p1 and p2 with the comparison, 25 positions of rad, names and declarations, and 32 forms of
// the comparison in the macro. order(p2, p1) gives the order of the conditional moves, but the operands of the compare are
// then exchanged, in both uses of the macro. None is better than 4 words.
// Round 12, six attempts: the plain comparison in the macros (91 words), 24 flags with both forms, 48 uniform forms of
// comparison, body and declarations, 26 forms with defaults assigned first (1204 bytes), 32 helpers, switches and split
// tests, and order(p1, p2) in AXISTEST_Z12 (26 words).

namespace glitch {

namespace core {

template<class T> class vector3d {
public:
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}

    vector3d &operator=(const vector3d &other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }
    vector3d operator-(const vector3d &other) const
    {
        vector3d result;
        result.X = X - other.X;
        result.Y = Y - other.Y;
        result.Z = Z - other.Z;
        return result;
    }
    vector3d crossProduct(const vector3d &other) const;

    T X;
    T Y;
    T Z;
};

}

}

typedef glitch::core::vector3d<float> vector3df;

bool planeBoxOverlap(const vector3df &normal, const vector3df &vertex, const vector3df &maxbox);

template<class T> void find_minmax(T x0, T x1, T x2, T &min, T &max);

// Name inferred.
inline void order(float a, float b, float &min, float &max)
{
    if (a < b) {
        min = a;
        max = b;
    } else {
        min = b;
        max = a;
    }
}

#define AXISTEST_X01(a, b, fa, fb)                                \
    p0 = a * v0.Y - b * v0.Z;                                   \
    p2 = a * v2.Y - b * v2.Z;                                   \
    order(p0, p2, min, max);                                    \
    rad = fa * boxhalfsize.Y + fb * boxhalfsize.Z;              \
    if (min > rad || max < -rad) return false;

#define AXISTEST_X2(a, b, fa, fb)                                 \
    p0 = a * v0.Y - b * v0.Z;                                   \
    p1 = a * v1.Y - b * v1.Z;                                   \
    order(p0, p1, min, max);                                    \
    rad = fa * boxhalfsize.Y + fb * boxhalfsize.Z;              \
    if (min > rad || max < -rad) return false;

#define AXISTEST_Y02(a, b, fa, fb)                                \
    p0 = -a * v0.X + b * v0.Z;                                  \
    p2 = -a * v2.X + b * v2.Z;                                  \
    order(p0, p2, min, max);                                    \
    rad = fa * boxhalfsize.X + fb * boxhalfsize.Z;              \
    if (min > rad || max < -rad) return false;

#define AXISTEST_Y1(a, b, fa, fb)                                 \
    p0 = -a * v0.X + b * v0.Z;                                  \
    p1 = -a * v1.X + b * v1.Z;                                  \
    order(p0, p1, min, max);                                    \
    rad = fa * boxhalfsize.X + fb * boxhalfsize.Z;              \
    if (min > rad || max < -rad) return false;

#define AXISTEST_Z12(a, b, fa, fb)                                \
    p1 = a * v1.X - b * v1.Y;                                   \
    p2 = a * v2.X - b * v2.Y;                                   \
    if (!(p2 < p1)) { min = p1; max = p2; } else { min = p2; max = p1; }                                    \
    rad = fa * boxhalfsize.X + fb * boxhalfsize.Y;              \
    if (min > rad || max < -rad) return false;

#define AXISTEST_Z0(a, b, fa, fb)                                 \
    p0 = a * v0.X - b * v0.Y;                                   \
    p1 = a * v1.X - b * v1.Y;                                   \
    order(p0, p1, min, max);                                    \
    rad = fa * boxhalfsize.X + fb * boxhalfsize.Y;              \
    if (min > rad || max < -rad) return false;

// Tests nine edge cross product axes, the three box axes and the triangle plane.
bool triBoxOverlap(const vector3df &boxcenter, const vector3df &boxhalfsize, const vector3df *triverts)
{
    vector3df v0, v1, v2;
    float min, max, p0, p1, p2, rad, fex, fey, fez;
    vector3df normal, e0, e1, e2;

    v0 = triverts[0] - boxcenter;
    v1 = triverts[1] - boxcenter;
    v2 = triverts[2] - boxcenter;

    e0 = v1 - v0;
    e1 = v2 - v1;
    e2 = v0 - v2;

    fex = __builtin_fabsf(e0.X);
    fey = __builtin_fabsf(e0.Y);
    fez = __builtin_fabsf(e0.Z);
    AXISTEST_X01(e0.Z, e0.Y, fez, fey);
    AXISTEST_Y02(e0.Z, e0.X, fez, fex);
    AXISTEST_Z12(e0.Y, e0.X, fey, fex);

    fex = __builtin_fabsf(e1.X);
    fey = __builtin_fabsf(e1.Y);
    fez = __builtin_fabsf(e1.Z);
    AXISTEST_X01(e1.Z, e1.Y, fez, fey);
    AXISTEST_Y02(e1.Z, e1.X, fez, fex);
    AXISTEST_Z0(e1.Y, e1.X, fey, fex);

    fex = __builtin_fabsf(e2.X);
    fey = __builtin_fabsf(e2.Y);
    fez = __builtin_fabsf(e2.Z);
    AXISTEST_X2(e2.Z, e2.Y, fez, fey);
    AXISTEST_Y1(e2.Z, e2.X, fez, fex);
    AXISTEST_Z12(e2.Y, e2.X, fey, fex);

    find_minmax(v0.X, v1.X, v2.X, min, max);
    if (min > boxhalfsize.X || max < -boxhalfsize.X) return false;

    find_minmax(v0.Y, v1.Y, v2.Y, min, max);
    if (min > boxhalfsize.Y || max < -boxhalfsize.Y) return false;

    find_minmax(v0.Z, v1.Z, v2.Z, min, max);
    if (min > boxhalfsize.Z || max < -boxhalfsize.Z) return false;

    normal = e0.crossProduct(e1);
    return planeBoxOverlap(normal, v0, boxhalfsize);
}
#undef AXISTEST_X01
#undef AXISTEST_X2
#undef AXISTEST_Y02
#undef AXISTEST_Y1
#undef AXISTEST_Z12
#undef AXISTEST_Z0
