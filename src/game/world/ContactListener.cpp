// FLAGS: -O3 -fno-strict-aliasing -fsigned-char

void operator delete(void *memory) throw();

struct b2Vec2 {
    b2Vec2() {}
    b2Vec2(float x, float y) : x(x), y(y) {}
    b2Vec2 operator-() const { return b2Vec2(-x, -y); }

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

inline b2Vec2 b2Cross(float s, const b2Vec2 &a)
{
    return b2Vec2(-s * a.y, s * a.x);
}

struct b2Transform {
    b2Vec2 position;
    float rotation[4];
};

// Partial layouts of the Box2D classes; only the members used here have names.
class b2Shape {
public:
    virtual ~b2Shape();

    int type;
    float radius;
};

class b2Body {
public:
    const b2Transform &GetTransform() const { return transform; }
    b2Vec2 GetLinearVelocityFromWorldPoint(const b2Vec2 &point) const
    {
        return linearVelocity + b2Cross(angularVelocity, point - center);
    }

private:
    int unknown_00[3];
    b2Transform transform;
    unsigned char unknown_24[32];
    b2Vec2 center;
    int unknown_4c[2];
    b2Vec2 linearVelocity;
    float angularVelocity;
};

class b2Fixture {
public:
    b2Body *GetBody() const { return body; }
    const b2Shape *GetShape() const { return shape; }

private:
    unsigned char unknown_00[32];
    b2Body *body;
    b2Shape *shape;
};

struct b2Manifold {
    int unknown_00;
};
struct b2ContactImpulse;

struct b2WorldManifold {
    void Initialize(const b2Manifold *manifold, const b2Transform &transformA, float radiusA,
                    const b2Transform &transformB, float radiusB);

    b2Vec2 normal;
    b2Vec2 points[2];
};

class b2Contact {
public:
    b2Fixture *GetFixtureA() const { return fixtureA; }
    b2Fixture *GetFixtureB() const { return fixtureB; }
    void GetWorldManifold(b2WorldManifold *worldManifold) const
    {
        const b2Body *bodyA = fixtureA->GetBody();
        const b2Body *bodyB = fixtureB->GetBody();
        const b2Shape *shapeA = fixtureA->GetShape();
        const b2Shape *shapeB = fixtureB->GetShape();
        worldManifold->Initialize(&manifold, bodyA->GetTransform(), shapeA->radius, bodyB->GetTransform(),
                                  shapeB->radius);
    }

private:
    unsigned char unknown_00[48];
    b2Fixture *fixtureA;
    b2Fixture *fixtureB;
    b2Manifold manifold;
};

class ContactListener {
public:
    virtual ~ContactListener() {}
    virtual void BeginContact(b2Contact *contact);
    virtual void PersistContact(b2Contact *contact);
    virtual void EndContact(b2Contact *contact);
    virtual void PreSolve(b2Contact *contact, const b2Manifold *oldManifold);
    virtual void PostSolve(b2Contact *contact, const b2ContactImpulse *impulse);

    bool ProcessBeginContact(b2Fixture *fixture, b2Fixture *other, b2Vec2 &point, b2Vec2 &normal, b2Vec2 &velocity);
};

// Handles the contact from the side of the first fixture, or else from the side of the second one.
void ContactListener::BeginContact(b2Contact *contact)
{
    b2WorldManifold worldManifold;
    contact->GetWorldManifold(&worldManifold);
    b2Vec2 oppositeNormal = -worldManifold.normal;
    b2Fixture *fixtureA = contact->GetFixtureA();
    b2Fixture *fixtureB = contact->GetFixtureB();
    b2Vec2 velocityA = fixtureA->GetBody()->GetLinearVelocityFromWorldPoint(worldManifold.points[0]);
    b2Vec2 velocityB = fixtureB->GetBody()->GetLinearVelocityFromWorldPoint(worldManifold.points[0]);
    b2Vec2 velocity = velocityB - velocityA;
    if (!ProcessBeginContact(fixtureA, fixtureB, worldManifold.points[0], worldManifold.normal, velocity))
        ProcessBeginContact(contact->GetFixtureB(), contact->GetFixtureA(), worldManifold.points[0], oppositeNormal, velocity);
}
