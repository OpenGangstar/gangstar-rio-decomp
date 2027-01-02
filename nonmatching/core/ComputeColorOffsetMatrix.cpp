// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// MyMath::ComputeColorOffsetMatrix, apart from MyMath.cpp because it needs matrix operators.
//
// Not matching: the size (4,368 bytes), the frame and the number of each kind of instruction are right, but 87 of
// 1,092 words differ, the first at +0x4b4. All come from two registers: two sums of the matrix products, which
// belong to the second and the fourth row, have s12 and s13 exchanged in the products before +0xc60; between +0xb0c
// and +0xc54 some instructions are in another order as a consequence, and one reload takes s4 instead of s3.
// The comments on rounds 13 to 34 describe older sources. Round 46 refutes three of their conclusions, see the end
// of this comment.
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
// Round 34 (w15), six attempts, 117 variants. The exchanged operands are explained and the code below has retail's order in the
// products; the spills are not. Counted without literal pools, 942 instead of 934 instructions now agree apart from registers.
//   - GCC puts the operand with the lower SSA number first when it folds a product. Sums written in this function get the
//     lowest numbers. The element of color comes first only if operator* reads its row in the outer loop, in front of the
//     unrolling, and the sums are made in a loop that is unrolled early. Vector operators with loops over the elements do that.
//     The names of the operators and of the locals are inferred.
//   - The three Vect3D of the columns stay in the frame although nothing uses them, 48 bytes: it is now 1,304, retail has 1,272.
//   - The 11 stores and 8 loads of spilled registers are still missing, so the order of the operands is not their cause.
//   - scale.x + contrast is still exchanged. The same rule puts contrast, a parameter, first in the tree here; with sums written in this
//     function the tree is right, but there scale.x is probably still a load at the expansion, and GCC puts the register first.
//   - 1: loops that fill the matrices: the scale alone gives the same code, the saturations 4,392 or 4,536 bytes. 2: vector operators
//     for the sums alone, 4,292 to 4,300 bytes, by value 4,176 to 4,204. 3: the rows in operator* with four forms of the sums; as a
//     pointer to the row 4,208. 4: functions that make or fill the two matrices: no change, by value 4,212. 5: the code below and
//     24 relatives; Vect4D columns have a larger frame. 6: the scale copied or the sums made in front of an earlier product: the
//     same code behind the second product, 4,292 to 4,356 bytes and fewer equal instructions in front of it.
// Round 46 (w09) solved the operands, the frame and the spills. The code of both sides was executed symbolically:
// both calculate the same 349 values, so only the order, the operands and the registers could differ.
//   - Operands, two attempts. Retail calculates the products with the zeros of the scale and the saturations
//     separately in the trees and joins them only in the RTL passes. So the two matrices stay in memory. The
//     members are written by name (m00) and read through m[i][j], which GCC 4.4.3 does not connect in the trees.
//     Each sum with the contrast is the value of such an assignment, so that the target is memory and scale.x stays
//     in front. With a loop over k and a sum that starts with 0.0f in operator* no operand is exchanged any more.
//     Members that are written through m[i][j] give 35 exchanged additions, a function that gets all sixteen values
//     as arguments 2.
//   - Frame: retail's 18 matrices also fit to a source in which x and y are replaced by their transposed matrices,
//     and the scale and the saturations are locals in front of x and y. The three Vect3D are gone.
//   - Spills, five attempts. Without effect: the order of the assignments, sums inside the expressions, a cleared
//     matrix with +=, and vectors for the columns. Solved by writing the result of operator* through elements[i * 4
//     + j] and reading it through m[i][j]: then the last element of a product is not passed on as a value in the
//     trees either. That gave the 11 stores, the 8 loads and the 16 bytes. Saturations in front of the scale
//     correct the slots +48 and +52.
//   - The two registers, six attempts, not solved. Worse or equal: separate matrices for the transposed ones (87
//     words and 128 bytes more in the frame, or 682 words as initialized constants), one matrix for the scale and
//     the saturations (110 to 222), Transpose in the expression (4,396 and 4,400 bytes) or two statements (4,328),
//     y transposed first (159), the other paths for Transpose and operator=, a pointer that walks through the
//     result, and a loop over 16 elements (1,023 words and more).
//   - What is known about them: the scheduler prefers the instruction in which more registers die. Here the last
//     element of the transposed x dies in the fourth row, so that row comes before the second one, and the
//     allocator numbers the two sums in this order. Retail must have the second row first. The first CSE pass
//     forgets its table after 1,000 instructions, which is in this source exactly in the second row of that
//     product. Moving that limit alone (994 to 1,037, a diagnosis with --param max-cse-insns) changes nothing.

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
    x = Transpose(x);
    y = Transpose(y);
    color = color * y * x;
    const float red = base.y + saturation.x;
    const float green = base.y + saturation.y;
    const float blue = base.y + saturation.z;
    saturations.m00 = 0.3086f * (1.0f - red) + red;
    saturations.m01 = 0.3086f * (1.0f - green) + 0.0f;
    saturations.m02 = 0.3086f * (1.0f - blue) + 0.0f;
    saturations.m03 = 0.0f;
    saturations.m10 = 0.6094f * (1.0f - red) + 0.0f;
    saturations.m11 = 0.6094f * (1.0f - green) + green;
    saturations.m12 = 0.6094f * (1.0f - blue) + 0.0f;
    saturations.m13 = 0.0f;
    saturations.m20 = 0.082f * (1.0f - red) + 0.0f;
    saturations.m21 = 0.082f * (1.0f - green) + 0.0f;
    saturations.m22 = 0.082f * (1.0f - blue) + blue;
    saturations.m23 = 0.0f;
    saturations.m30 = 0.0f;
    saturations.m31 = 0.0f;
    saturations.m32 = 0.0f;
    saturations.m33 = 1.0f;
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
