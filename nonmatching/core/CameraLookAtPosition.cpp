// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// NOT MATCHING Camera::LookAt::getPosition: 4 of 254 words differ; four multiplications by the Y part of the rotation
// have their operands swapped. The pointer result of slot_140 and the const attribute give retail's block order.
// What GCC decided: it orders the operands of a product by the SSA numbers of both. After normalize() each part of the
// rotation is the result of a PHI that the scalar replacement (-fdump-tree-esra) creates. Its number comes from the list
// of free numbers, the last freed first: two each for W, Z, Y and X, so the second, fourth, sixth and eighth. Here they
// are 260, 34, 174 and 257, and the values of "level" have the numbers 176 to 187. Retail needs W, Y and X above them
// and Z below. The list holds the temporaries of the transform[i] calls (three for each) that forwprop removed.
// So the accesses to the matrix differ in retail. If operator[] returned a value, the list would fit once two more
// numbers were freed after it.
// Tried for the accesses: operator[], operator()(row, column), pointer(), by value and by reference, one through the
// other, an axis function, a vector constructor from a pointer, set(), named vectors in both orders, and getParent().
// Tried before: all orders of the four parts in makeInverse(), normalize(), the length and the product, swapped factors,
// named parts, by-value and in-place products, and 20 other forms of the quaternion functions.
// Round 9, two searches (88 forms): six forms of normalize(), two of makeInverse(), two of the product, five of the last
// statements and four of the arguments of rotationFromTo(), with operator[] by reference and by value. None is closer:
// by value 12 words differ, and the forms of normalize() and makeInverse() give the same code.
// Camera::LookAt::getPosition needs the quaternion functions of the engine, so it has its own file. Partial layouts;
// most member names are inferred from their use.

extern "C" float sqrtf(float value);

namespace glitch {
namespace core {

// Retail's block order shows that the compiler knew this function to have no side effects.
float reciprocal_squareroot(float value) __attribute__((const));

template <class T> struct vector3d {
    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d &other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d operator+(const vector3d &other) const
    {
        vector3d result(*this);
        result += other;
        return result;
    }
    vector3d &operator+=(const vector3d &other)
    {
        X += other.X;
        Y += other.Y;
        Z += other.Z;
        return *this;
    }

    T X, Y, Z;
};

template <class T> class CMatrix4 {
public:
    const T &operator[](int index) const { return M[index]; }

private:
    T M[16];
    bool definitelyIdentityMatrix;
};

class quaternion {
public:
    quaternion() : X(0.0f), Y(0.0f), Z(0.0f), W(1.0f) {}
    quaternion(float x, float y, float z, float w) : X(x), Y(y), Z(z), W(w) {}
    quaternion(const CMatrix4<float> &m)
    {
        const float trace = m[0] + m[5] + m[10];
        if (trace > 0.0f) {
            const float root = sqrtf(trace + 1.0f);
            const float scale = 0.5f / root;
            X = (m[9] - m[6]) * scale;
            Y = (m[2] - m[8]) * scale;
            Z = (m[4] - m[1]) * scale;
            W = 0.5f * root;
        } else if (m[0] > m[5] && m[0] > m[10]) {
            const float root = sqrtf(1.0f + m[0] - m[5] - m[10]);
            const float scale = 0.5f / root;
            X = 0.5f * root;
            Y = (m[1] + m[4]) * scale;
            Z = (m[8] + m[2]) * scale;
            W = (m[9] - m[6]) * scale;
        } else if (m[5] > m[10]) {
            const float root = sqrtf(1.0f + m[5] - m[0] - m[10]);
            const float scale = 0.5f / root;
            X = (m[1] + m[4]) * scale;
            Y = 0.5f * root;
            Z = (m[6] + m[9]) * scale;
            W = (m[2] - m[8]) * scale;
        } else {
            const float root = sqrtf(1.0f + m[10] - m[0] - m[5]);
            const float scale = 0.5f / root;
            X = (m[2] + m[8]) * scale;
            Y = (m[6] + m[9]) * scale;
            Z = 0.5f * root;
            W = (m[4] - m[1]) * scale;
        }
    }
    quaternion &makeInverse()
    {
        X = -X;
        Y = -Y;
        Z = -Z;
        return *this;
    }
    quaternion &normalize()
    {
        const float length = X * X + Y * Y + Z * Z + W * W;
        if (length != 0.0f) {
            const float scale = reciprocal_squareroot(length);
            X *= scale;
            Y *= scale;
            Z *= scale;
            W *= scale;
        }
        return *this;
    }
    quaternion &rotationFromTo(const vector3d<float> &from, const vector3d<float> &to);
    vector3d<float> operator*(const vector3d<float> &vector) const;
    quaternion operator*(const quaternion &other) const
    {
        return quaternion(W * other.X + X * other.W + Y * other.Z - Z * other.Y,
            W * other.Y + Y * other.W + Z * other.X - X * other.Z,
            W * other.Z + Z * other.W + X * other.Y - Y * other.X,
            W * other.W - other.X * X - Y * other.Y - other.Z * Z);
    }

private:
    float X, Y, Z, W;
};

}

namespace scene {
class ISceneNode {
public:
    virtual void slot_00();
    virtual void slot_04();
    virtual void slot_08();
    virtual void slot_0c();
    virtual void slot_10();
    virtual void slot_14();
    virtual void slot_18();
    virtual void slot_1c();
    virtual void slot_20();
    virtual void slot_24();
    virtual void slot_28();
    virtual void slot_2c();
    virtual void slot_30();
    virtual void slot_34();
    virtual void slot_38();
    virtual void slot_3c();
    virtual void slot_40();
    virtual void slot_44();
    virtual void slot_48();
    virtual void slot_4c();
    virtual const core::CMatrix4<float> &getRelativeTransformation() const;
    virtual void slot_54();
    virtual void slot_58();
    virtual void slot_5c();
    virtual void slot_60();
    virtual void slot_64();
    virtual void slot_68();
    virtual void slot_6c();
    virtual void slot_70();
    virtual void slot_74();
    virtual void slot_78();
    virtual void slot_7c();
    virtual void slot_80();
    virtual void slot_84();
    virtual void slot_88();
    virtual void slot_8c();
    virtual void slot_90();
    virtual void slot_94();
    virtual void slot_98();
    virtual void slot_9c();
    virtual void slot_a0();
    virtual const core::vector3d<float> &getPosition() const;
    core::vector3d<float> getAbsolutePosition() const;

    unsigned char unknown_004[212];
    ISceneNode *parent;
};
}
}

typedef glitch::core::vector3d<float> vector3df;

class Player {
public:
    virtual void slot_00();
    virtual void slot_04();
    virtual void slot_08();
    virtual void slot_0c();
    virtual void slot_10();
    virtual void slot_14();
    virtual void slot_18();
    virtual void slot_1c();
    virtual void slot_20();
    virtual void slot_24();
    virtual void slot_28();
    virtual void slot_2c();
    virtual void slot_30();
    virtual void slot_34();
    virtual void slot_38();
    virtual void slot_3c();
    virtual void slot_40();
    virtual void slot_44();
    virtual void slot_48();
    virtual void slot_4c();
    virtual void slot_50();
    virtual void slot_54();
    virtual void slot_58();
    virtual void slot_5c();
    virtual void slot_60();
    virtual void slot_64();
    virtual void slot_68();
    virtual void slot_6c();
    virtual void slot_70();
    virtual void slot_74();
    virtual void slot_78();
    virtual void slot_7c();
    virtual void slot_80();
    virtual void slot_84();
    virtual void slot_88();
    virtual void slot_8c();
    virtual void slot_90();
    virtual void slot_94();
    virtual void slot_98();
    virtual void slot_9c();
    virtual void slot_a0();
    virtual void slot_a4();
    virtual void slot_a8();
    virtual void slot_ac();
    virtual void slot_b0();
    virtual void slot_b4();
    virtual void slot_b8();
    virtual void slot_bc();
    virtual void slot_c0();
    virtual void slot_c4();
    virtual void slot_c8();
    virtual void slot_cc();
    virtual void slot_d0();
    virtual void slot_d4();
    virtual void slot_d8();
    virtual void slot_dc();
    virtual void slot_e0();
    virtual void slot_e4();
    virtual void slot_e8();
    virtual void slot_ec();
    virtual void slot_f0();
    virtual void slot_f4();
    virtual void slot_f8();
    virtual void slot_fc();
    virtual void slot_100();
    virtual void slot_104();
    virtual void slot_108();
    virtual void slot_10c();
    virtual void slot_110();
    virtual void slot_114();
    virtual void slot_118();
    virtual void slot_11c();
    virtual void slot_120();
    virtual void slot_124();
    virtual void slot_128();
    virtual void slot_12c();
    virtual void slot_130();
    virtual void slot_134();
    virtual void slot_138();
    virtual void slot_13c();
    virtual void *slot_140();

    static Player *s_player;
};

class Camera {
public:
    // Scene node that follows the camera's point of interest.
    class LookAt {
    public:
        vector3df getPosition() const;

    private:
        glitch::scene::ISceneNode *node;
    };
};

// Returns the place of the node. For some states of the player the offset of the node turns only around the vertical axis,
// so that the camera does not follow the pitch of the parent node.
vector3df Camera::LookAt::getPosition() const
{
    if (!node)
        return vector3df(0.0f, 0.0f, 0.0f);
    if (node->parent && Player::s_player->slot_140()) {
        const glitch::core::CMatrix4<float> &transform = node->parent->getRelativeTransformation();
        glitch::core::quaternion rotation(transform);
        rotation.makeInverse();
        rotation.normalize();
        glitch::core::quaternion level;
        level.rotationFromTo(vector3df(transform[0], transform[1], transform[2]),
                             vector3df(transform[0], transform[1], 0.0f));
        vector3df position = node->parent->getAbsolutePosition();
        return position + level * rotation * node->getPosition();
    }
    return node->getAbsolutePosition();
}
