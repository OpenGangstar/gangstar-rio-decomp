// FLAGS: -O3 -fno-strict-aliasing -fsigned-char

namespace MyMath {

struct Vect4D {
    // The operators and constructors use the two views of the union as the frame and the operand order of retail
    // require: GCC keeps an object that is accessed through both views on the stack.
    Vect4D() {}
    Vect4D(float vx, float vy, float vz, float vw)
    {
        elements[0] = vx;
        elements[1] = vy;
        elements[2] = vz;
        w = vw;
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
        return Vect4D(scale * vector.elements[0], scale * vector.y, scale * vector.z, 0.0f);
    }

    union {
        struct {
            float x, y, z, w;
        };
        float elements[4];
    };
};

struct Vect2D {
    Vect2D() {}
    Vect2D operator-(const Vect2D &other) const
    {
        Vect2D result;
        for (int i = 0; i < 2; ++i)
            result.elements[i] = elements[i] - other.elements[i];
        return result;
    }

    union {
        struct {
            float x, y;
        };
        float elements[2];
    };
};

struct Vertex4D {
    Vect4D position;
    Vect4D unknown_10[2];
    Vect4D tangent;
    Vect4D binormal;
    Vect2D coordinates;
};

// Gives the three corners of a triangle the tangent and binormal of its texture space.
void CalculateTBN(Vertex4D *v0, Vertex4D *v1, Vertex4D *v2)
{
    Vect4D edge1 = v1->position - v0->position;
    Vect4D edge2 = v2->position - v0->position;
    Vect2D coordinates1 = v1->coordinates - v0->coordinates;
    Vect2D coordinates2 = v2->coordinates - v0->coordinates;
    float scale = 1.0f / (coordinates1.elements[0] * coordinates2.elements[1] - coordinates1.elements[1] * coordinates2.elements[0]);
    Vect4D tangent = scale * (edge1 * coordinates2.elements[1] - edge2 * coordinates1.elements[1]);
    Vect4D binormal = scale * (edge2 * coordinates1.elements[0] - edge1 * coordinates2.elements[0]);
    v0->binormal = binormal;
    v0->tangent = tangent;
    v1->binormal = binormal;
    v1->tangent = tangent;
    v2->binormal = binormal;
    v2->tangent = tangent;
}

}
