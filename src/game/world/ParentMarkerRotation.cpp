// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// ParentMarker::SetRotation, apart from ParentMarker.cpp because it needs the matrix and
// quaternion operations in full, which the shared LevelObject.h does not declare.
// The separate copies of getMatrix and of the assignment ("used") make GCC inline them late,
// which gives the block order of retail. Partial layouts; member names are inferred.

extern "C" float sqrtf(float value);
extern "C" void *memcpy(void *target, const void *source, __SIZE_TYPE__ size);
extern "C" void *memset(void *memory, int value, __SIZE_TYPE__ size);

namespace glitch {
namespace core {

template <typename T>
class vector3d {
public:
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d<T> &other) : X(other.X), Y(other.Y), Z(other.Z) {}

    T X;
    T Y;
    T Z;
};

template <typename T>
class CMatrix4 {
public:
    enum Constructor { IDENTITY, NOTHING };

    CMatrix4(Constructor constructor = IDENTITY) : isIdentity(false)
    {
        if (constructor == IDENTITY)
            makeIdentity();
    }
    CMatrix4 &operator=(const CMatrix4 &other)
    {
        memcpy(pointer(), other.M, sizeof(M));
        isIdentity = other.isIdentity;
        return *this;
    }
    T *pointer()
    {
        isIdentity = false;
        return M;
    }
    CMatrix4 &makeIdentity()
    {
        memset(M, 0, sizeof(M));
        M[15] = M[10] = M[5] = M[0] = T(1);
        isIdentity = true;
        return *this;
    }
    T operator[](int index) const { return M[index]; }
    T &operator[](int index)
    {
        isIdentity = false;
        return M[index];
    }
    void setTranslation(const vector3d<T> &translation)
    {
        M[12] = translation.X;
        M[13] = translation.Y;
        M[14] = translation.Z;
        isIdentity = false;
    }
    vector3d<T> getTranslation() const { return vector3d<T>(M[12], M[13], M[14]); }
    CMatrix4 operator*(const CMatrix4 &other) const
    {
        CMatrix4 result(NOTHING);
        if (isIdentity) {
            memcpy(&result, &other, 65); // sixteen elements and the flag
            return result;
        }
        if (other.isIdentity) {
            memcpy(&result, this, 65);
            return result;
        }
        result.M[0] = M[0] * other.M[0] + M[4] * other.M[1] + M[8] * other.M[2];
        result.M[1] = M[1] * other.M[0] + M[5] * other.M[1] + M[9] * other.M[2];
        result.M[2] = M[2] * other.M[0] + M[6] * other.M[1] + M[10] * other.M[2];
        result.M[3] = 0;
        result.M[4] = M[0] * other.M[4] + M[4] * other.M[5] + M[8] * other.M[6];
        result.M[5] = M[1] * other.M[4] + M[5] * other.M[5] + M[9] * other.M[6];
        result.M[6] = M[2] * other.M[4] + M[6] * other.M[5] + M[10] * other.M[6];
        result.M[7] = 0;
        result.M[8] = M[0] * other.M[8] + M[4] * other.M[9] + M[8] * other.M[10];
        result.M[9] = M[1] * other.M[8] + M[5] * other.M[9] + M[9] * other.M[10];
        result.M[10] = M[2] * other.M[8] + M[6] * other.M[9] + M[10] * other.M[10];
        result.M[11] = 0;
        result.M[12] = M[0] * other.M[12] + M[4] * other.M[13] + M[8] * other.M[14] + M[12];
        result.M[13] = M[1] * other.M[12] + M[5] * other.M[13] + M[9] * other.M[14] + M[13];
        result.M[14] = M[2] * other.M[12] + M[6] * other.M[13] + M[10] * other.M[14] + M[14];
        result.M[15] = 1;
        return result;
    }

private:
    T M[16];
    bool isIdentity;
};

class quaternion {
public:
    quaternion() : X(0), Y(0), Z(0), W(1) {}
    quaternion(const CMatrix4<float> &matrix) { *this = matrix; }
    // Stand-in for callers elsewhere in the retail file: without used ParentMarker::SetRotation does not match.
    __attribute__((used)) quaternion &operator=(const CMatrix4<float> &m)
    {
        const float trace = m[0] + m[5] + m[10];
        if (trace > 0.0f) {
            const float root = sqrtf(trace + 1.0f);
            const float scale = 0.5f / root;
            X = (m[9] - m[6]) * scale;
            Y = (m[2] - m[8]) * scale;
            W = root * 0.5f;
            Z = (m[4] - m[1]) * scale;
        } else if (m[0] > m[5] && m[0] > m[10]) {
            const float root = sqrtf(m[0] + 1.0f - m[5] - m[10]);
            const float scale = 0.5f / root;
            X = root * 0.5f;
            Y = (m[1] + m[4]) * scale;
            Z = (m[8] + m[2]) * scale;
            W = (m[9] - m[6]) * scale;
        } else if (m[5] > m[10]) {
            const float root = sqrtf(m[5] + 1.0f - m[0] - m[10]);
            const float scale = 0.5f / root;
            X = (m[1] + m[4]) * scale;
            Z = (m[6] + m[9]) * scale;
            W = (m[2] - m[8]) * scale;
            Y = root * 0.5f;
        } else {
            const float root = sqrtf(m[10] + 1.0f - m[0] - m[5]);
            const float scale = 0.5f / root;
            X = (m[2] + m[8]) * scale;
            Y = (m[6] + m[9]) * scale;
            W = (m[4] - m[1]) * scale;
            Z = root * 0.5f;
        }
        X = -X;
        Y = -Y;
        Z = -Z;
        return normalize();
    }
    quaternion &normalize()
    {
        const float length = X * X + Y * Y + Z * Z + W * W;
        if (length == 0.0f)
            return *this;
        const float scale = 1.0f / sqrtf(length);
        X *= scale;
        Y *= scale;
        Z *= scale;
        W *= scale;
        return *this;
    }
    // The separate copy in the library.
    void getMatrix(CMatrix4<float> &matrix) const;
    // Stand-in for callers elsewhere in the retail file: without used ParentMarker::SetRotation does not match.
    __attribute__((used)) void getMatrix(CMatrix4<float> &matrix, const vector3d<float> &translation) const
    {
        const float x2 = X + X;
        const float y2 = Y + Y;
        const float z2 = Z + Z;
        const float zz = Z * z2;
        const float xy = Y * x2;
        const float xx = X * x2;
        const float xz = Z * x2;
        const float yy = Y * y2;
        const float wx = W * x2;
        const float yz = Z * y2;
        const float wy = W * y2;
        const float wz = W * z2;
        matrix[0] = 1.0f - yy - zz;
        matrix[1] = xy + wz;
        matrix[2] = xz - wy;
        matrix[3] = 0.0f;
        matrix[4] = xy - wz;
        matrix[5] = 1.0f - xx - zz;
        matrix[6] = yz + wx;
        matrix[7] = 0.0f;
        matrix[8] = xz + wy;
        matrix[9] = yz - wx;
        matrix[10] = 1.0f - yy - xx;
        matrix[11] = 0.0f;
        matrix.setTranslation(translation);
    }

    float X;
    float Y;
    float Z;
    float W;
};

}
}

typedef glitch::core::vector3d<float> Vector3;
typedef glitch::core::CMatrix4<float> Matrix4;
typedef glitch::core::quaternion Quaternion;

namespace glitch {
namespace scene {
class ISceneNode;
}
}

class LevelObject;
class Rtti;
typedef void (*SceneNodeCleanup)(int, glitch::scene::ISceneNode *, int, void **);

// The names and the parameters of the virtual functions are those of the retail virtual table; their return types are
// inferred.
class LevelObject {
public:
    virtual const Rtti *GetRtti() const;
    virtual glitch::scene::ISceneNode *grabSceneNode(int, void ***, bool);
    virtual void dropSceneNode();
    virtual SceneNodeCleanup setupSceneNode(int, glitch::scene::ISceneNode *, int, void **);
    virtual void enable();
    virtual void disable();
    virtual ~LevelObject();
    virtual void Release();
    virtual int getProperty(int) const;
    virtual void setProperty(int, int);
    virtual bool isTaggedForKill() const;
    virtual void notify(int, LevelObject *);
    virtual int getTargetingOffset() const;
    virtual void loadSceneNode(bool);
    virtual void WarmUp();
    virtual void OnSpawn();
    virtual void OnDespawn();
    virtual void setSpawnType(int);
    virtual int getSpawnType();
    virtual int getReputationReward() const;
    virtual int getHighlightOffset() const;
    virtual unsigned short GetMeshID() const;
    virtual unsigned short GetMatID() const;
    virtual unsigned short GetTriID() const;
    virtual int GetTriUID() const;
    virtual bool IsVisible() const;
    virtual Vector3 GetPosition() const;
    virtual const Quaternion &GetRotation() const;
    virtual glitch::core::vector3d<float> GetRight() const;
    virtual glitch::core::vector3d<float> GetFront() const;
    virtual void SetPosition(const Vector3 &position);
    virtual void SetRotation(const glitch::core::vector3d<float> &);
    virtual void SetRotation(const Quaternion &rotation);
};

class Transformation : public LevelObject {
public:
    virtual void SetRotation(const Quaternion &rotation);

private:
    unsigned char unknown_04[132];
};

class ParentMarker : public Transformation {
public:
    virtual ~ParentMarker();
    virtual void SetRotation(const Quaternion &rotation);

private:
    // The place of a child as seen from the marker.
    struct ChildrenInfo {
        LevelObject *object;
        Vector3 offset;
        Quaternion rotation;
    };

    void *childNames[3];
    ChildrenInfo *children;
    int childCount;
};

// Turns the children around the marker with it.
void ParentMarker::SetRotation(const Quaternion &rotation)
{
    Transformation::SetRotation(rotation);
    Matrix4 own;
    GetRotation().getMatrix(own);
    own.setTranslation(GetPosition());
    for (int i = 0; i < childCount; ++i) {
        Matrix4 matrix;
        children[i].rotation.getMatrix(matrix, Vector3());
        matrix.setTranslation(children[i].offset);
        matrix = own * matrix;
        children[i].object->SetRotation(Quaternion(matrix));
        children[i].object->SetPosition(matrix.getTranslation());
    }
}
