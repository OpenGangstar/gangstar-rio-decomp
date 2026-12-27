// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// MyMath::ComputeColorOffsetMatrix, apart from MyMath.cpp because it needs matrix operators.
//
// Not matching: 1072 words against 1092. The arithmetic is complete: the numbers of fmacs, fmuls and fadds are
// those of retail and the code agrees up to the call of GetZRotMat, apart from stack offsets and scheduling.
// Retail has two more matrices on its stack: three locals between color and x (here one), and six temporaries
// before the copies of x and y, which are the last slots (here three before and three after them). The
// different spills follow from that.
// Tried: Transpose by value and by reference, a product with the transposed matrix, copies of x and y as
// locals, the forms and orders of all loops, and the products as one expression or as separate statements.
// Named transposed matrices (with Transpose by value) give a frame of 1204 bytes; retail has 1272, this source 1128.
// Also tried, in sweeps past the usual limit of attempts: scaling and saturations assigned to locals that are
// declared before x and y, transposing by value in the main function, result declared before it is assigned, and
// products with a transposed right side. A frame near 1272 bytes is possible (named transposed matrices by value,
// with result assigned after its declaration, give 1268), but its slots are in another order than those of retail
// and fewer instructions agree. Transposing the two parameters in place, as here, agrees best.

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
    Mat4D() {}
    Mat4D(float m00, float m01, float m02, float m03, float m10, float m11, float m12, float m13, float m20,
          float m21, float m22, float m23, float m30, float m31, float m32, float m33)
    {
        m[0][0] = m00; m[0][1] = m01; m[0][2] = m02; m[0][3] = m03;
        m[1][0] = m10; m[1][1] = m11; m[1][2] = m12; m[1][3] = m13;
        m[2][0] = m20; m[2][1] = m21; m[2][2] = m22; m[2][3] = m23;
        m[3][0] = m30; m[3][1] = m31; m[3][2] = m32; m[3][3] = m33;
    }
    Mat4D &operator=(const Mat4D &other)
    {
        for (int i = 0; i < 4; ++i)
            for (int j = 0; j < 4; ++j)
                m[i][j] = other.m[i][j];
        return *this;
    }

    float m[4][4];
};

inline Mat4D operator*(const Mat4D &left, const Mat4D &right)
{
    Mat4D result;
    for (int i = 0; i < 4; ++i) {
        for (int j = 0; j < 4; ++j) {
            result.m[i][j] = 0.0f + left.m[i][0] * right.m[0][j] + left.m[i][1] * right.m[1][j]
                + left.m[i][2] * right.m[2][j] + left.m[i][3] * right.m[3][j];
        }
    }
    return result;
}

inline Mat4D Transpose(const Mat4D &matrix)
{
    Mat4D result;
    for (int i = 0; i < 4; ++i)
        for (int j = 0; j < 4; ++j)
            result.m[i][j] = matrix.m[j][i];
    return result;
}

inline Mat4D undoRotation(const Mat4D &matrix, Mat4D x, Mat4D y)
{
    x = Transpose(x);
    y = Transpose(y);
    return matrix * y * x;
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
    Mat4D x;
    Mat4D y;
    x = GetXRotMat(0.785398185f);
    y = GetYRotMat(-0.615478158f);
    color = x * y;
    z = GetZRotMat(base.x * 3.14159274f / 180.0f);
    color = undoRotation(color * z, x, y);
    const float scaleX = scale.x + contrast;
    const float scaleY = scale.y + contrast;
    const float scaleZ = scale.z + contrast;
    const Mat4D scaling(scaleX, 0.0f, 0.0f, 0.0f, 0.0f, scaleY, 0.0f, 0.0f,
                          0.0f, 0.0f, scaleZ, 0.0f, 0.0f, 0.0f, 0.0f, 1.0f);
    const float red = base.y + saturation.x;
    const float green = base.y + saturation.y;
    const float blue = base.y + saturation.z;
    const Mat4D saturations((1.0f - red) * 0.3086f + red, (1.0f - green) * 0.3086f + 0.0f, (1.0f - blue) * 0.3086f + 0.0f, 0.0f,
                          (1.0f - red) * 0.6094f + 0.0f, (1.0f - green) * 0.6094f + green, (1.0f - blue) * 0.6094f + 0.0f, 0.0f,
                          (1.0f - red) * 0.082f + 0.0f, (1.0f - green) * 0.082f + 0.0f, (1.0f - blue) * 0.082f + blue, 0.0f,
                          0.0f, 0.0f, 0.0f, 1.0f);
    Mat4D result = color * scaling * saturations;
    result.m[3][0] = base.z - 1.0f + offset.x;
    result.m[3][1] = base.z - 1.0f + offset.y;
    result.m[3][2] = base.z - 1.0f + offset.z;
    return result;
}

}
