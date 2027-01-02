// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Matches all 4,368 bytes, but stays a draft until it is decided whether the second fitted form below is allowed:
// it only changes the number of instructions that the compiler sees, which comes near to padding.
//
// MyMath::ComputeColorOffsetMatrix, apart from MyMath.cpp because it needs matrix operators. The operators, Transpose
// and Clear are always expanded in retail; their names and the names of the locals and members are inferred.
//
// The matching bytes support three things here that look unusual:
//   - Fitted form: Mat4D is written through one member of its union and read through another (operator* writes
//     elements and reads m, the two matrices of the scale and the saturation are written by name). GCC 4.4.3 does not
//     connect the two in the trees, so retail's loads, stores and operand orders appear. With m[i][j] on both sides
//     the size is wrong.
//   - Fitted form: the scale matrix is cleared and then all its members are assigned, the zeros too. The repeated stores leave
//     no code, but the second CSE pass forgets its table after 1,000 instructions, and with fewer instructions in
//     front of that place 20 or more words differ. Retail's source has about this number of instructions there; which
//     statements they came from is not known.
//     Measured at the input of the second CSE pass: 1,220 instructions match, 1,213 give 20 different words, and 1,206,
//     with only the needed members assigned, 50. Both matrices set to identity first: 1,204 and 59. Cleared
//     by nothing, or only one of them cleared: 42. Saturations with all sixteen members too: 1,228, matches as well.
//   - y is replaced by its transposed matrix, while x has a local for it. Both with locals and a statement for each
//     product exchanges the operands of one multiplication.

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

struct Mat4D {
    Mat4D() {}
    void Clear()
    {
        for (int i = 0; i < 4; ++i)
            for (int j = 0; j < 4; ++j)
                m[i][j] = 0.0f;
    }
    Mat4D &operator=(const Mat4D &other)
    {
        for (int i = 0; i < 4; ++i)
            for (int j = 0; j < 4; ++j)
                m[i][j] = other.m[i][j];
        return *this;
    }

    union {
        struct {
            float m00, m01, m02, m03, m10, m11, m12, m13, m20, m21, m22, m23, m30, m31, m32, m33;
        };
        float m[4][4];
        float elements[16];
    };
};

inline Mat4D operator*(const Mat4D &left, const Mat4D &right)
{
    Mat4D result;
    for (int i = 0; i < 4; ++i) {
        for (int j = 0; j < 4; ++j) {
            float sum = 0.0f;
            for (int k = 0; k < 4; ++k)
                sum += left.m[i][k] * right.m[k][j];
            result.elements[i * 4 + j] = sum;
        }
    }
    return result;
}

inline Mat4D Transpose(Mat4D matrix)
{
    Mat4D result;
    for (int i = 0; i < 4; ++i)
        for (int j = 0; j < 4; ++j)
            result.m[i][j] = matrix.m[j][i];
    return result;
}

Mat4D GetXRotMat(float angle);
Mat4D GetYRotMat(float angle);
Mat4D GetZRotMat(float angle);

// Gives the matrix that changes the colours of the picture. The parts of base are the hue in degrees, the
// saturation and the brightness; saturation, offset and scale hold a further value for each colour.
Mat4D ComputeColorOffsetMatrix(Vect3D base, Vect3D saturation, Vect3D offset, Vect3D scale, float contrast)
{
    Mat4D color;
    Mat4D z;
    Mat4D scaling;
    Mat4D saturations;
    Mat4D x;
    Mat4D y;
    x = GetXRotMat(0.785398185f);
    y = GetYRotMat(-0.615478158f);
    color = x * y;
    z = GetZRotMat(base.x * 3.14159274f / 180.0f);
    color = color * z;
    Mat4D inverseX = Transpose(x);
    y = Transpose(y);
    color = color * y * inverseX;
    const float red = base.y + saturation.x;
    const float green = base.y + saturation.y;
    const float blue = base.y + saturation.z;
    saturations.Clear();
    saturations.m00 = 0.3086f * (1.0f - red) + red;
    saturations.m01 = 0.3086f * (1.0f - green) + 0.0f;
    saturations.m02 = 0.3086f * (1.0f - blue) + 0.0f;
    saturations.m10 = 0.6094f * (1.0f - red) + 0.0f;
    saturations.m11 = 0.6094f * (1.0f - green) + green;
    saturations.m12 = 0.6094f * (1.0f - blue) + 0.0f;
    saturations.m20 = 0.082f * (1.0f - red) + 0.0f;
    saturations.m21 = 0.082f * (1.0f - green) + 0.0f;
    saturations.m22 = 0.082f * (1.0f - blue) + blue;
    saturations.m33 = 1.0f;
    // The assignments of zeros repeat what Clear does (fitted, see above).
    scaling.Clear();
    scaling.m00 = scale.x + contrast;
    scaling.m01 = 0.0f;
    scaling.m02 = 0.0f;
    scaling.m03 = 0.0f;
    scaling.m10 = 0.0f;
    scaling.m11 = scale.y + contrast;
    scaling.m12 = 0.0f;
    scaling.m13 = 0.0f;
    scaling.m20 = 0.0f;
    scaling.m21 = 0.0f;
    scaling.m22 = scale.z + contrast;
    scaling.m23 = 0.0f;
    scaling.m30 = 0.0f;
    scaling.m31 = 0.0f;
    scaling.m32 = 0.0f;
    scaling.m33 = 1.0f;
    Mat4D result = color * scaling * saturations;
    result.m[3][0] = base.z - 1.0f + offset.x;
    result.m[3][1] = base.z - 1.0f + offset.y;
    result.m[3][2] = base.z - 1.0f + offset.z;
    return result;
}

}
