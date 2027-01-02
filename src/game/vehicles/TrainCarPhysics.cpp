// FLAGS: -O3 -fno-strict-aliasing -fsigned-char

// The placement of a train car after the physics step. It needs vector and quaternion functions that the shared
// GameObject.h does not have, so this file has its own partial layouts. Virtual functions named slot_ have no confirmed use here. Those of
// TrainCar have retail names and parameters; their return types are inferred.

extern "C" float sinf(float);
extern "C" float cosf(float);
extern "C" float sqrtf(float);
extern "C" double atan2(double y, double x);
extern "C" void __assert2(const char *file, int line, const char *function, const char *condition);

namespace boost {

template <typename T>
class intrusive_ptr {
public:
    T *operator->() const
    {
        if (!px)
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__, "px != 0");
        return px;
    }
    operator bool() const { return px != 0; }

private:
    T *px;
};

} // namespace boost

namespace glitch {
namespace core {

template <typename T>
class vector3d {
public:
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d<T> &other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d<T> operator-(const vector3d<T> &other) const { return vector3d<T>(X - other.X, Y - other.Y, Z - other.Z); }
    T dotProduct(const vector3d<T> &other) const { return X * other.X + Y * other.Y + Z * other.Z; }
    vector3d<T> crossProduct(const vector3d<T> &other) const
    {
        return vector3d<T>(Y * other.Z - Z * other.Y, Z * other.X - X * other.Z, X * other.Y - Y * other.X);
    }
    vector3d<T> &normalize();

    T X;
    T Y;
    T Z;
};

class quaternion {
public:
    quaternion() : X(0.0f), Y(0.0f), Z(0.0f), W(1.0f) {}
    quaternion operator*(const quaternion &other) const;
    quaternion &operator=(const quaternion &other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        W = other.W;
        return *this;
    }
    quaternion &fromAngleAxis(float angle, const vector3d<float> &axis)
    {
        const float half = angle * 0.5f;
        const float s = sinf(half);
        return set(axis.X * s, axis.Y * s, axis.Z * s, cosf(half));
    }
    quaternion &set(float x, float y, float z, float w)
    {
        X = x;
        Y = y;
        Z = z;
        W = w;
        return *this;
    }

    float X;
    float Y;
    float Z;
    float W;
};

template <typename T>
class line3d {
public:
    vector3d<T> getVector() const { return end - start; }

    vector3d<T> start;
    vector3d<T> end;
};

} // namespace core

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
    virtual void setRotation(const core::quaternion &rotation);
    virtual void slot_a4();
    virtual void setPosition(const core::vector3d<float> &position);

    void updateAbsolutePosition(bool recursive);
};

} // namespace scene
} // namespace glitch

typedef glitch::core::vector3d<float> vector3df;

class b2Body {
public:
    void SetTransformZ(float z, const float *axis); // Added to Box2D by the game.
    float GetAngle() const { return angle; }

private:
    unsigned char unknown_00[80];
    float angle;
};

class LevelObject;
class Rtti;
typedef void (*SceneNodeCleanup)(int, glitch::scene::ISceneNode *, int, void **);

// Partial layout; TrainCar.h has the whole class.
class TrainCar {
public:
    virtual const Rtti *GetRtti() const;
    virtual glitch::scene::ISceneNode *grabSceneNode(int, void ***, bool);
    virtual void dropSceneNode();
    virtual SceneNodeCleanup setupSceneNode(int, glitch::scene::ISceneNode *, int, void **);
    virtual void enable();
    virtual void disable();
    virtual ~TrainCar();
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
    virtual glitch::core::vector3d<float> GetPosition() const;
    virtual const glitch::core::quaternion &GetRotation() const;
    virtual void updatePostPhysics(const glitch::core::line3d<float> &track, const vector3df &position);

private:
    unsigned char unknown_04[0x20];
    boost::intrusive_ptr<glitch::scene::ISceneNode> sceneNode; // 0x24
    unsigned char unknown_28[0x88];
    b2Body *body; // 0xb0
};

// Copy of vector3d::normalize that retail has in line here.
static inline vector3df &normalizeInline(vector3df &v)
{
    float length = v.X * v.X + v.Y * v.Y + v.Z * v.Z;
    if (length != 0.0f) {
        length = 1.0f / sqrtf(length);
        v.X *= length;
        v.Y *= length;
        v.Z *= length;
    }
    return v;
}

// Places the car on the track: heading from the body, pitch from the slope of the track.
void TrainCar::updatePostPhysics(const glitch::core::line3d<float> &track, const vector3df &position)
{
    vector3df direction = track.getVector();
    normalizeInline(direction);
    const float angle = body->GetAngle();
    if (sceneNode) {
        sceneNode->setPosition(position);
        sceneNode->updateAbsolutePosition(false);
        const float axis[3] = {0.0f, 0.0f, 1.0f};
        body->SetTransformZ(position.Z / 100.0f, axis);
        glitch::core::quaternion rotation;
        glitch::core::quaternion pitch;
        glitch::core::quaternion yaw;
        yaw.fromAngleAxis(angle, vector3df(0.0f, 0.0f, 1.0f));
        const vector3df right = direction.crossProduct(vector3df(0.0f, 0.0f, 1.0f)).normalize();
        vector3df flat(direction.X, direction.Y, 0.0f);
        flat.normalize();
        const float slope = atan2(direction.Z, direction.dotProduct(flat));
        pitch.fromAngleAxis(slope, right);
        rotation = pitch * yaw;
        sceneNode->setRotation(rotation);
    }
}
