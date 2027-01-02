// FLAGS: -O3 -fno-strict-aliasing

namespace glitch {

namespace core {

template<class T> class vector3d {
public:
    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}

    void set(T x, T y, T z)
    {
        X = x;
        Y = y;
        Z = z;
    }
    vector3d operator-(const vector3d &other) const;
    vector3d &normalize();
    T dotProduct(const vector3d &other) const { return X * other.X + Y * other.Y + Z * other.Z; }

    T X;
    T Y;
    T Z;
};

}

}

typedef glitch::core::vector3d<float> vector3df;

struct b2Vec2 {
    b2Vec2() {}
    b2Vec2(float x, float y) : x(x), y(y) {}

    float x;
    float y;
};

inline b2Vec2 operator+(const b2Vec2 &a, const b2Vec2 &b)
{
    return b2Vec2(a.x + b.x, a.y + b.y);
}

inline b2Vec2 operator-(const b2Vec2 &a, const b2Vec2 &b)
{
    return b2Vec2(a.x - b.x, a.y - b.y);
}

inline b2Vec2 operator*(float scale, const b2Vec2 &a)
{
    return b2Vec2(scale * a.x, scale * a.y);
}

struct b2Mat22 {
    b2Vec2 col1;
    b2Vec2 col2;
};

struct b2Transform {
    b2Vec2 position;
    b2Mat22 R;
};

inline b2Vec2 b2Mul(const b2Mat22 &matrix, const b2Vec2 &v)
{
    return b2Vec2(matrix.col1.x * v.x + matrix.col2.x * v.y, matrix.col1.y * v.x + matrix.col2.y * v.y);
}

inline b2Vec2 b2Mul(const b2Transform &transform, const b2Vec2 &v)
{
    return transform.position + b2Mul(transform.R, v);
}

// Box2D has a maximum fraction here; the game stores the heights of both ends instead. Names inferred.
struct b2RayCastInput {
    b2Vec2 p1;
    b2Vec2 p2;
    float z1;
    float z2;
};

class b2Shape {
public:
    enum Type { e_circle = 0 };

    virtual ~b2Shape();
    virtual b2Shape *Clone(void *allocator) const;
    virtual bool TestPoint(const b2Transform &transform, const b2Vec2 &point) const;

    Type type;
    float radius;
};

class b2CircleShape : public b2Shape {
public:
    b2Vec2 center;
    float bottom; // names of the two heights inferred
    float top;
};

class b2Body {
public:
    b2Vec2 GetZSpanFromPoint(b2Shape *shape, const b2Vec2 &point) const;
    const b2Transform &GetTransform() const { return transform; }
    void *GetUserData() const { return userData; }

private:
    unsigned char unknown_00[12];
    b2Transform transform;
    unsigned char unknown_24[128];
    void *userData;
};

struct b2Filter {
    unsigned short categoryBits;
    unsigned short maskBits;
    short groupIndex;
};

class b2Fixture {
public:
    b2Body *GetBody() const { return body; }
    b2Shape *GetShape() const { return shape; }
    const b2Filter &GetFilterData() const { return filter; }
    bool IsSensor() const { return sensor; }
    bool TestPoint(const b2Vec2 &point) const { return shape->TestPoint(body->GetTransform(), point); }

private:
    unsigned char unknown_00[32];
    b2Body *body;
    b2Shape *shape;
    unsigned char unknown_28[12];
    b2Filter filter;
    bool sensor;
};

struct ObjectInfo { // name and members inferred
    bool hasFlags(unsigned long long mask) const { return (flags & mask) != 0; }

    unsigned char unknown_00[24];
    unsigned long long flags;
    bool unknown_20;
};

class LevelObject {
public:
    virtual void slot_0();
    virtual void slot_4();
    virtual void slot_8();
    virtual void slot_c();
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
    virtual LevelObject *getVehicle(); // name inferred

    unsigned char unknown_04[72];
    ObjectInfo *info;
    unsigned char unknown_50[76];
    int unknown_9c;
};

// What a body's user data points at. Name and members inferred.
struct Box2DUserInfo {
    LevelObject *object;
    unsigned char unknown_04[12];
    short *kind;
};

class b2RayCastCallback {
public:
    virtual ~b2RayCastCallback() {}
    virtual float ReportFixture(b2Fixture *fixture, const b2Vec2 &point, const b2Vec2 &normal, float fraction,
                                const b2RayCastInput &input, int child) = 0;
};

class RayCastCallback : public b2RayCastCallback {
public:
    virtual ~RayCastCallback() {}
    virtual float ReportFixture(b2Fixture *fixture, const b2Vec2 &point, const b2Vec2 &normal, float fraction,
                                const b2RayCastInput &input, int child);

    // Names of both tests inferred.
    bool isInsideObject(const Box2DUserInfo *user) const
    {
        return unknown_14 && user && user->object && user->object->info->unknown_20 && user->object->unknown_9c;
    }
    bool isIgnoredKind(const Box2DUserInfo *user) const { return unknown_15 && user->kind && *user->kind == 2; }
    LevelObject *GetIgnored() const { return ignored; } // name inferred

private:
    LevelObject *ignored;
    b2Fixture *fixture;
    b2Vec2 normal;
    bool unknown_14;
    bool unknown_15;
    float startHeight;
    float endHeight;
    float fraction;
    int child;
};

// Keeps the closest fixture that the ray meets within its height span, or through the bottom or top of a circle.
float RayCastCallback::ReportFixture(b2Fixture *fixture, const b2Vec2 &point, const b2Vec2 &normal, float fraction,
                                     const b2RayCastInput &input, int child)
{
    const Box2DUserInfo *user = static_cast<Box2DUserInfo *>(fixture->GetBody()->GetUserData());
    if (user) {
        LevelObject *object = user->object;
        if (object == GetIgnored())
            return -1.0f;
        if (ignored->info->hasFlags(2) && object && object == ignored->getVehicle())
            return -1.0f;
    }
    if (isInsideObject(user))
        return -1.0f;
    if ((fixture->GetFilterData().categoryBits == 0 && fixture->GetFilterData().maskBits == 0)
        || (fixture->IsSensor() && user->object))
        return -1.0f;
    if (isIgnoredKind(user))
        return -1.0f;
    const b2Vec2 span = fixture->GetBody()->GetZSpanFromPoint(fixture->GetShape(), point);
    const float height = startHeight + (endHeight - startHeight) * fraction;
    if (span.x > height || span.y < height) {
        if (fixture->GetShape()->type != b2Shape::e_circle)
            return -1.0f;
        const b2CircleShape *circle = static_cast<const b2CircleShape *>(fixture->GetShape());
        const b2Vec2 center = b2Mul(fixture->GetBody()->GetTransform(), circle->center);
        const vector3df up(0.0f, 0.0f, 1.0f);
        vector3df high;
        vector3df low;
        vector3df plane(0.0f, 0.0f, 0.0f);
        if (input.z1 > input.z2) {
            high = vector3df(input.p1.x, input.p1.y, input.z1);
            low = vector3df(input.p2.x, input.p2.y, input.z2);
            plane.set(center.x, center.y, circle->top);
        } else {
            low = vector3df(input.p1.x, input.p1.y, input.z1);
            high = vector3df(input.p2.x, input.p2.y, input.z2);
            plane.set(center.x, center.y, circle->bottom);
        }
        const float slope = up.dotProduct((low - high).normalize());
        const float distance = up.dotProduct(high - plane);
        if (slope == 0.0f || distance == 0.0f)
            return -1.0f;
        fraction = distance / slope;
        if (!fixture->GetShape()->TestPoint(fixture->GetBody()->GetTransform(),
                                            input.p1 + fraction * (input.p2 - input.p1)))
            return -1.0f;
    }
    this->fixture = fixture;
    this->normal = normal;
    this->fraction = fraction;
    this->child = child;
    return fraction;
}
