// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Unfinished: Helicopter::handleRotorCollision, 1364 bytes as in retail. Only the numbers of three float registers
// differ (21 words): retail holds position.X, position.Y and blade.end.Z in s13, s12 and s11, this version in s11, s13
// and s12.
// Adapted from gangstar-mv-decomp src/game/vehicles/Helicopter.cpp. Rio has other member offsets, passes a fourth
// argument to applyDamage and keeps the kind of an object in a shared record. Members and virtual functions called
// unknown have no known meaning. The names of the other members are inferred from their use.
// Attempts in round 6: 2, searches of 35 and 10 forms of the sums, comparisons, references and planes, none better.
// The register allocator takes position.X before position.Y; retail must have taken them in the other order.
// Attempts in round 7: 2, searches of 41 forms (vectors by value, helpers for the sums, the constructor of the plane)
// and 48 forms (the sums, the dot product, the order of edges and planes). None changes the order. Here two products of
// the plane distances get s13 and s12 before position.X is allocated; retail must allocate X and Y before them, so X and
// Y probably had more conflicts there.
// Attempts in round 10: 2 and the usual flags, none better. 47 forms of the edges (operator+=, separate heights, a moved
// box) with "used" on the vector and plane helpers, and 45 of the plane constructor, the position and operator+.
// Attempts in round 12: 2, searches of 35 and 16 forms, none better. Planes built empty and then set, a shared normal, the
// two orders of the dot product and edges filled field by field; an inline helper for the whole test gives 39 words.
// Attempts in round 14: 2, none better. The ira dump shows that a product of the plane distance and blade.end.Z are
// coloured before position.X and position.Y. Loops that scale the block frequencies (10 forms, diagnosis only) and 33
// forms of the height tests, the box, the references and the plane do not change that.
// Round 16, 2 searches, none better: explicit instances of operator-, operator*, unary minus and getLength(), which
// change no word, and of operator+, which changes the size; a default constructor with "X = Y = Z = 0" (23 words); an
// explicit operator=; and three forms of the constructors of the plane and of the vector.
extern "C" float sqrtf(float value);

namespace glitch {
namespace core {
template<class T> class vector3d {
public:
    vector3d() : X(0.0f), Y(0.0f), Z(0.0f) {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}

    vector3d operator+(const vector3d& other) const { return vector3d(X + other.X, Y + other.Y, Z + other.Z); }
    vector3d operator-(const vector3d& other) const { return vector3d(X - other.X, Y - other.Y, Z - other.Z); }
    vector3d operator*(T factor) const { return vector3d(X * factor, Y * factor, Z * factor); }
    T dotProduct(const vector3d& other) const { return X * other.X + Y * other.Y + Z * other.Z; }
    T getLength() const { return sqrtf(X * X + Y * Y + Z * Z); }
    vector3d& normalize();

    T X;
    T Y;
    T Z;
};

template<class T> class line3d {
public:
    line3d(const vector3d<T>& start, const vector3d<T>& end) : start(start), end(end) {}

    vector3d<T> start;
    vector3d<T> end;
};

template<class T> class plane3d {
public:
    plane3d(const vector3d<T>& point, const vector3d<T>& normal) : Normal(normal) { recalculateD(point); }
    void recalculateD(const vector3d<T>& point) { D = -point.dotProduct(Normal); }
    bool getIntersectionWithLimitedLine(const vector3d<T>& linePoint1, const vector3d<T>& linePoint2,
                                        vector3d<T>& outIntersection) const;

    vector3d<T> Normal;
    T D;
};

template<class T> class aabbox3d {
public:
    bool intersectsWithSegment(const line3d<T>& line, T& outStart, T& outEnd) const
    {
        outStart = 0.0f;
        outEnd = 1.0f;
        return intersectsWithLine_impl_1d(MinEdge.X, MaxEdge.X, line.start.X, line.end.X, outStart, outEnd)
            && intersectsWithLine_impl_1d(MinEdge.Y, MaxEdge.Y, line.start.Y, line.end.Y, outStart, outEnd)
            && intersectsWithLine_impl_1d(MinEdge.Z, MaxEdge.Z, line.start.Z, line.end.Z, outStart, outEnd);
    }

    vector3d<T> MinEdge;
    vector3d<T> MaxEdge;

private:
    static bool intersectsWithLine_impl_1d(T minEdge, T maxEdge, T start, T end, T& outStart, T& outEnd);
};
}

namespace scene {
class ISceneNode {
public:
    core::vector3d<float> getAbsolutePosition() const;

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
    virtual const core::aabbox3d<float>& getBoundingBox() const;
    virtual void unknownSlot048();
    virtual void unknownSlot04c();
};
}
}

typedef glitch::core::vector3d<float> Vector3;

struct b2Vec2 {
    b2Vec2() {}
    b2Vec2(float x, float y) : x(x), y(y) {}

    float x;
    float y;
};

enum b2ShapeType { e_circleShape = 0, e_polygonShape = 1 };

class b2Shape {
public:
    virtual ~b2Shape();

    b2ShapeType m_type;
    float m_radius;
};

class b2CircleShape : public b2Shape {
};

class b2PolygonShape : public b2Shape {
public:
    b2Vec2 m_centroid;
    b2Vec2 m_vertices[12]; // The vertices and the normals; only the offsets are known.
    int m_vertexCount;
};

class LevelObject;

struct Box2DUserInfo {
    LevelObject* object;
};

class b2Body {
public:
    unsigned char unknown_00[164];
    Box2DUserInfo* userData;
};

// The kind of an object, which many objects share.
struct ObjectKind {
    unsigned char unknown_00[24];
    unsigned long long flags; // Bit 1 marks characters.
    bool isVehicle;
};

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
    virtual glitch::core::vector3d<float> GetPosition() const;
    virtual void unknownSlot070();
    virtual void unknownSlot074();
    virtual void unknownSlot078();
    virtual void unknownSlot07c();
    virtual void unknownSlot080();
    virtual void unknownSlot084();
    virtual void unknownSlot088();
    virtual b2Body* getBody() const;
    virtual void unknownSlot090();
    virtual void unknownSlot094();
    virtual void unknownSlot098();
    virtual void unknownSlot09c();
    virtual void unknownSlot0a0();
    virtual void unknownSlot0a4();
    virtual void unknownSlot0a8();
    virtual void unknownSlot0ac();
    virtual void unknownSlot0b0();
    virtual void unknownSlot0b4();
    virtual void unknownSlot0b8();
    virtual const glitch::core::aabbox3d<float>& getBoundingBox() const;
    virtual void unknownSlot0c0();
    virtual void unknownSlot0c4();
    virtual void unknownSlot0c8();
    virtual void unknownSlot0cc();
    virtual void applyDamage(int damage, int reason, LevelObject* attacker, int unknown);

    Vector3 GetUp() const;

    unsigned char unknown_004[72];
    ObjectKind* kind;
};

class Vehicle : public LevelObject {
public:
    glitch::scene::ISceneNode* getMesh() const;

protected:
    // The first passenger drives.
    LevelObject* getDriver() const { return passengerCount > 0 ? *passengers : 0; }

    unsigned char unknown_050[1920];
    int passengerCount;
    unsigned char unknown_7d4[8];
    LevelObject** passengers;
};

class Helicopter : public Vehicle {
public:
    void handleRotorCollision(LevelObject* object, b2Vec2 point, b2Shape* shape);

private:
    bool isPointInB2Poly(const b2Vec2* vertices, int count, const b2Vec2& point);

    unsigned char unknown_7e0[68];
    glitch::scene::ISceneNode* rotorNode;
    unsigned char unknown_828[16];
    int engineState; // 0 is off.
    unsigned char unknown_83c[128];
    float rotorRadius;
};

// Tests the rotor disc along the direction of a contact reported by the rotor sensor. The height of the contact comes
// from the plane of the up axis.
void Helicopter::handleRotorCollision(LevelObject* object, b2Vec2 point, b2Shape* shape)
{
    if (engineState == 0)
        return;
    const Vector3 rotor = rotorNode->getAbsolutePosition();
    Vector3 contact(point.x * 100.0f, point.y * 100.0f, 0.0f);
    const Vector3 up = GetUp();
    contact.Z = rotor.Z - ((contact.X - rotor.X) * up.X + (contact.Y - rotor.Y) * up.Y) / up.Z;
    Vector3 direction = contact - rotor;
    const float length = direction.getLength();
    if (rotorRadius < length)
        return;
    direction.normalize();
    glitch::core::line3d<float> blade(rotor, direction * rotorRadius + rotor);
    if (!object) {
        applyDamage(1, 4, 0, -1);
    } else {
        const Vector3 objectPosition = object->GetPosition();
        if (object->kind->flags & 2) {
            float start;
            float end;
            LevelObject* const target = object->getBody()->userData->object;
            if (target->getBoundingBox().intersectsWithSegment(blade, start, end))
                object->applyDamage(0, 11, getDriver(), -1);
        } else if (object->kind->isVehicle) {
            const glitch::core::aabbox3d<float> box = static_cast<Vehicle*>(object)->getMesh()->getBoundingBox();
            const Vector3 position = object->GetPosition();
            const Vector3 maxEdge = box.MaxEdge + position;
            const Vector3 minEdge = box.MinEdge + position;
            bool hit;
            if ((blade.start.Z > maxEdge.Z && blade.end.Z > maxEdge.Z)
                || (blade.start.Z < minEdge.Z && blade.end.Z < minEdge.Z)) {
                hit = false;
            } else if (blade.start.Z < maxEdge.Z && blade.end.Z < maxEdge.Z
                && blade.start.Z > minEdge.Z && blade.end.Z > minEdge.Z) {
                hit = true;
            } else {
                hit = false;
                const glitch::core::plane3d<float> bottom(minEdge, Vector3(0.0f, 0.0f, 1.0f));
                const glitch::core::plane3d<float> top(maxEdge, Vector3(0.0f, 0.0f, 1.0f));
                Vector3 crossing;
                switch (shape->m_type) {
                case e_circleShape:
                    if (top.getIntersectionWithLimitedLine(blade.start, blade.end, crossing)) {
                        const Vector3 hitPoint(crossing);
                        const Vector3 centre(rotor);
                        const float x = hitPoint.X - centre.X;
                        const float y = hitPoint.Y - centre.Y;
                        const float radius = static_cast<b2CircleShape*>(shape)->m_radius * 100.0f;
                        if (radius * radius > x * x + y * y)
                            hit = true;
                    } else if (bottom.getIntersectionWithLimitedLine(blade.start, blade.end, crossing)) {
                        const Vector3 hitPoint(crossing);
                        const Vector3 centre(rotor);
                        const float x = hitPoint.X - centre.X;
                        const float y = hitPoint.Y - centre.Y;
                        const float radius = static_cast<b2CircleShape*>(shape)->m_radius * 100.0f;
                        if (radius * radius > x * x + y * y)
                            hit = true;
                    }
                    break;
                case e_polygonShape: {
                    b2PolygonShape* polygon = static_cast<b2PolygonShape*>(shape);
                    if (top.getIntersectionWithLimitedLine(blade.start, blade.end, crossing)) {
                        if (isPointInB2Poly(polygon->m_vertices, polygon->m_vertexCount,
                                b2Vec2(crossing.X / 100.0f, crossing.Y / 100.0f)))
                            hit = true;
                    } else if (bottom.getIntersectionWithLimitedLine(blade.start, blade.end, crossing)) {
                        if (isPointInB2Poly(polygon->m_vertices, polygon->m_vertexCount,
                                b2Vec2(crossing.X / 100.0f, crossing.Y / 100.0f)))
                            hit = true;
                    }
                    break;
                }
                default:
                    break;
                }
            }
            if (hit) {
                applyDamage(1, 4, 0, -1);
                object->applyDamage(1, 4, getDriver(), -1);
            }
        }
    }
}
