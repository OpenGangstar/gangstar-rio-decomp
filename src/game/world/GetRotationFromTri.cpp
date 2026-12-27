// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// GetRotationFromTri turns an object along the edge that gives the travel direction of a road triangle.
//
// The conversion to degrees is a template with an explicit instance, as in a library that instantiates its matrix
// class. GCC then inlines it late, and only that gives retail's registers for the products.
//
// Irrlicht 1.4.2: altered excerpts of the vector3d, quaternion and matrix code.
// Copyright (C) 2002-2008 Nikolaus Gebhardt
// This software is provided 'as-is', without any express or implied
// warranty. In no event will the authors be held liable for any damages
// arising from the use of this software.
// Permission is granted to anyone to use this software for any purpose,
// including commercial applications, and to alter it and redistribute it
// freely, subject to the following restrictions:
// 1. The origin of this software must not be misrepresented; you must not
// claim that you wrote the original software. If you use this software
// in a product, an acknowledgment in the product documentation would be
// appreciated but is not required.
// 2. Altered source versions must be plainly marked as such, and must not be
// misrepresented as being the original software.
// 3. This notice may not be removed or altered from any source distribution.
extern "C" {
double atan2(double y, double x);
double cos(double angle);
float asinf(float value);
double fabs(double value);
}

namespace glitch {
namespace core {

template <class T>
class vector3d {
public:
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d &other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d &operator=(const vector3d &other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }
    vector3d operator-(const vector3d &other) const { return vector3d(X - other.X, Y - other.Y, Z - other.Z); }
    vector3d operator*(T factor) const { return vector3d(X * factor, Y * factor, Z * factor); }

    T X;
    T Y;
    T Z;
};

template <class T>
inline T clamp(T value, T low, T high)
{
    return value > high ? high : value < low ? low : value;
}

class quaternion {
public:
    quaternion() : X(0), Y(0), Z(0), W(1) {}
    quaternion(const vector3d<float> &radians);
    quaternion &rotationFromTo(const vector3d<float> &from, const vector3d<float> &to);

    float X;
    float Y;
    float Z;
    float W;
};

// The angles of the matching rotation matrix, in degrees from 0 to 360.
template <class T>
inline vector3d<T> getRotationDegrees(const quaternion &rotation)
{
    const float x2 = rotation.X + rotation.X;
    const float y1 = rotation.Y;
    const float y2 = y1 + y1;
    const float z2 = rotation.Z + rotation.Z;
    const float z1 = rotation.Z;
    const float x1 = rotation.X;
    const float w1 = rotation.W;
    const float xw = x2 * w1;
    const float xx = x1 * x2;
    const float zz = z1 * z2;
    const float xy = x2 * y1;
    const float yw = y2 * w1;
    const float yz = y2 * z1;
    const float xz = x2 * z1;
    const float yy = y1 * y2;
    const float zw = z2 * w1;
    const float m0 = 1.0f - yy - zz;
    const float m1 = xy + zw;
    const float m2 = xz - yw;
    const float m4 = xy - zw;
    const float m5 = 1.0f - xx - zz;
    const float m6 = yz + xw;
    const float m10 = 1.0f - yy - xx;
    const double DEGREES = 57.29577951308232;

    double y = -asinf(clamp(m2, -1.0f, 1.0f));
    const double cosine = cos(y);
    y *= DEGREES;
    double x;
    double z;
    if (fabs(cosine) > 1e-8) {
        const double inverse = 1.0 / cosine;
        x = atan2(m6 * inverse, m10 * inverse) * DEGREES;
        z = atan2(m1 * inverse, m0 * inverse) * DEGREES;
    } else {
        x = 0.0;
        z = atan2(-m4, m5) * DEGREES;
    }
    if (x < 0.0)
        x += 360.0;
    if (y < 0.0)
        y += 360.0;
    if (z < 0.0)
        z += 360.0;
    return vector3d<float>(static_cast<float>(x), static_cast<float>(y), static_cast<float>(z));
}

}
}

template glitch::core::vector3d<float> glitch::core::getRotationDegrees<float>(const quaternion &);
typedef glitch::core::vector3d<float> vector3df;

// Travel directions of a road triangle, as in src/game/characters/PhysicAttributes.h.
struct WrongWay {
    unsigned char unknown_0 : 2;
    unsigned char firstLaneCount : 2;
    unsigned char direction : 2;
    unsigned char secondLaneCount : 2;
    unsigned char unknown_1;
};

struct HeightmapTriangle {
    unsigned char unknown_00[18];
    WrongWay wrongWay;
    unsigned char unknown_14[12];
};

struct HeightmapLayer {
    HeightmapTriangle *triangles;
    unsigned char unknown_04[24];
};

struct HeightmapSegment {
    unsigned char unknown_00[8];
    HeightmapLayer *layers;
    unsigned char unknown_0c[24];
};

struct PhysicMgr {
    unsigned char unknown_00[12];
    HeightmapSegment *segments;
};

extern PhysicMgr gPhysicMgr;

// Names one triangle of the height map.
class TriangleUID {
public:
    TriangleUID(const TriangleUID &other) : value(other.value) {}
    vector3df getHeightmapPosition(int corner) const;
    const WrongWay &getDirections() const
    {
        return gPhysicMgr.segments[segment].layers[layer].triangles[triangle].wrongWay;
    }

private:
    union {
        int value;
        struct {
            unsigned short unknown_00 : 1;
            unsigned short triangle : 15;
            unsigned short layer : 3;
            unsigned short segment : 13;
        };
    };
};

static const float DEGREES_TO_RADIANS = 0.017453292f;

// Turns an object along the edge that gives the travel direction of a road triangle.
glitch::core::quaternion GetRotationFromTri(TriangleUID triangle)
{
    const int way = triangle.getDirections().direction;
    vector3df direction(0.0f, 0.0f, 0.0f);
    int corner;
    if (way > 0) {
        corner = (way + 1) % 3;
    } else {
        corner = triangle.getDirections().unknown_0 - 1;
        if (corner < 0)
            return glitch::core::quaternion(vector3df(0.0f, 0.0f, 0.0f));
    }
    if (way <= 0)
        direction = triangle.getHeightmapPosition((corner + 1) % 3) - triangle.getHeightmapPosition(corner);
    else
        direction = triangle.getHeightmapPosition(corner) - triangle.getHeightmapPosition((corner + 1) % 3);
    direction.Z = 0.0f;
    glitch::core::quaternion rotation;
    rotation.rotationFromTo(vector3df(0.0f, 1.0f, 0.0f), direction);
    direction = glitch::core::getRotationDegrees<float>(rotation);
    direction.Z = -direction.Z;
    glitch::core::quaternion result(direction * DEGREES_TO_RADIANS);
    return result;
}
