// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// MyMath::ComputeColorOffsetMatrix, apart from MyMath.cpp because it needs matrix operators.
//
// Not matching: 4,292 bytes against 4,368 (1,073 instructions against 1,092).
// Sections of 400 bytes, instructions that agree with retail apart from stack offsets / also apart from registers:
//   0x000 100/100  0x190 100/100  0x320 97/97  0x4b0 90/100  0x640 96/100  0x7d0 92/100  0x960 87/88
//   0xaf0 47/68    0xc80 10/58    0xe10 2/57   0xfa0 10/66
// The first 0x4b0 bytes differ only in stack offsets, which follow from the 16 bytes that are missing in the frame
// (1,256 against 1,272). Up to 0xa5c there is one more difference, s12 and s13 exchanged.
//
// Round 13 found the layout of the stack. Retail has 18 matrices there, from the top: color, three locals, x, y, the
// results of GetXRotMat, GetYRotMat, x * y and GetZRotMat, six more temporaries, and the copies of x and y for
// Transpose. This source has the same 18. Two things lead to it: the transposed matrices are locals that are declared
// before x and y, and Mat4D contains a union. GCC lets variables of separate inlined calls share a stack slot, but not
// if their type contains a union; without the union the two copies share one slot.
// color * z must be stored before Transpose is called. In one expression with the transposed matrices, the
// multiplications start after the copies.
//
// What is left: retail has 11 stores and 8 loads more for spilled registers, all after 0xa5c, and the operands of the
// products with scaling and saturations are exchanged (fmacs s6, s21, s5 has the element of color first, here the
// scale comes first). The numbers of fmacs, fmuls, fadds and fsubs are equal.
// Without effect on the code: sums as locals or in the arguments, saturations before scaling, matrices filled by a
// function, contrast + scale.x, and offset.x + (base.z - 1).
// Worse: scaling and saturations assigned to locals (two more temporaries, copied by integer registers), made from four rows as in MyMath.cpp, filled with loops, returned by inline functions, the sums kept in
// scale and saturation or in a new Vect3D, a constructor with the named members, the products as one expression, a
// Vect3D without union. An operator* with an inner loop gives 936 instead of 934 instructions that agree apart from
// registers, but other registers in the first sections.
// Attempts: more than six for the sections after 0xaf0 in round 13; earlier rounds searched about 100 variants of a
// source with a wrong stack layout.
// Round 16, two attempts (40 and 47 forms). The two matrices of the scale and the saturation give nearly the same code in
// any order, with exchanged operands, and filled by element or by constructor, so they are not the cause. Worse: matrix
// operators that take an argument by value (4,840 bytes and more), and the products assigned to color (4,436).
// Round 20, three attempts (48, 50 and 37 forms). Filling the two matrices in another order changes only the size (4,304
// with the diagonal of the saturations last, 4,308 in reverse), not the exchanged operands; a fill in the order of the
// columns, an identity matrix that is then changed, and sums computed inside helper functions have no effect. Worse: an
// inner loop in operator*, helpers that take a Vect3D by value, and scaling the color before the saturations are computed.
// Round 22, three attempts (40, 40 and 48 forms). The 19 missing instructions, counted without literal pools, are 11 stores
// and 8 loads of spilled registers between 0xaf0 and the end; all other kinds of instructions have equal numbers. The
// order of the instructions differs there, so they cannot be assigned to smaller sections. Without effect: sums in float
// arrays filled by loops, sums in a Vect3D or Vect4D made by its constructor, a named matrix for the first product, and
// the brightness as a local. Worse: both matrices filled by loops with a table of weights, and the result declared first
// and assigned later (4,392 bytes, one matrix more in the frame). One Vect3D for the sums, filled by a loop over its
// elements, gives retail's frame size and 4,300 bytes, but this is a coincidence: the same 19 instructions are missing,
// and there are two more for addresses.
// Round 25, two attempts (24 and 39 forms), none better. Same code: operator*, Transpose(), the constructor or operator=
// marked as used, exchanged factors in operator*, a local sum there, and a named matrix for the first product. Worse: adding
// to the element in place, other loop orders, the products in two statements, and parameters changed in place (the
// contrast added to scale at the start gives 4,312 bytes, but fewer equal instructions).
// Round 29, two attempts (10 and 15 forms), none better. Same code: operator* as a member or with a local sum, the two matrices
// not const, initialized by copies or computed in the other order, a named first product, and weights as constants. Worse:
// other groupings of the product (4,168 to 4,844 bytes), the offsets as a fourth matrix (4,676) or added in place (4,500), a
// copy constructor with loops (4,416), a constructor with a loop (5,536), and parameters changed in place (4,180 to 4,240).
// Round 27 of w05, six attempts, none better (728 instructions agree apart from stack offsets, 931 also apart from registers):
//   - Worse: Vect3D as an array that all members index, with a copy constructor (4,696 bytes) and without (4,232).
//   - Retail adds scale.x + contrast with scale.x as first operand, ours has contrast first. The trees have retail's order;
//     the swap comes after them, probably at the expansion, where the first is still a load from memory and the second a
//     register (not checked in the RTL dumps). Loads into locals in front of the sums do not change it.
//   - In the products the sum has a lower SSA number than the elements of color, which puts it first. Sums made in an inline
//     function do not change that, also not with -fno-early-inlining (used for a diagnosis only).
//   - Same code: operators for Vect3D + float and Vect3D + Vect3D, a reference to contrast, and either group of sums between
//     the earlier products. Worse: both groups there (4,236), sums added in place in a copy (4,176 to 4,212), and functions that
//     fill a matrix with loops, returned or by reference (4,392 and more, one matrix more in the frame for each).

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

    union {
        struct {
            float m00, m01, m02, m03, m10, m11, m12, m13, m20, m21, m22, m23, m30, m31, m32, m33;
        };
        float m[4][4];
    };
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
    Mat4D inverseX;
    Mat4D inverseY;
    Mat4D x;
    Mat4D y;
    x = GetXRotMat(0.785398185f);
    y = GetYRotMat(-0.615478158f);
    color = x * y;
    z = GetZRotMat(base.x * 3.14159274f / 180.0f);
    color = color * z;
    inverseX = Transpose(x);
    inverseY = Transpose(y);
    color = color * inverseY * inverseX;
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
