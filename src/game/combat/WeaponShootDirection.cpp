// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Weapon::getWeaponShootDirection, apart from Weapon.cpp because retail calls the asserting access to a scene node here
// instead of expanding it.
namespace boost {
template <class T> class intrusive_ptr {
public:
    T *get() const { return px; }
    T *operator->() const;

private:
    T *px;
};
}

namespace glitch {
namespace core {
template <class T> class vector3d {
public:
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d &other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d operator-() const { return vector3d(-X, -Y, -Z); }

    T X;
    T Y;
    T Z;
};

template <class T> class CMatrix4 {
public:
    const T &operator[](unsigned int index) const { return elements[index]; }

private:
    T elements[16];
    bool definitelyIdentityMatrix;
};
}

namespace scene {
class ISceneNode {
public:
    virtual void unknownSlot000();
    virtual void unknownSlot004();
    virtual void unknownSlot008();
    virtual void unknownSlot00c();
    virtual void unknownSlot010();
    virtual void unknownSlot014();
    virtual void unknownSlot018();
    virtual void unknownSlot01c();
    virtual void unknownSlot020();
    virtual void unknownSlot024();
    virtual void unknownSlot028();
    virtual void unknownSlot02c();
    virtual void unknownSlot030();
    virtual void unknownSlot034();
    virtual void unknownSlot038();
    virtual void unknownSlot03c();
    virtual void unknownSlot040();
    virtual void unknownSlot044();
    virtual void unknownSlot048();
    virtual void unknownSlot04c();
    virtual const core::CMatrix4<float> &getAbsoluteTransformation() const;
};
}
}

typedef glitch::core::vector3d<float> Vector3;

class LevelObject {
public:
    virtual void unknownSlot000();
    virtual void unknownSlot004();
    virtual void unknownSlot008();
    virtual void unknownSlot00c();
    virtual void unknownSlot010();
    virtual void unknownSlot014();
    virtual void unknownSlot018();
    virtual void unknownSlot01c();
    virtual void unknownSlot020();
    virtual void unknownSlot024();
    virtual void unknownSlot028();
    virtual void unknownSlot02c();
    virtual void unknownSlot030();
    virtual void unknownSlot034();
    virtual void unknownSlot038();
    virtual void unknownSlot03c();
    virtual void unknownSlot040();
    virtual void unknownSlot044();
    virtual void unknownSlot048();
    virtual void unknownSlot04c();
    virtual void unknownSlot050();
    virtual void unknownSlot054();
    virtual void unknownSlot058();
    virtual void unknownSlot05c();
    virtual void unknownSlot060();
    virtual void unknownSlot064();
    virtual void unknownSlot068();
    virtual void unknownSlot06c();
    virtual void unknownSlot070();
    virtual void unknownSlot074();
    virtual Vector3 GetFront() const;

    unsigned char unknown_004[356];
};

class Weapon : public LevelObject {
public:
    int getWeaponType() const;
    Vector3 getWeaponShootDirection() const;

private:
    static Vector3 getFrontOf(const glitch::scene::ISceneNode *node)
    {
        const glitch::core::CMatrix4<float> &matrix = node->getAbsoluteTransformation();
        return -Vector3(matrix[4], matrix[5], matrix[6]);
    }

    boost::intrusive_ptr<glitch::scene::ISceneNode> flashNode;
    unsigned char unknown_16c[4];
    boost::intrusive_ptr<glitch::scene::ISceneNode> unknown_170;
    boost::intrusive_ptr<glitch::scene::ISceneNode> shootStartNode;
};

Vector3 Weapon::getWeaponShootDirection() const
{
    if (shootStartNode.get())
        return getFrontOf(shootStartNode.get());
    if (getWeaponType() == 35)
        return getFrontOf(unknown_170.operator->());
    if (flashNode.get())
        return getFrontOf(flashNode.get());
    return GetFront();
}
