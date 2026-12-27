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
    Vect4D(float vx, float vy, float vz, float vw)
    {
        elements[0] = vx;
        elements[1] = vy;
        elements[2] = vz;
        elements[3] = vw;
    }

    Vect4D &operator=(const Vect4D &other)
    {
        for (int i = 0; i < 4; ++i)
            elements[i] = other.elements[i];
        return *this;
    }
    Vect4D operator-(const Vect4D &other) const { return Vect4D(x - other.x, y - other.y, z - other.z, 0.0f); }
    Vect4D operator*(float scale) const { return Vect4D(x * scale, y * scale, z * scale, 0.0f); }
    friend Vect4D operator*(float scale, const Vect4D &vector)
    {
        return Vect4D(scale * vector.elements[0], scale * vector.elements[1], scale * vector.elements[2], 0.0f);
    }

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

struct Vertex4D {
    Vect4D position;
    Vect4D unknown_10[2];
    Vect4D tangent;
    Vect4D binormal;
    float u;
    float v;
};

// CalculateTBN does not match: 312 bytes like retail, but 14 of 78 words differ. The twelve
// products of an edge and a texture coordinate have their operands swapped, and retail
// reserves 160 unused stack bytes.
// Gives the three corners of a triangle the tangent and binormal of its texture space.
void CalculateTBN(Vertex4D *v0, Vertex4D *v1, Vertex4D *v2)
{
    Vect4D edge1 = v1->position - v0->position;
    Vect4D edge2 = v2->position - v0->position;
    float du1 = v1->u - v0->u;
    float du2 = v2->u - v0->u;
    float dv1 = v1->v - v0->v;
    float dv2 = v2->v - v0->v;
    float scale = 1.0f / (du1 * dv2 - dv1 * du2);
    Vect4D tangent = scale * (edge1 * dv2 - edge2 * dv1);
    Vect4D binormal = scale * (edge2 * du1 - edge1 * du2);
    v0->binormal = binormal;
    v0->tangent = tangent;
    v1->binormal = binormal;
    v1->tangent = tangent;
    v2->binormal = binormal;
    v2->tangent = tangent;
}

}
