// FLAGS: -O3 -fno-strict-aliasing -fsigned-char

// The physics body of a train car. It needs vector, quaternion and Box2D declarations that the shared GameObject.h
// does not have, so this file has its own partial layouts. Virtual functions named slot_ have no confirmed use here.

#include <stddef.h>

extern "C" float sinf(float);
extern "C" float cosf(float);
extern "C" float sqrtf(float);
extern "C" double atan2(double y, double x);
extern "C" void __assert2(const char *file, int line, const char *function, const char *condition);

void *CustomAlloc(size_t size, const char *file, int line, int category);

inline void *operator new(size_t size, const char *file, int line, int category)
{
    return CustomAlloc(size, file, line, category);
}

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
    typedef T *intrusive_ptr::*unspecified_bool_type;
    operator unspecified_bool_type() const { return px == 0 ? 0 : &intrusive_ptr::px; }
    T *get() const { return px; }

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
    vector3d<T> &operator-=(const vector3d<T> &other)
    {
        X -= other.X;
        Y -= other.Y;
        Z -= other.Z;
        return *this;
    }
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
class CMatrix4 {
public:
    T operator[](int index) const { return M[index]; }

private:
    T M[16];
};

template <typename T>
class aabbox3d {
public:
    vector3d<T> MinEdge;
    vector3d<T> MaxEdge;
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
    virtual const core::aabbox3d<float> &getBoundingBox() const; // Name inferred: the box before the transformation.
    virtual void slot_48();
    virtual void slot_4c();
    virtual const core::CMatrix4<float> &getAbsoluteTransformation() const;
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

struct b2Vec2 {
    b2Vec2() {}
    b2Vec2(float x, float y) : x(x), y(y) {}
    void Set(float newX, float newY)
    {
        x = newX;
        y = newY;
    }

    float x;
    float y;
};

struct b2BodyDef;
class b2Fixture;
struct b2FixtureDef;
struct Box2DUserInfo;

struct b2MassData {
    float mass;
    b2Vec2 center;
    float I;
};

class b2Body {
public:
    b2Fixture *CreateFixture(const b2FixtureDef *definition);
    void ResetMassData();
    void SetMassData(const b2MassData *data);
    void SetTransform(const b2Vec2 &position, float angle);
    void SetTransformZ(float z, const float *axis); // Added to Box2D by the game.
    void SetUserData(Box2DUserInfo *data) { userData = data; }
    float GetAngle() const { return angle; }

private:
    unsigned char unknown_00[80];
    float angle;
    unsigned char unknown_54[80];
    Box2DUserInfo *userData;
};

// Partial layout; TrainCar.h has the whole class.
class TrainCar {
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
    virtual vector3df GetPosition() const;
    virtual void createBody();
    virtual void updatePostPhysics(const glitch::core::line3d<float> &track, const vector3df &position);

private:
    unsigned char unknown_04[0x20];
    boost::intrusive_ptr<glitch::scene::ISceneNode> sceneNode; // 0x24
    unsigned char unknown_28[0x88];
    b2Body *body; // 0xb0
    unsigned char unknown_b4[0x54];
    b2MassData massData; // 0x108
    float length;
    float width;
    float height;
    int unknown_124[2];
    float heading; // Degrees; 0x12c.
};

struct Box2DUserInfo {
    Box2DUserInfo(TrainCar *object) : object(object), minimumHeight(0.0f), maximumHeight(0.0f), unknown_0c(0), unknown_10(0) {}

    TrainCar *object;
    float minimumHeight;
    float maximumHeight;
    int unknown_0c;
    int unknown_10;
};

struct b2BodyDef {
    b2BodyDef()
    {
        userData = 0;
        position.Set(0.0f, 0.0f);
        angle = 0.0f;
        linearVelocity.Set(0.0f, 0.0f);
        angularVelocity = 0.0f;
        linearDamping = 0.0f;
        angularDamping = 0.0f;
        allowSleep = true;
        awake = true;
        fixedRotation = false;
        bullet = false;
        type = 0;
        active = true;
        inertiaScale = 1.0f;
        heights.Set(0.0f, 0.0f);
    }

    int type;
    b2Vec2 position;
    float angle;
    b2Vec2 linearVelocity;
    float angularVelocity;
    float linearDamping;
    float angularDamping;
    bool allowSleep;
    bool awake;
    bool fixedRotation;
    bool bullet;
    bool active;
    void *userData;
    float inertiaScale;
    b2Vec2 heights; // Added by the game: the lower and the upper end.
};

class b2Shape {
public:
    b2Shape() { m_type = -1; }
    virtual ~b2Shape() {}

    int m_type;
    float m_radius;
};

class b2PolygonShape : public b2Shape {
public:
    enum { MAXIMUM_VERTICES = 6 };

    b2PolygonShape()
    {
        m_type = 1;
        m_radius = 0.01f;
        m_vertexCount = 0;
        m_centroid.Set(0.0f, 0.0f);
    }
    virtual ~b2PolygonShape() {}
    virtual b2Shape *Clone() const;
    void Set(const b2Vec2 *vertices, int count, const float *heights);

    b2Vec2 m_centroid;
    b2Vec2 m_vertices[MAXIMUM_VERTICES];
    b2Vec2 m_normals[MAXIMUM_VERTICES];
    int m_vertexCount;
};

class b2CircleShape : public b2Shape {
public:
    b2CircleShape()
    {
        m_type = 0;
        m_radius = 0.0f;
        m_p.Set(0.0f, 0.0f);
    }
    virtual ~b2CircleShape() {}
    virtual b2Shape *Clone() const;

    b2Vec2 m_p;
    float minimumHeight; // Added by the game.
    float maximumHeight;
};

struct b2Filter {
    unsigned short categoryBits;
    unsigned short maskBits;
    short groupIndex;
};

struct b2FixtureDef {
    b2FixtureDef()
    {
        shape = 0;
        userData = 0;
        friction = 0.2f;
        restitution = 0.0f;
        density = 0.0f;
        filter.categoryBits = 1;
        filter.maskBits = 0xffff;
        filter.groupIndex = 0;
        isSensor = false;
    }
    virtual ~b2FixtureDef() {}

    const b2Shape *shape;
    void *userData;
    float friction;
    float restitution;
    float density;
    bool isSensor;
    b2Filter filter;
};

class b2World {
public:
    b2Body *CreateBody(const b2BodyDef *definition);
};

class PhysicAttributes {
public:
    static b2World *s_world;
};

// Not matching: four instructions in another order at +0x268. Retail stores the y values of the four corners before it
// computes the length and stores the width. The place and the order of these statements, the form of the corners and
// of the heights, and eight flags were tried; the scheduler's choice does not depend on them. The pointer class
// needs a member pointer as its boolean conversion: with operator bool the assertion blocks come out in another order.
// NONMATCHING: 1632 bytes as in retail, 19 of 408 words differ.
// - The four blocks that report an empty sceneNode stand in the reverse order. Retail has updateAbsolutePosition,
//   setRotation, getAbsoluteTransformation, getBoundingBox.
// - The width is stored before the y members of the vertices; retail stores it after them.
// Tried: 24 orders of the vertices and of front and back, 60 places for the three dimensions, a vector for the extent,
// other forms of the sceneNode test, an explicit instantiation of operator-> and ten compiler flags.
// The body is a box with a half circle at each end.
void TrainCar::createBody()
{
    b2World *const world = PhysicAttributes::s_world;
    if (sceneNode) {
        sceneNode->setPosition(vector3df(0.0f, 0.0f, 0.0f));
        sceneNode->setRotation(glitch::core::quaternion());
        sceneNode->updateAbsolutePosition(false);
    }
    glitch::core::aabbox3d<float> box = sceneNode->getBoundingBox();
    box.MaxEdge -= GetPosition();
    box.MinEdge -= GetPosition();
    const float radius = box.MaxEdge.X / 100.0f;
    const float bottom = box.MinEdge.Z / 100.0f;
    const float top = box.MaxEdge.Z / 100.0f;

    b2BodyDef definition;
    definition.type = 1;
    definition.heights.Set(bottom, top);
    body = world->CreateBody(&definition);
    body->SetUserData(0);
    height = box.MaxEdge.Z - box.MinEdge.Z;
    width = box.MaxEdge.X - box.MinEdge.X;
    length = box.MaxEdge.Y - box.MinEdge.Y;

    b2FixtureDef boxFixture;
    b2PolygonShape boxShape;
    float back = box.MinEdge.Y / 100.0f;
    float front = box.MaxEdge.Y / 100.0f;
    back = radius + back;
    front = front - radius;
    b2Vec2 vertices[4];
    vertices[0].Set(-radius, back);
    vertices[1].Set(radius, back);
    vertices[2].Set(radius, front);
    vertices[3].Set(-radius, front);
    float heights[8] = {top, top, top, top, bottom, bottom, bottom, bottom};
    boxShape.Set(vertices, 4, heights);
    boxFixture.shape = &boxShape;
    boxFixture.density = 1.0f;
    boxFixture.restitution = 0.0f;
    boxFixture.filter.categoryBits = 8;
    boxFixture.filter.maskBits = 0xffff;
    boxFixture.filter.groupIndex = 0;

    b2FixtureDef frontFixture;
    b2CircleShape frontShape;
    frontFixture.density = 1.0f;
    frontFixture.restitution = 0.0f;
    frontFixture.filter = boxFixture.filter;
    frontShape.m_radius = radius;
    frontShape.m_p.Set(0.0f, front);
    frontShape.minimumHeight = bottom;
    frontShape.maximumHeight = top;
    frontFixture.shape = &frontShape;

    b2FixtureDef backFixture;
    b2CircleShape backShape;
    backFixture.density = 1.0f;
    backFixture.restitution = 0.0f;
    backFixture.filter = boxFixture.filter;
    backShape.m_radius = radius;
    backShape.m_p.Set(0.0f, back);
    backShape.minimumHeight = bottom;
    backShape.maximumHeight = top;
    backFixture.shape = &backShape;

    body->CreateFixture(&frontFixture);
    body->CreateFixture(&backFixture);
    {
        b2Body *const currentBody = body;
        const float height = GetPosition().Z / 100.0f;
        const glitch::core::CMatrix4<float> &transformation = sceneNode->getAbsoluteTransformation();
        const vector3df axis(transformation[8], transformation[9], transformation[10]);
        currentBody->SetTransformZ(height, &axis.X);
    }
    b2Body *const currentBody = body;
    const float x = GetPosition().X / 100.0f;
    const float y = GetPosition().Y / 100.0f;
    currentBody->SetTransform(b2Vec2(x, y), heading * 0.0174532924f);
    body->CreateFixture(&boxFixture);
    body->ResetMassData();
    massData.mass = 10000.0f;
    massData.center.Set(0.0f, 0.0f);
    float bodyLength = front - back;
    const float diameter = radius * 2.0f;
    bodyLength = diameter + bodyLength;
    massData.I = (diameter * radius * 2.0f + bodyLength * bodyLength) * massData.mass / 12.0f;
    body->SetMassData(&massData);
    body->SetUserData(new ("e:\\HRP\\GangstarRio\\project_vs2008/../sources/Game/Gangstar/GameObject/Train.cpp", 276, 1)
                          Box2DUserInfo(this));
}
