// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-unit-at-a-time
#include "../../src/game/characters/PhysicAttributes.h"

typedef std::vector<int, GameAllocator<int> > IntList;
namespace std {
template <> void vector<int, GameAllocator<int> >::push_back(const int &value);
template <class Iterator> void random_shuffle(Iterator first, Iterator last);
}
namespace glitch { namespace core {
template <> vector3d<float> vector3d<float>::crossProduct(const vector3df &) const;
template <> vector3d<float> vector3d<float>::operator*(float) const;
template <> vector3d<float> vector3d<float>::operator+(const vector3df &) const;
} }
namespace glf { namespace Console { void Println(const char *format, ...); } }
extern "C" float fabsf(float);

static inline TriangleUID randomTriangle(const int &segment, unsigned char layer)
{
    return TriangleUID(segment, layer, lrand48() % gPhysicMgr.segments[segment].layers[layer].triangles.size());
}

// NONMATCHING: 4 of 170 words differ at +0x188. Retail increments the loop index in r1 and copies it to r3; here the
// two registers are exchanged. Retail joins the incremented index with the index of the segment lookup and copies it
// for the path without a layer; here the join goes the other way. Tried 143 forms, among them: every loop form, a
// scoped index, postfix increment, a switch, accessors, -O2, no VRP.
// Round 10, one attempt with 32 forms of the inlining limits and of the index: no effect.
// Round 11, two attempts with 96 forms: helpers for the layer, named tests, the next index or a copy of the index as a local:
// no effect or more differences.
// Round 12, two attempts (24 and 48 forms) with -fno-unit-at-a-time, no effect: other bodies of vector::operator[] and of the
// segment access, other forms of randomTriangle() and of the test. In one file with the whole class the same 4 words remain.
// Round 14, four attempts (searches, 148 forms). The registers of the loop index are right when the layer test sets a flag
// (bool isUsed = false; if (layer != 254) isUsed = true; if (isUsed)) and the position test is done in two steps
// (bool inside = X; if (inside) inside = Y;). But then three stack slots change places and 7 words differ: retail ranks
// the addresses for push_back() above the GOT offset of gPhysicMgr, here the offset comes first. Other forms of the
// two tests, of the loop's end test and of the test for an empty list do not repair the slots.
vector3df PhysicAttributes::GetRandomDestination(unsigned short material, TriangleUID &triangle)
{
    IntList segments;
    const int count = gPhysicMgr.segments.size();
    vector3df position(0.0f, 0.0f, 0.0f);
    int i;
    for (i = 0; i < count; i++) {
        const unsigned char layer = gPhysicMgr.segments[i].materials[material];
        if (layer != 254) {
            triangle = randomTriangle(i, layer);
            position = GetTriCenter(triangle);
            const bool inside = fabsf(position.X) < 98000.0f && fabsf(position.Y) < 98000.0f;
            if (inside)
                segments.push_back(i);
        }
    }
    if (segments.begin() != segments.end()) {
        std::random_shuffle(segments.begin(), segments.end());
        i = segments[0];
        const unsigned char layer = gPhysicMgr.segments[i].materials[material];
        triangle = randomTriangle(i, layer);
        position = GetTriCenter(triangle);
    }
    return position;
}

// A copy of the matching function in src/game/characters/PhysicAttributes.cpp, which precedes the next one in retail too.
// Its new expression makes GCC partition the memory of later functions in another way: without it the number of
// triangles is not computed again after each call in CreateStaticCollisions.
b2Body *PhysicAttributes::CreateFixtureForTri(vector3df &a, vector3df &b, vector3df &c, vector3df &d)
{
    b2BodyDef definition;
    definition.position.Set(a.X / 100.0f, a.Y / 100.0f);
    const float minimumHeight = d.Z < c.Z ? d.Z : c.Z;
    const float maximumHeight = a.Z < b.Z ? b.Z : a.Z;
    Box2DUserInfo *info = new ("PhysicAttributes.cpp", 5325, 1) Box2DUserInfo;
    info->minimumHeight = minimumHeight;
    info->maximumHeight = maximumHeight;
    definition.userData = info;
    b2Body *body = s_world->CreateBody(&definition);
    b2FixtureDef fixture;
    b2PolygonShape shape;
    b2Vec2 vertices[2];
    vertices[0].Set(0.0f, 0.0f);
    vertices[1].x = (b.X - a.X) / 100.0f;
    vertices[1].y = (b.Y - a.Y) / 100.0f;
    float heights[4];
    heights[0] = a.Z / 100.0f;
    heights[1] = b.Z / 100.0f;
    heights[2] = c.Z / 100.0f;
    heights[3] = d.Z / 100.0f;
    shape.Set(vertices, 2, heights);
    fixture.density = 1.0f;
    fixture.restitution = 0.0f;
    fixture.categoryBits = 1;
    fixture.maskBits = 0xffff;
    fixture.groupIndex = 0;
    fixture.shape = &shape;
    body->CreateFixture(&fixture);
    return body;
}

// NONMATCHING: 736 bytes, retail 724; 29 instructions differ when registers are ignored (43 before round 13). The
// triangle array of the layer is spilled here (three more instructions and eight more bytes of stack); in retail it
// stays in fp, because the segment index is loaded into r2. 72 variants of the loops and accessors were tried up to
// round 8: "used" accessors, unsigned indices, a helper for the flag test, single passes switched off. Round 10, one
// attempt with the inlining limits and the index. Round 13, six attempts: explicit instances, CreateFixtureForTri in
// the same file, references to the segment and the layer, forms of size(), helpers for the flag test, forms of the
// loops. The test of the layers inside the loop body puts the step of the segments in retail's order.
// Round 14, one attempt (48 forms), nothing better: helpers, flags and steps for the flag test, each loop with its test in
// the body. A "used" helper for the flag test gives 720 bytes, but 71 other instructions.
void PhysicAttributes::CreateStaticCollisions()
{
    const int bodyCount = s_world->GetBodyCount();
    int count = 0;
    for (int i = 0; i < gPhysicMgr.segments.size(); i++) {
        for (int j = 0;; j++) {
            if (!(j < gPhysicMgr.segments[i].layers.size()))
                break;
            for (int k = 0; k < gPhysicMgr.segments[i].layers[j].triangles.size(); k++) {
                const TriangleUID triangle(i, j, k);
                const HeightmapTriangle &data = triangle.getTriangle();
                const NeighborsFlag &flags = gPhysicMgr.neighborsFlags[data.neighborsFlag];
                if (flags.unknown_1 && !flags.unknown_2) {
                    CreateCollisionForTri(triangle);
                    ++count;
                }
            }
        }
    }
    glf::Console::Println("CreateCollisionForTri called: %d\n", count);
    glf::Console::Println("collisions created: %d\n", s_world->GetBodyCount() - bodyCount);
}

static inline vector3df minus(const vector3df &a, const vector3df &b)
{
    vector3df result(a);
    result.X -= b.X;
    result.Y -= b.Y;
    result.Z -= b.Z;
    return result;
}

static inline float dot(const vector3df &a, const vector3df &b)
{
    return a.X * b.X + a.Y * b.Y + a.Z * b.Z;
}
static inline vector3df cross(const vector3df &a, const vector3df &b)
{
    return vector3df(a.Y * b.Z - a.Z * b.Y, a.Z * b.X - a.X * b.Z, a.X * b.Y - a.Y * b.X);
}
