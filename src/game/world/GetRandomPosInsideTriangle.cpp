// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "TriangleUID.h"

extern "C" long lrand48();

inline float randomFraction()
{
    return lrand48() * (1.0f / 2147483648.0f);
}

vector3df GetRandomPosInsideTriangle(const vector3df &a, const vector3df &b, const vector3df &c)
{
    const float weightA = randomFraction();
    const float fraction = randomFraction();
    const float weightB = (1.0f - weightA) * fraction;
    const float weightC = 1.0f - weightA - weightB;
    return a * weightA + b * weightB + c * weightC;
}

vector3df GetRandomPosInsideTriangle(const TriangleUID &id)
{
    vector3df a(0.0f, 0.0f, 0.0f);
    vector3df b(0.0f, 0.0f, 0.0f);
    vector3df c(0.0f, 0.0f, 0.0f);
    id.readHeightmapPositions(a, b, c);
    return GetRandomPosInsideTriangle(a, b, c);
}
