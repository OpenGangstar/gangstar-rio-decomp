// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// GS3DStuff::drawShape, after gangstar-mv-decomp, src/game/rendering/GS3DStuff.cpp. In Rio the shapes of the physics
// world have heights, so this version outlines volumes. The class views are partial; member names follow Box2D where
// it has the member and are inferred elsewhere.
// NONMATCHING: the size is right (1896 bytes) and 4 of 474 words differ, at +0x74c to +0x75c. For the end point of the
// last line, retail subtracts in place (fsubs s21, s21, s14 and fsubs s19, s19, s15), this version writes the result to
// s14 and s15, as if the side were still needed later in retail. Subtracting from both vertices and comparing with count - 1
// made -fno-tree-ccp unnecessary. Tried for the last four words: subtraction with b2Vec2 operators, in place, through
// named end points or a negated side; other constructions of the side and the centres; accessors for the shape,
// the body and the count; sweeps of all optimisation and register allocation flags.
// Cause, from -fdump-rtl-ira: the result has copies of equal weight to both operands that end at the subtraction, the
// vertex in s21 and s19 and the side in s14 and s15. The allocator colors the side before the result, so the result
// takes the registers of the side. In retail the side did not end there or was colored after the result. Round 8 tried
// six more forms: a loop over both ends and operator-= that returns a reference (4 words), the vertices in reverse order
// (1908 bytes), and named and plain end points (6 words).
// Round 11 (33 more forms, still 4 words): the allocator colors by the number of references. The side has three (the load
// and two uses) and the result two, so the side comes first. Retail needs a result with at least as many as the side.
// Round 12 (2 attempts, 86 scripted forms) did not improve it: a point with a height made from a b2Vec2 by a function or a
// constructor, expanded early or late, for the last line or for all lines; the last subtraction by component, as a sum,
// through a reference, a pointer, a copy of the side or a loop; b2Vec2 with its own copy members.
// Round 13 (1 attempt, 14 forms) did not improve it: separate end points, the heights before or between the two
// subtractions, a negated side, and the first line in place too.
// Round 14 (1 attempt, 14 forms) did not improve it: helpers that take the vertices or the side by value, a copied
// side, a loop over pointers and subtraction by component. In one file with the other functions of the class, and with
// the flags -finline-limit=300 -fno-unit-at-a-time, the same four words differ: the neighbours have no influence here.
// Round 15 (1 attempt, 92 forms) did not improve it: a later expansion ("used") of each helper and of each pair of helpers
// (b2Mul, the vector constructor, set, and the constructors and operators of b2Vec2), with the subtraction in place
// (always 4 words) and with named end points (always 6 words).
// Round 17 (2 attempts, 64 forms) did not improve it: named end points in both orders and by component, one vertex in place
// and the other not (9 words or more), and functions for one line or for both lines of a side, with the vertices by
// reference, by value or as a pointer (12 words or more). The size stays right in most of them.
// Round 23 (w08, 2 attempts, 16 forms) did not improve it. Still 4 words: one operand, the subtraction or the height
// of the last end point through a scalar helper, and the side assigned to itself. 6 words: the difference as an
// argument, by value or by reference, set() on named end points, and a reference to the side. 1908 bytes: the second
// vertex subtracted first. Writing to the side after the last subtraction makes it 8 to 32 bytes longer.
// Round 24 (w06, 4 attempts, 64 forms) did not improve it. The side and the result are one register class with copies of
// equal weight, and the side is colored first because it has three references and the result two. Still 4 words: references
// to the vertices, a loop or a copy of the side for the subtraction, the subtraction by component in the order of the
// vertices. 6 words: both differences as arguments. 1,892 bytes: named copies of the vertices. 1,876 bytes: do loop over the
// two vertices. 37 words: multiplication of a whole vector. 8 words or 1,904 to 1,912 bytes: other orders of the components.
// Round 34 (w03, 2 attempts, 52 forms) did not improve it. The sums by which the allocator orders the values (build/shared/colour.py) are
// 150 for each component of the side (the load and two uses) and 100 for each result (one definition, one use), all in one block. No
// percentage changes that order; retail needs a third reference of the result, one less of the side, or one variable for vertex and result.
// Vectors named after the second vertex, the first or both, declared at eight places: 4 words for one, 6 for both, 1,892 bytes if the
// second is read before the first circle. Named components with -= in both orders, and a late operator-= on named vectors: 4 to 10 words.
// GCC gives the result a temporary of its own each time, because the named value is replaced by the temporary it was copied from.
namespace glitch {
namespace core {
template <class T>
class vector3d {
public:
    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}

    void set(T x, T y, T z)
    {
        X = x;
        Y = y;
        Z = z;
    }

    T X, Y, Z;
};
}

namespace video {
class SColor {
public:
    SColor(unsigned int alpha, unsigned int red, unsigned int green, unsigned int blue)
    {
        r = red;
        g = green;
        b = blue;
        a = alpha;
    }

    union {
        struct {
            unsigned char r, g, b, a;
        };
        unsigned int value;
    };
};

class IVideoDriver;
}
}

typedef glitch::core::vector3d<float> vector3df;
using glitch::video::SColor;

glitch::video::IVideoDriver *GetVideoDriver();

struct b2Vec2 {
    b2Vec2() {}
    b2Vec2(float x, float y) : x(x), y(y) {}
    float Normalize();
    void operator-=(const b2Vec2 &v)
    {
        x -= v.x;
        y -= v.y;
    }
    void operator*=(float factor)
    {
        x *= factor;
        y *= factor;
    }

    float x, y;
};

inline b2Vec2 operator+(const b2Vec2 &a, const b2Vec2 &b) { return b2Vec2(a.x + b.x, a.y + b.y); }
inline b2Vec2 operator-(const b2Vec2 &a, const b2Vec2 &b) { return b2Vec2(a.x - b.x, a.y - b.y); }

struct b2Mat22 {
    b2Vec2 col1, col2;
};

struct b2Transform {
    b2Vec2 position;
    b2Mat22 R;
    float height;
};

inline b2Vec2 b2Mul(const b2Transform &T, const b2Vec2 &v)
{
    float x = T.position.x + T.R.col1.x * v.x + T.R.col2.x * v.y;
    float y = T.position.y + T.R.col1.y * v.x + T.R.col2.y * v.y;
    return b2Vec2(x, y);
}

struct b2AABB {
    b2Vec2 lowerBound, upperBound;
};

struct b2Body {
    const b2Transform &GetTransform() const { return transform; }

    unsigned char unknown_00[12];
    b2Transform transform;
};

enum b2ShapeType { e_circleShape = 0, e_polygonShape = 1, e_capsuleShape = 2 };

class b2Shape {
public:
    virtual ~b2Shape();

    b2ShapeType type;
    float radius;
};

class b2CircleShape : public b2Shape {
public:
    b2Vec2 position;
    float top;
    float bottom;
};

class b2PolygonShape : public b2Shape {
public:
    b2Vec2 centroid;
    b2Vec2 vertices[4];
    b2Vec2 normals[4];
    float heights[8]; // First those of one end of all edges, then those of the other end.
    int vertexCount;
};

class b2CapsuleShape : public b2Shape {
public:
    b2Vec2 positions[2];
    float bottom1, bottom2;
    float top1, top2;
};

class b2BroadPhase {
};

class b2Fixture {
public:
    const b2AABB &GetFatAABB(b2BroadPhase *broadPhase);

    b2AABB box;
    unsigned char unknown_10[16];
    b2Body *body;
    b2Shape *shape;
};

struct b2World {
    unsigned char unknown_00[102872];
    b2BroadPhase broadPhase;
};

class PhysicAttributes {
public:
    static b2World *s_world;
};

extern bool gDebugCollisionShape;
extern bool gDebugCollisionAABB;
extern bool gDebugCollisionFatAABB;

class GS3DStuff {
public:
    static void drawShape(b2Fixture *fixture, SColor color);
    static void drawCircle(const vector3df &center, float radius, unsigned int segments, const SColor &color);
    static void drawAABB(const b2AABB &box, SColor color);
    static void draw3DLineBuffered(const vector3df &start, const vector3df &end, SColor color);
    static void draw3DLineBuffered(const vector3df &start, const vector3df &end, SColor startColor, SColor endColor);
};

// Queues the outlines that the debug switches ask for: the volume of one collision shape, its box, and the larger box
// that the broad phase uses.
void GS3DStuff::drawShape(b2Fixture *fixture, SColor color)
{
    GetVideoDriver();
    const b2Body *body = fixture->body;
    if (gDebugCollisionShape) {
        b2Vec2 vertices[4];
        switch (fixture->shape->type) {
        case e_polygonShape: {
            const b2PolygonShape *polygon = static_cast<const b2PolygonShape *>(fixture->shape);
            const int count = polygon->vertexCount;
            for (int i = 0; i < count; ++i) {
                vertices[i] = b2Mul(body->transform, polygon->vertices[i]);
                vertices[i] *= 100.0f;
            }
            for (int i = 0; i < count - 1; ++i) {
                draw3DLineBuffered(
                    vector3df(vertices[i].x, vertices[i].y, (body->transform.height + polygon->heights[i]) * 100.0f),
                    vector3df(vertices[i + 1].x, vertices[i + 1].y, (body->transform.height + polygon->heights[i + 1]) * 100.0f),
                    color, SColor(255, 255, 255, 0));
                draw3DLineBuffered(
                    vector3df(vertices[i].x, vertices[i].y, (body->transform.height + polygon->heights[count + i]) * 100.0f),
                    vector3df(vertices[i + 1].x, vertices[i + 1].y, (body->transform.height + polygon->heights[count + i + 1]) * 100.0f),
                    color, SColor(255, 255, 255, 0));
            }
            if (count > 2) {
                draw3DLineBuffered(
                    vector3df(vertices[count - 1].x, vertices[count - 1].y, (body->transform.height + polygon->heights[count - 1]) * 100.0f),
                    vector3df(vertices[0].x, vertices[0].y, (body->transform.height + polygon->heights[0]) * 100.0f),
                    color, SColor(255, 255, 255, 0));
                draw3DLineBuffered(
                    vector3df(vertices[count - 1].x, vertices[count - 1].y, (body->transform.height + polygon->heights[2 * count - 1]) * 100.0f),
                    vector3df(vertices[0].x, vertices[0].y, (body->transform.height + polygon->heights[count]) * 100.0f),
                    color, SColor(255, 255, 255, 0));
            }
            break;
        }
        case e_circleShape: {
            const b2CircleShape *circle = static_cast<const b2CircleShape *>(fixture->shape);
            const float radius = circle->radius * 100.0f;
            const b2Vec2 position = b2Mul(body->transform, circle->position);
            vector3df center(position.x * 100.0f, position.y * 100.0f, (body->transform.height + circle->bottom) * 100.0f);
            drawCircle(center, radius, 36, color);
            center.Z = (body->transform.height + circle->top) * 100.0f;
            drawCircle(center, radius, 36, color);
            break;
        }
        case e_capsuleShape: {
            const b2CapsuleShape *capsule = static_cast<const b2CapsuleShape *>(fixture->shape);
            for (int i = 0; i < 2; ++i) {
                vertices[i] = b2Mul(body->transform, capsule->positions[i]);
                vertices[i] *= 100.0f;
            }
            const float radius = capsule->radius * 100.0f;
            vector3df center1(vertices[0].x, vertices[0].y, (body->transform.height + capsule->bottom1) * 100.0f);
            drawCircle(center1, radius, 36, color);
            vector3df center2(vertices[1].x, vertices[1].y, (body->transform.height + capsule->bottom2) * 100.0f);
            drawCircle(center2, radius, 36, color);
            const b2Vec2 along = vertices[0] - vertices[1];
            b2Vec2 side(-along.y, along.x);
            side.Normalize();
            side *= radius;
            draw3DLineBuffered(
                vector3df(vertices[0].x + side.x, vertices[0].y + side.y, (body->transform.height + capsule->bottom1) * 100.0f),
                vector3df(vertices[1].x + side.x, vertices[1].y + side.y, (body->transform.height + capsule->bottom2) * 100.0f),
                color);
            draw3DLineBuffered(
                vector3df(vertices[0].x - side.x, vertices[0].y - side.y, (body->transform.height + capsule->bottom1) * 100.0f),
                vector3df(vertices[1].x - side.x, vertices[1].y - side.y, (body->transform.height + capsule->bottom2) * 100.0f),
                color);
            center1.set(vertices[0].x, vertices[0].y, (body->transform.height + capsule->top1) * 100.0f);
            drawCircle(center1, radius, 36, color);
            center2.set(vertices[1].x, vertices[1].y, (body->transform.height + capsule->top2) * 100.0f);
            drawCircle(center2, radius, 36, color);
            draw3DLineBuffered(
                vector3df(vertices[0].x + side.x, vertices[0].y + side.y, (body->transform.height + capsule->top1) * 100.0f),
                vector3df(vertices[1].x + side.x, vertices[1].y + side.y, (body->transform.height + capsule->top2) * 100.0f),
                color);
            vertices[0] -= side;
            vertices[1] -= side;
            draw3DLineBuffered(
                vector3df(vertices[0].x, vertices[0].y, (body->transform.height + capsule->top1) * 100.0f),
                vector3df(vertices[1].x, vertices[1].y, (body->transform.height + capsule->top2) * 100.0f),
                color);
            break;
        }
        }
    }
    if (gDebugCollisionAABB)
        drawAABB(fixture->box, SColor(255, 0, 0, 255));
    if (gDebugCollisionFatAABB)
        drawAABB(fixture->GetFatAABB(&PhysicAttributes::s_world->broadPhase), SColor(255, 0, 255, 0));
}
