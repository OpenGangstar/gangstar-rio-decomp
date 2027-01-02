// FLAGS: -O3 -fno-strict-aliasing -fsigned-char

extern "C" double sin(double angle);
extern "C" double cos(double angle);

namespace MyMath {

struct Vect3D {
    Vect3D() {}
    Vect3D(float vx, float vy, float vz) : x(vx), y(vy), z(vz) {}

    union {
        struct {
            float x, y, z;
        };
        float elements[3];
    };
};

struct Vect4D {
    Vect4D() {}
    Vect4D(float vx, float vy, float vz, float vw) : x(vx), y(vy), z(vz), w(vw) {}

    float &operator[](int index) { return elements[index]; }

    union {
        struct {
            float x, y, z, w;
        };
        float elements[4];
    };
};

struct Mat4D {
    Mat4D(Vect4D row0, Vect4D row1, Vect4D row2, Vect4D row3)
    {
        for (int i = 0; i < 4; ++i) {
            m[0][i] = row0[i];
            m[1][i] = row1[i];
            m[2][i] = row2[i];
            m[3][i] = row3[i];
        }
    }

    float m[4][4];
};

bool Clamp(float high, float low, float &value)
{
    if (value > high) {
        value = high;
        return true;
    }
    if (value < low) {
        value = low;
        return true;
    }
    return false;
}

bool Clamp(int high, int low, int &value)
{
    if (value > high) {
        value = high;
        return true;
    }
    if (value < low) {
        value = low;
        return true;
    }
    return false;
}

bool Overflow(float high, float low, float &value)
{
    if (value > high) {
        value = low;
        return true;
    }
    if (value < low) {
        value = high;
        return true;
    }
    return false;
}

bool Overflow(int high, int low, int &value)
{
    if (value > high) {
        value = low;
        return true;
    }
    if (value < low) {
        value = high;
        return true;
    }
    return false;
}

Mat4D GetRotationMatrix(Vect4D angles)
{
    Vect4D row0(cos(angles.y) * cos(angles.z),
                cos(angles.x) * sin(angles.z) + cos(angles.z) * (sin(angles.x) * sin(angles.y)),
                sin(angles.z) * sin(angles.x) - cos(angles.z) * (cos(angles.x) * sin(angles.y)), 0.0f);
    Vect4D row1(-cos(angles.y) * sin(angles.z),
                cos(angles.z) * cos(angles.x) - sin(angles.z) * (sin(angles.x) * sin(angles.y)),
                cos(angles.z) * sin(angles.x) + sin(angles.z) * (cos(angles.x) * sin(angles.y)), 0.0f);
    Vect4D row2(sin(angles.y), -sin(angles.x) * cos(angles.y), cos(angles.y) * cos(angles.x), 0.0f);
    Vect4D row3(0.0f, 0.0f, 0.0f, 1.0f);
    return Mat4D(row0, row1, row2, row3);
}

Mat4D GetLHRotationMatrix(Vect4D angles)
{
    Vect4D row0(cos(angles.y) * cos(angles.z),
                -cos(angles.x) * sin(angles.z) + cos(angles.z) * (sin(angles.x) * sin(angles.y)),
                sin(angles.z) * sin(angles.x) + cos(angles.z) * (cos(angles.x) * sin(angles.y)), 0.0f);
    Vect4D row1(cos(angles.y) * sin(angles.z),
                cos(angles.z) * cos(angles.x) + sin(angles.z) * (sin(angles.x) * sin(angles.y)),
                -sin(angles.x) * cos(angles.z) + sin(angles.z) * (cos(angles.x) * sin(angles.y)), 0.0f);
    Vect4D row2(-sin(angles.y), cos(angles.y) * sin(angles.x), cos(angles.y) * cos(angles.x), 0.0f);
    Vect4D row3(0.0f, 0.0f, 0.0f, 1.0f);
    return Mat4D(row0, row1, row2, row3);
}

Mat4D GetZRotMat(float angle)
{
    float c = cos(angle);
    float s = sin(angle);
    Vect4D row0(c, s, 0.0f, 0.0f);
    Vect4D row1(-s, c, 0.0f, 0.0f);
    Vect4D row2(0.0f, 0.0f, 1.0f, 0.0f);
    Vect4D row3(0.0f, 0.0f, 0.0f, 1.0f);
    return Mat4D(row0, row1, row2, row3);
}

Mat4D GetZRotMat(float s, float c)
{
    Vect4D row0(c, s, 0.0f, 0.0f);
    Vect4D row1(-s, c, 0.0f, 0.0f);
    Vect4D row2(0.0f, 0.0f, 1.0f, 0.0f);
    Vect4D row3(0.0f, 0.0f, 0.0f, 1.0f);
    return Mat4D(row0, row1, row2, row3);
}

Mat4D GetXRotMat(float angle)
{
    Vect4D row0(1.0f, 0.0f, 0.0f, 0.0f);
    Vect4D row1(0.0f, cos(angle), sin(angle), 0.0f);
    Vect4D row2(0.0f, -sin(angle), cos(angle), 0.0f);
    Vect4D row3(0.0f, 0.0f, 0.0f, 1.0f);
    return Mat4D(row0, row1, row2, row3);
}

Mat4D GetXRotMat(float s, float c)
{
    Vect4D row0(1.0f, 0.0f, 0.0f, 0.0f);
    Vect4D row1(0.0f, c, s, 0.0f);
    Vect4D row2(0.0f, -s, c, 0.0f);
    Vect4D row3(0.0f, 0.0f, 0.0f, 1.0f);
    return Mat4D(row0, row1, row2, row3);
}

Mat4D GetYRotMat(float angle)
{
    float c = cos(angle);
    float s = sin(angle);
    Vect4D row0(c, 0.0f, -s, 0.0f);
    Vect4D row1(0.0f, 1.0f, 0.0f, 0.0f);
    Vect4D row2(s, 0.0f, c, 0.0f);
    Vect4D row3(0.0f, 0.0f, 0.0f, 1.0f);
    return Mat4D(row0, row1, row2, row3);
}

Mat4D GetYRotMat(float s, float c)
{
    Vect4D row0(c, 0.0f, -s, 0.0f);
    Vect4D row1(0.0f, 1.0f, 0.0f, 0.0f);
    Vect4D row2(s, 0.0f, c, 0.0f);
    Vect4D row3(0.0f, 0.0f, 0.0f, 1.0f);
    return Mat4D(row0, row1, row2, row3);
}

// Rotation around the given axis. Retail uses z * z in the
// second diagonal element as well.
Mat4D GetDirectionRotationMatrix(Vect4D axis, float angle)
{
    Vect4D row0(cos(angle) + (axis.x * axis.x) * (1 - cos(angle)),
                (1 - cos(angle)) * (axis.x * axis.y) - axis.z * sin(angle),
                (1 - cos(angle)) * (axis.x * axis.z) + sin(angle) * axis.y, 0.0f);
    Vect4D row1((1 - cos(angle)) * (axis.x * axis.y) + axis.z * sin(angle),
                cos(angle) + (1 - cos(angle)) * (axis.z * axis.z),
                (1 - cos(angle)) * (axis.y * axis.z) - sin(angle) * axis.x, 0.0f);
    Vect4D row2((1 - cos(angle)) * (axis.x * axis.z) - sin(angle) * axis.y,
                (1 - cos(angle)) * (axis.y * axis.z) + sin(angle) * axis.x,
                cos(angle) + (1 - cos(angle)) * (axis.z * axis.z), 0.0f);
    Vect4D row3(0.0f, 0.0f, 0.0f, 1.0f);
    return Mat4D(row0, row1, row2, row3);
}

Mat4D GetTranslationMatrix(Vect4D offset)
{
    Vect4D row0(1.0f, 0.0f, 0.0f, 0.0f);
    Vect4D row1(0.0f, 1.0f, 0.0f, 0.0f);
    Vect4D row2(0.0f, 0.0f, 1.0f, 0.0f);
    Vect4D row3(offset.x, offset.y, offset.z, 1.0f);
    return Mat4D(row0, row1, row2, row3);
}

Mat4D GetScaleMatrix(Vect4D scale)
{
    Vect4D row0(scale.x, 0.0f, 0.0f, 0.0f);
    Vect4D row1(0.0f, scale.y, 0.0f, 0.0f);
    Vect4D row2(0.0f, 0.0f, scale.z, 0.0f);
    Vect4D row3(0.0f, 0.0f, 0.0f, 1.0f);
    return Mat4D(row0, row1, row2, row3);
}

Vect3D Cross(Vect3D a, Vect3D b)
{
    return Vect3D(a.y * b.z - a.z * b.y, a.z * b.x - a.x * b.z, a.x * b.y - a.y * b.x);
}

Vect4D Cross(Vect4D a, Vect4D b)
{
    return Vect4D(a.y * b.z - a.z * b.y, a.z * b.x - b.z * a.x, a.x * b.y - a.y * b.x, 0.0f);
}

bool IsZero(float value)
{
    return value < 0.001f && value > -0.001f;
}

bool IsPositive(float value)
{
    return value > 0.0f;
}

bool SameSign(float a, float b)
{
    return a * b > 0.0f;
}

float GetSign(float value)
{
    return value > 0.0f ? 1.0f : -1.0f;
}

}

namespace MyMath {
extern const float DTR = 0.017453292f; // degrees to radians
}
