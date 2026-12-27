// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Kept apart from ParentMarker.cpp because the shared LevelObject.h does not declare
// the quaternion product. Partial layouts; member names are inferred.

namespace glitch {
namespace core {

template <typename T>
class vector3d {
public:
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d<T> &other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d<T> &operator=(const vector3d<T> &other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }
    vector3d<T> operator-(const vector3d<T> &other) const
    {
        vector3d<T> result(*this);
        result.X -= other.X;
        result.Y -= other.Y;
        result.Z -= other.Z;
        return result;
    }

    T X;
    T Y;
    T Z;
};

class quaternion {
public:
    quaternion() : X(0), Y(0), Z(0), W(1) {}
    quaternion &operator=(const quaternion &other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        W = other.W;
        return *this;
    }
    quaternion operator*(const quaternion &other) const;
    void makeInverse()
    {
        X = -X;
        Y = -Y;
        Z = -Z;
    }

    float X;
    float Y;
    float Z;
    float W;
};

}
}

// Only the position of the two getters in the virtual table is used.
class LevelObject {
public:
    virtual void unknown_slot_00();
    virtual void unknown_slot_04();
    virtual void unknown_slot_08();
    virtual void unknown_slot_0c();
    virtual void unknown_slot_10();
    virtual void unknown_slot_14();
    virtual void unknown_slot_18();
    virtual void unknown_slot_1c();
    virtual void unknown_slot_20();
    virtual void unknown_slot_24();
    virtual void unknown_slot_28();
    virtual void unknown_slot_2c();
    virtual void unknown_slot_30();
    virtual void unknown_slot_34();
    virtual void unknown_slot_38();
    virtual void unknown_slot_3c();
    virtual void unknown_slot_40();
    virtual void unknown_slot_44();
    virtual void unknown_slot_48();
    virtual void unknown_slot_4c();
    virtual void unknown_slot_50();
    virtual void unknown_slot_54();
    virtual void unknown_slot_58();
    virtual void unknown_slot_5c();
    virtual void unknown_slot_60();
    virtual void unknown_slot_64();
    virtual void unknown_slot_68();
    virtual glitch::core::vector3d<float> GetPosition() const;
    virtual const glitch::core::quaternion &GetRotation() const;
};

class ParentMarker {
public:
    // The place of a child as seen from the marker.
    struct ChildrenInfo {
        ChildrenInfo(LevelObject *child, LevelObject *parent);

        LevelObject *object;
        glitch::core::vector3d<float> offset;
        glitch::core::quaternion rotation;
    };
};

ParentMarker::ChildrenInfo::ChildrenInfo(LevelObject *child, LevelObject *parent) : object(child)
{
    offset = object->GetPosition() - parent->GetPosition();
    glitch::core::quaternion inverse = parent->GetRotation();
    inverse.makeInverse();
    rotation = inverse * child->GetRotation();
}
