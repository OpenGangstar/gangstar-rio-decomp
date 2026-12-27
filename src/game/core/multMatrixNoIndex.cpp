// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
namespace glitch {
namespace core {
template <class T>
class CMatrix4 {
public:
    T &operator[](unsigned int index)
    {
        definitelyIdentityMatrix = false;
        return M[index];
    }
    const T &operator[](unsigned int index) const { return M[index]; }

    T M[16];
    bool definitelyIdentityMatrix;
};
}
}

// The product of two column-major matrices, with every element read into a local first.
void multMatrixNoIndex(const glitch::core::CMatrix4<float> &a, const glitch::core::CMatrix4<float> &b,
                       glitch::core::CMatrix4<float> &out)
{
    out.definitelyIdentityMatrix = false;
    const float a0 = a.M[0];
    const float a1 = a.M[1];
    const float a2 = a.M[2];
    const float a3 = a.M[3];
    const float a4 = a.M[4];
    const float a5 = a.M[5];
    const float a6 = a.M[6];
    const float a7 = a.M[7];
    const float a8 = a.M[8];
    const float a9 = a.M[9];
    const float a10 = a.M[10];
    const float a11 = a.M[11];
    const float a12 = a.M[12];
    const float a13 = a.M[13];
    const float a14 = a.M[14];
    const float a15 = a.M[15];
    const float b0 = b.M[0];
    const float b1 = b.M[1];
    const float b2 = b.M[2];
    const float b3 = b.M[3];
    const float b4 = b.M[4];
    const float b5 = b.M[5];
    const float b6 = b.M[6];
    const float b7 = b.M[7];
    const float b8 = b.M[8];
    const float b9 = b.M[9];
    const float b10 = b.M[10];
    const float b11 = b.M[11];
    const float b12 = b.M[12];
    const float b13 = b.M[13];
    const float b14 = b.M[14];
    const float b15 = b.M[15];

    float *M = out.M;
    M[0] = a0 * b0 + a4 * b1 + a8 * b2 + a12 * b3;
    M[1] = a1 * b0 + a5 * b1 + a9 * b2 + a13 * b3;
    M[2] = a2 * b0 + a6 * b1 + a10 * b2 + a14 * b3;
    M[3] = a3 * b0 + a7 * b1 + a11 * b2 + a15 * b3;
    M[4] = a0 * b4 + a4 * b5 + a8 * b6 + a12 * b7;
    M[5] = a1 * b4 + a5 * b5 + a9 * b6 + a13 * b7;
    M[6] = a2 * b4 + a6 * b5 + a10 * b6 + a14 * b7;
    M[7] = a3 * b4 + a7 * b5 + a11 * b6 + a15 * b7;
    M[8] = a0 * b8 + a4 * b9 + a8 * b10 + a12 * b11;
    M[9] = a1 * b8 + a5 * b9 + a9 * b10 + a13 * b11;
    M[10] = a2 * b8 + a6 * b9 + a10 * b10 + a14 * b11;
    M[11] = a3 * b8 + a7 * b9 + a11 * b10 + a15 * b11;
    M[12] = a0 * b12 + a4 * b13 + a8 * b14 + a12 * b15;
    M[13] = a1 * b12 + a5 * b13 + a9 * b14 + a13 * b15;
    M[14] = a2 * b12 + a6 * b13 + a10 * b14 + a14 * b15;
    M[15] = a3 * b12 + a7 * b13 + a11 * b14 + a15 * b15;
}
