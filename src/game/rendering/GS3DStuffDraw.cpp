// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// GS3DStuff::draw. The outline of the bounding boxes, the bodies and the player's axes follows gangstar-mv-decomp,
// src/game/rendering/GS3DStuff.cpp; the path section follows Character::debugPathFinding. The class views declare only
// what the function uses, and members and slots named unknown_ have no confirmed use.
//
// The b2 types are altered partial declarations.
// Copyright (c) 2006-2009 Erin Catto http://www.gphysics.com
// This software is provided 'as-is', without any express or implied
// warranty. In no event will the authors be held liable for any damages
// arising from the use of this software.
// Permission is granted to anyone to use this software for any purpose,
// including commercial applications, and to alter it and redistribute it
// freely, subject to the following restrictions:
// 1. The origin of this software must not be misrepresented; you must not
// claim that you wrote the original software. If you use this software
// in a product, an acknowledgement in the product documentation would be
// appreciated but is not required.
// 2. Altered source versions must be plainly marked as such, and must not be
// misrepresented as being the original software.
// 3. This notice may not be removed or altered from any source distribution.
typedef __SIZE_TYPE__ size_t;

// Slots of a virtual table whose functions are not needed here.
#define UNKNOWN_SLOTS_4(n) \
    virtual void unknown_##n##_0(); \
    virtual void unknown_##n##_4(); \
    virtual void unknown_##n##_8(); \
    virtual void unknown_##n##_c();
#define UNKNOWN_SLOTS_16(n) UNKNOWN_SLOTS_4(n##0) UNKNOWN_SLOTS_4(n##1) UNKNOWN_SLOTS_4(n##2) UNKNOWN_SLOTS_4(n##3)

template <class T> class GameAllocator {};

namespace std {
template <class T, class Allocator = GameAllocator<T> > class vector {
public:
    size_t size() const { return last - first; }
    T &operator[](size_t index) { return first[index]; }
    const T &operator[](size_t index) const { return first[index]; }

private:
    T *first;
    T *last;
    T *limit;
};
}

namespace boost {
template <class T> class intrusive_ptr {
public:
    ~intrusive_ptr();
    T *get() const { return px; }

private:
    T *px;
};
}

namespace glitch {
namespace core {
template <class T> class vector3d {
public:
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d &other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d &operator=(const vector3d &other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }
    vector3d operator+(const vector3d &other) const;
    vector3d operator-(const vector3d &other) const;
    vector3d operator*(T scale) const;
    vector3d &operator+=(const vector3d &other)
    {
        X += other.X;
        Y += other.Y;
        Z += other.Z;
        return *this;
    }
    vector3d &operator*=(T scale)
    {
        X *= scale;
        Y *= scale;
        Z *= scale;
        return *this;
    }
    vector3d &normalize()
    {
        T length = X * X + Y * Y + Z * Z;
        if (length != 0) {
            length = T(1) / __builtin_sqrtf(length);
            X *= length;
            Y *= length;
            Z *= length;
        }
        return *this;
    }

    T X, Y, Z;
};

template <class T> class aabbox3d {
public:
    aabbox3d() : MinEdge(3.40282347e+38f, 3.40282347e+38f, 3.40282347e+38f),
                 MaxEdge(-3.40282347e+38f, -3.40282347e+38f, -3.40282347e+38f) {}
    aabbox3d(const vector3d<T> &low, const vector3d<T> &high) : MinEdge(low), MaxEdge(high) {}
    aabbox3d(const aabbox3d &other) : MinEdge(other.MinEdge), MaxEdge(other.MaxEdge) {}
    aabbox3d &operator=(const aabbox3d &other)
    {
        MinEdge = other.MinEdge;
        MaxEdge = other.MaxEdge;
        return *this;
    }

    vector3d<T> MinEdge;
    vector3d<T> MaxEdge;
};

template <class T> class CMatrix4 {
public:
    CMatrix4() : isIdentity(false) { makeIdentity(); }
    CMatrix4(const CMatrix4 &other);
    CMatrix4 &makeIdentity();
    T &operator()(int row, int column)
    {
        isIdentity = false;
        return M[row * 4 + column];
    }

    T M[16];
    bool isIdentity; // the name is inferred
};
}

namespace collada {
class CColladaFactory;
}

namespace video {
enum E_MATERIAL_TYPE { EMT_SOLID = 0 };
enum E_TRANSFORMATION_STATE { ETS_WORLD = 0 };

class SColor {
public:
    SColor() {}
    SColor(unsigned int red, unsigned int green, unsigned int blue, unsigned int alpha)
    {
        r = red;
        g = green;
        b = blue;
        a = alpha;
    }
    unsigned int getRed() const { return r; }
    unsigned int getGreen() const { return g; }
    unsigned int getBlue() const { return b; }
    unsigned int getAlpha() const { return a; }
    // The setters that return the color are inferred from the code of operator*.
    SColor &setRed(unsigned int red) { r = red; return *this; }
    SColor &setGreen(unsigned int green) { g = green; return *this; }
    SColor &setBlue(unsigned int blue) { b = blue; return *this; }
    SColor &setAlpha(unsigned int alpha) { a = alpha; return *this; }
    SColor operator*(float scale) const;

    union {
        struct {
            unsigned int r : 8;
            unsigned int g : 8;
            unsigned int b : 8;
            unsigned int a : 8;
        };
        unsigned int value;
    };
};

inline unsigned char limitToByte(unsigned int value) { return value < 255 ? value : 255; }

inline SColor SColor::operator*(float scale) const
{
    const unsigned char red = limitToByte((unsigned int)(getRed() * scale));
    const unsigned char green = limitToByte((unsigned int)(getGreen() * scale));
    const unsigned char alpha = limitToByte((unsigned int)(getAlpha() * scale));
    return SColor().setRed(red).setGreen(green).setBlue(limitToByte((unsigned int)(getBlue() * scale))).setAlpha(alpha);
}

class CMaterial {
public:
    unsigned char getTechnique() const;
};

class CVertexAttributeMap;

class CMaterialRendererManager {
public:
    unsigned short createMaterialRenderer(E_MATERIAL_TYPE type, collada::CColladaFactory *factory);
    boost::intrusive_ptr<CMaterial> getMaterialInstance(unsigned short renderer, bool unknown);
    boost::intrusive_ptr<CMaterial> getSolidMaterial(bool unknown)
    {
        return getMaterialInstance(getSolidRenderer(), unknown);
    }
    unsigned short getSolidRenderer()
    {
        if (!hasSolidRenderer())
            return createMaterialRenderer(EMT_SOLID, 0);
        return solidRenderer;
    }
    // Inferred. The test in a function of its own puts the call of createMaterialRenderer() behind the rest of its block. With
    // the plain comparison in getSolidRenderer() the first section has other registers (14 words).
    bool hasSolidRenderer() const
    {
        if (solidRenderer != 0xffff)
            return true;
        return false;
    }

    unsigned char unknown_00[96];
    unsigned short solidRenderer;
};

class IVideoDriver {
public:
    UNKNOWN_SLOTS_16(0)
    virtual void unknown_40();
    virtual void unknown_44();
    virtual void unknown_48();
    virtual void setTransform(E_TRANSFORMATION_STATE state, const core::CMatrix4<float> &matrix);
    UNKNOWN_SLOTS_4(5)
    UNKNOWN_SLOTS_4(6)
    UNKNOWN_SLOTS_4(7)
    virtual void unknown_80();
    virtual void setOption(int option, bool enabled);

    void setMaterial(const boost::intrusive_ptr<CMaterial> &material, unsigned char technique,
                     const boost::intrusive_ptr<CVertexAttributeMap> *attributes);
    void setMaterial(const boost::intrusive_ptr<CMaterial> &material)
    {
        setMaterial(material, material.get() ? material.get()->getTechnique() : 0xff, 0);
    }

    unsigned char unknown_04[192];
    CMaterialRendererManager *materials;
};
}

namespace scene {
class ISceneNode {
public:
    UNKNOWN_SLOTS_16(0)
    virtual void unknown_40();
    virtual void unknown_44();
    virtual const core::aabbox3d<float> &getTransformedBoundingBox() const;
    virtual void unknown_4c();
    virtual const core::CMatrix4<float> &getAbsoluteTransformation() const;
};
}
}

typedef glitch::core::vector3d<float> Vector3;
typedef glitch::core::aabbox3d<float> BoundingBox;
using glitch::video::SColor;

struct b2Vec2 {
    float x, y;
};

struct b2Transform {
    b2Vec2 position;
    b2Vec2 column1; // rotation matrix
    b2Vec2 column2;
};

struct b2AABB {
    b2Vec2 lowerBound;
    b2Vec2 upperBound;
    float bottom;
    float top;
};

class b2Shape {
public:
    virtual ~b2Shape();

    int type;
    float radius;
};

struct BodyOwner;

class b2Body {
public:
    const b2Transform &GetTransform() const { return transform; }
    b2Vec2 GetZSpanFromPoint(b2Shape *shape, const b2Vec2 &point) const;

    int unknown_00[3];
    b2Transform transform;
    unsigned char unknown_24[80];
    b2Body *next;
    unsigned char unknown_78[44];
    BodyOwner *owner; // the user data
};

class b2Fixture {
public:
    b2Body *GetBody() const { return body; }
    b2Shape *GetShape() const { return shape; }

    b2AABB aabb;
    unsigned char unknown_18[8];
    b2Body *body;
    b2Shape *shape;
};

struct b2Manifold {
    unsigned char unknown_00[60];
    int pointCount;
};

struct b2WorldManifold {
    void Initialize(const b2Manifold *manifold, const b2Transform &transformA, float radiusA,
                    const b2Transform &transformB, float radiusB);

    b2Vec2 normal;
    b2Vec2 points[2];
};

class b2Contact {
public:
    void GetWorldManifold(b2WorldManifold *worldManifold) const
    {
        const b2Body *bodyA = fixtureA->GetBody();
        const b2Body *bodyB = fixtureB->GetBody();
        const b2Shape *shapeA = fixtureA->GetShape();
        const b2Shape *shapeB = fixtureB->GetShape();
        worldManifold->Initialize(&manifold, bodyA->GetTransform(), shapeA->radius, bodyB->GetTransform(),
                                  shapeB->radius);
    }

    unsigned char unknown_00[12];
    b2Contact *next;
    unsigned char unknown_10[32];
    b2Fixture *fixtureA;
    b2Fixture *fixtureB;
    b2Manifold manifold;
};

class b2World {
public:
    unsigned char unknown_00[0x19214];
    b2Contact *contacts;
    unsigned char unknown_19218[16];
    b2Body *bodies;
};

// World units per physics unit.
static const float PHYSICS_SCALE = 100.0f;

struct HeightmapTriangle;
struct HeightmapSegment;
struct HeightmapLayer;

// Names one triangle of the height map. All bits set means no triangle.
class TriangleUID {
public:
    TriangleUID() {}
    TriangleUID(unsigned short segment, unsigned short layer, unsigned short triangle)
        : unknown_00(1), layer(layer), segment(segment)
    {
        setTriangle(triangle);
    }

    // Inferred, like the types of the parameters of the constructor. The types leave no instruction of their own, but they
    // decide which names GCC has free for the counters of the loops over the segments and the layers, and so the order of
    // their comparisons (+0x6a8 and +0x13a4). Both need the three steps int, unsigned short, short for the triangle and only
    // two for the layer.
    void setTriangle(short newTriangle) { triangle = newTriangle; }

    bool isValid() const { return *reinterpret_cast<const int *>(this) != -1; }
    bool isIntersection() const;
    bool isInMainLayer() const;
    const HeightmapSegment &getSegment() const;
    const HeightmapLayer &getLayer() const;
    const HeightmapTriangle &getTriangle() const;
    Vector3 getPosition(int corner) const;
    void getPositions(Vector3 &a, Vector3 &b, Vector3 &c) const;
    const TriangleUID &getNeighbor(int index) const;

    unsigned short unknown_00 : 1;
    unsigned short triangle : 15;
    unsigned short layer : 3;
    unsigned short segment : 13;
};

// Position within the height map; X and Y are stored in units of four.
struct HeightmapVertex {
    Vector3 getPosition() const { return Vector3(x * 4, y * 4, z); }

    short x;
    short y;
    short z;
};

// Edges of a triangle by number, 1 to 3, or 0 for none. The names are inferred from what draw shows.
struct WrongWay {
    unsigned char red : 2;
    unsigned char marked : 2; // with arrows along the next edge
    unsigned char blue : 2;
    unsigned char arrows : 2; // number of arrows
};

struct HeightmapTriangle {
    // Neighbors beyond the three edges.
    const TriangleUID *getMoreNeighbors() const;
    // All bits of the identifier are set if there is no neighbor. The cast is a fitted form: as an access to an array of three
    // it limits the turns of the loop over the neighbors, and isValid() through the identifier does not.
    bool hasNeighbor(int index) const { return reinterpret_cast<const int (&)[3]>(neighbors)[index] != -1; }

    TriangleUID neighbors[3];
    unsigned short vertices[3];
    WrongWay wrongWay;
    unsigned char unknown_13[5];
    int firstMoreNeighbor;
    unsigned short moreNeighborCount;
};

struct HeightmapLayer {
    std::vector<HeightmapTriangle> triangles;
    unsigned char unknown_0c[12];
    bool hasIntersections;
};

struct HeightmapSegment {
    unsigned char materials[8]; // the layer of each material; the first one is the main layer
    std::vector<HeightmapLayer> layers;
    std::vector<HeightmapVertex> vertices;
    int unknown_20;
};

// An entry of the queues for crossings. The names are inferred.
struct Intersection {
    Vector3 getCenter() const { return center; }

    unsigned char unknown_00[8];
    Vector3 center;
    float squaredRadius;
};

struct PhysicMgr {
    std::vector<Intersection> intersections;
    std::vector<HeightmapSegment> segments;
    unsigned char unknown_18[8];
    TriangleUID *moreNeighbors;
};

extern PhysicMgr gPhysicMgr;

inline const TriangleUID *HeightmapTriangle::getMoreNeighbors() const
{
    return moreNeighborCount ? gPhysicMgr.moreNeighbors + firstMoreNeighbor : 0;
}

inline const HeightmapSegment &TriangleUID::getSegment() const { return gPhysicMgr.segments[segment]; }
inline const HeightmapLayer &TriangleUID::getLayer() const { return getSegment().layers[layer]; }
inline const HeightmapTriangle &TriangleUID::getTriangle() const { return getLayer().triangles[triangle]; }
inline bool TriangleUID::isInMainLayer() const { return layer == getSegment().materials[0]; }
inline bool TriangleUID::isIntersection() const
{
    if (!isValid())
        return false;
    return getLayer().hasIntersections && !isInMainLayer();
}
inline Vector3 TriangleUID::getPosition(int corner) const
{
    const unsigned short *vertices = getTriangle().vertices;
    return getSegment().vertices[vertices[corner]].getPosition();
}
inline void TriangleUID::getPositions(Vector3 &a, Vector3 &b, Vector3 &c) const
{
    Vector3 *positions[3] = { &a, &b, &c };
    const HeightmapSegment &owner = getSegment();
    const unsigned short *vertices = getTriangle().vertices;
    for (int i = 0; i < 3; ++i)
        *positions[i] = owner.vertices[vertices[i]].getPosition();
}
inline const TriangleUID &TriangleUID::getNeighbor(int index) const
{
    if (index < 3)
        return getTriangle().neighbors[index];
    return getTriangle().getMoreNeighbors()[index - 3];
}

class PhysicAttributes {
public:
    // Inferred, like the function of the same name in CharacterDebug.cpp: retail compares the index first.
    int getPathLength() const { return pathLength; }
    Vector3 GetPathPos(int index, Vector3 position, bool useLane);

    Vector3 getPathDestination() const { return pathDestination; }

    static b2World *s_world;

    // Uncertain purpose.
    struct Ground {
        TriangleUID triangle;
    };

    unsigned char unknown_00[48];
    std::vector<TriangleUID> path;
    unsigned char unknown_3c[12];
    Vector3 pathDestination;
    int unknown_54;
    int pathLength;
    int pathIndex;
    float pathProgress;
    unsigned char unknown_64[4];
    b2Vec2 physicPosition; // the name is inferred
    unsigned char unknown_70[36];
    Ground *ground;
};

class Path {
public:
    bool getWaypoint(int index, Vector3 &position) const;
    int getWaypointCount() const { return waypoints.size(); }

    unsigned char unknown_00[164];
    std::vector<Vector3> waypoints;
};

struct ObjectInfo {
    unsigned char unknown_00[24];
    unsigned long long flags;
    bool isVehicle;
};

class LevelObject {
public:
    UNKNOWN_SLOTS_16(0)
    UNKNOWN_SLOTS_4(4)
    UNKNOWN_SLOTS_4(5)
    virtual void unknown_60();
    virtual void unknown_64();
    virtual bool IsVisible() const;
    virtual Vector3 GetPosition() const;
    virtual void unknown_70();
    virtual Vector3 GetRight() const;
    virtual Vector3 GetFront() const;
    virtual void unknown_7c();
    virtual void unknown_80();
    virtual void unknown_84();
    virtual void unknown_88();
    virtual b2Body *getBody() const;
    UNKNOWN_SLOTS_4(9)
    UNKNOWN_SLOTS_4(a)
    virtual void unknown_b0();
    virtual void unknown_b4();
    virtual void unknown_b8();
    virtual const BoundingBox &getBoundingBox();

    bool isVehicle() const { return info->isVehicle; }
    bool isHuman() const { return (info->flags & 2) != 0; }

    unsigned char unknown_04[16];
    LevelObject *next;
    unsigned char unknown_18[20];
    PhysicAttributes *physicAttributes;
    unsigned char unknown_30[28];
    const ObjectInfo *info;
    int metatype;
};

struct BodyOwner {
    LevelObject *object;
};

class CollisionMesh {
public:
    const BoundingBox &getAABB() const;
};

class Vehicle : public LevelObject {
public:
    glitch::scene::ISceneNode *getMesh();

    unsigned char unknown_54[76];
    CollisionMesh collisionMesh;
};

class Character : public LevelObject {
public:
    Vector3 getDestination() const { return destination; }
    Vector3 getDriveDestination() const { return driveDestination; }

    unsigned char unknown_54[2056];
    Vector3 destination;
    unsigned char unknown_868[172];
    Path *path;
    unsigned char unknown_918[484];
    Vector3 driveDestination;
};

class Player : public Character {
public:
    static Player *s_player;
};

// A place where the player can jump, with two linked areas. All names are inferred.
class JumpMarker : public LevelObject {
public:
    enum { METATYPE = 291 };

    struct Link {
        JumpMarker *marker;
        unsigned char unknown_04[28];
    };

    unsigned char unknown_54[64];
    Link *links;
    int linkCount;
    BoundingBox area;
};

class GameObjectManager {
public:
    LevelObject *GetFirst(int list) const;

    struct Group {
        unsigned char unknown_00[36];
        int *begin;
        int *end;
        unsigned char unknown_2c[12];
    };

    // Whether objects of this metatype share the police force's knowledge.
    static bool isCop(int metatype)
    {
        const Group &group = sGom.groups[metatype];
        return group.begin != group.end && *group.begin >= 0;
    }

    unsigned char unknown_00[16];
    Group *groups;

    static GameObjectManager sGom;
};

class SpawnMgr {
public:
    void DbgDrawCircles();
};

extern SpawnMgr gSpawnMgr;

class Camera {
public:
    class LookAt {
    public:
        Vector3 getPosition() const;

        glitch::scene::ISceneNode *node;
    };
};

class CameraManager {
public:
    static CameraManager *getInstance();

    unsigned char unknown_00[48];
    Camera::LookAt lookAt;
};

glitch::video::IVideoDriver *GetVideoDriver();

extern bool gDebugCollisionShape;
extern bool gDebugCollisionAABB;
extern bool gDebugCollisionFatAABB;
extern bool gDebugCollisionContactPair;
extern bool gDebugBoundingBoxes;
extern bool g_debugLookAt;
extern bool gDebugJumpMarkers;
extern bool gDebugAllHeightmap;
extern bool gDebugHeightmap[];
extern bool gDebugWrongWay;
extern bool gDebugCurrentTriangle;
extern bool gDebugIntersectionQueue;
extern bool gDebugCopPosition;
extern bool gDebugPathFinding;
extern float g_collisionFrontDistance;
extern float g_collisionUpperDistance;

class GS3DStuff {
public:
    static void draw();

    static void drawBody(b2Body *body, SColor color);
    static void drawPoint(Vector3 position, float heightOffset, float size, SColor color);
    static void drawCircle(const Vector3 &center, float radius, unsigned int segments, const SColor &color);
    static void drawBox(const BoundingBox &box);
    static void drawBox(const BoundingBox &box, const SColor &color);
    static void draw3DLineBuffered(const Vector3 &start, const Vector3 &end, SColor color);

    static GameObjectManager *gom;
};

// The names of the four helpers are inferred, as in CharacterInternal.h.
static inline Vector3 translated(const Vector3 &point, const Vector3 &offset)
{
    Vector3 sum(point);
    sum.X += offset.X;
    sum.Y += offset.Y;
    sum.Z += offset.Z;
    return sum;
}

static inline Vector3 scaled(const Vector3 &vector, float scale)
{
    Vector3 product(vector);
    product.X *= scale;
    product.Y *= scale;
    product.Z *= scale;
    return product;
}

static inline Vector3 difference(const Vector3 &left, const Vector3 &right)
{
    Vector3 result(left);
    result.X -= right.X;
    result.Y -= right.Y;
    result.Z -= right.Z;
    return result;
}

static inline Vector3 interpolated(const Vector3 &start, const Vector3 &end, float amount)
{
    return translated(start, scaled(difference(end, start), amount));
}

// The point at a distance from another one in a direction. This function and its name are inferred: retail has the axes of
// the player expanded in a block of frequency 0. GCC does that only if the code does not grow over all calls. The direction by
// value makes the call dear enough for that (an estimate of three words for a vector), and the sums on a copy of the point load x first.
static inline Vector3 pointAlong(const Vector3 &point, Vector3 direction, float length)
{
    Vector3 end(point);
    end.X += direction.X * length;
    end.Y += direction.Y * length;
    end.Z += direction.Z * length;
    return end;
}

static inline Vector3 centerOf(const b2AABB &box)
{
    return Vector3((box.lowerBound.x + box.upperBound.x) * 0.5f * PHYSICS_SCALE,
                   (box.lowerBound.y + box.upperBound.y) * 0.5f * PHYSICS_SCALE,
                   (box.top + box.bottom) * PHYSICS_SCALE * 0.5f);
}

// Whether anything that needs the video driver is switched on. The name is inferred.
static inline bool needsDriver()
{
    return gDebugCollisionShape || gDebugCollisionAABB || gDebugCollisionFatAABB || gDebugCollisionContactPair
        || gDebugBoundingBoxes || g_debugLookAt;
}

// Changes a contact point to world units. The copy of the point and the single assignments give both lines their code.
static inline Vector3 toWorld(b2Vec2 point, float height)
{
    Vector3 result;
    result.X = point.x * PHYSICS_SCALE;
    result.Y = point.y * PHYSICS_SCALE;
    result.Z = height * PHYSICS_SCALE;
    return result;
}

// Draws everything that the debug menu has switched on.
void GS3DStuff::draw()
{
    glitch::video::IVideoDriver *driver = 0;
    if (needsDriver()) {
        driver = GetVideoDriver();
        driver->setMaterial(driver->materials->getSolidMaterial(true));
        driver->setTransform(glitch::video::ETS_WORLD, glitch::core::CMatrix4<float>());
        driver->setOption(4, true);
    }

    gSpawnMgr.DbgDrawCircles();

    if (gDebugBoundingBoxes) {
        LevelObject *object = GameObjectManager::sGom.GetFirst(0);
        if (Player::s_player->IsVisible()) {
            Vector3 position = Player::s_player->GetPosition()
                + Player::s_player->GetFront() * g_collisionFrontDistance + Vector3(0.0f, 0.0f, g_collisionUpperDistance);
            {
                const BoundingBox box(position - Vector3(10.0f, 10.0f, 10.0f), position + Vector3(10.0f, 10.0f, 10.0f));
                drawBox(box);
            }
            position = Player::s_player->GetPosition() + Vector3(0.0f, 0.0f, g_collisionUpperDistance)
                - Player::s_player->GetFront() * 30.0f;
            {
                const BoundingBox box(position - Vector3(10.0f, 10.0f, 10.0f), position + Vector3(10.0f, 10.0f, 10.0f));
                drawBox(box);
            }
            position = Player::s_player->GetPosition();
            {
                const BoundingBox box(position - Vector3(10.0f, 10.0f, 10.0f), position + Vector3(10.0f, 10.0f, 10.0f));
                drawBox(box);
            }
            position = Player::s_player->GetPosition() + Vector3(0.0f, 0.0f, -100.0f);
            {
                const BoundingBox box(position - Vector3(10.0f, 10.0f, 10.0f), position + Vector3(10.0f, 10.0f, 10.0f));
                drawBox(box);
            }
            drawBox(Player::s_player->getBoundingBox());
        }
        for (; object; object = object->next) {
            BoundingBox box;
            if (object->isVehicle()) {
                Vehicle *vehicle = static_cast<Vehicle *>(object);
                box = vehicle->collisionMesh.getAABB();
                drawBox(box, SColor(255, 0, 0, 255));
                box = vehicle->getMesh()->getTransformedBoundingBox();
            } else if (object->isHuman()) {
                box = object->getBody()->owner->object->getBoundingBox();
            }
            drawBox(box);
        }
    }

    if (gDebugJumpMarkers) {
        for (LevelObject *object = GameObjectManager::sGom.GetFirst(0); object; object = object->next) {
            if (object->metatype == JumpMarker::METATYPE) {
                JumpMarker *marker = static_cast<JumpMarker *>(object);
                if (marker->linkCount > 0) {
                    drawBox(marker->area, SColor(0, 0, 255, 255));
                    drawBox(marker->links[1].marker->area, SColor(0, 0, 255, 255));
                    drawBox(marker->links[2].marker->area, SColor(0, 0, 255, 255));
                }
            }
        }
    }

    if (g_debugLookAt) {
        CameraManager *cameras = CameraManager::getInstance();
        const Vector3 position = cameras->lookAt.getPosition();
        {
            glitch::core::CMatrix4<float> matrix(cameras->lookAt.node->getAbsoluteTransformation());
            draw3DLineBuffered(position,
                difference(position, scaled(Vector3(matrix(1, 0), matrix(1, 1), matrix(1, 2)), 100.0f)), SColor(255, 0, 0, 255));
        }
        {
            glitch::core::CMatrix4<float> matrix(cameras->lookAt.node->getAbsoluteTransformation());
            draw3DLineBuffered(position,
                translated(position, scaled(Vector3(matrix(0, 0), matrix(0, 1), matrix(0, 2)), 100.0f)), SColor(0, 255, 0, 255));
        }
        {
            glitch::core::CMatrix4<float> matrix(cameras->lookAt.node->getAbsoluteTransformation());
            draw3DLineBuffered(position,
                translated(position, scaled(Vector3(matrix(2, 0), matrix(2, 1), matrix(2, 2)), 100.0f)), SColor(0, 0, 255, 255));
        }
    }

    const SColor colors[9] = {
        SColor(255, 0, 0, 255), SColor(255, 255, 255, 255), SColor(0, 255, 0, 255),
        SColor(15, 15, 15, 255), SColor(15, 0, 0, 255), SColor(0, 0, 0, 255),
        SColor(0, 0, 255, 255), SColor(0, 0, 15, 255), SColor(255, 255, 0, 255)
    };
    for (int material = 0; material < 9; ++material) {
        if (gDebugAllHeightmap || gDebugHeightmap[material]) {
            for (int i = 0; i < gPhysicMgr.segments.size(); ++i) {
                const HeightmapSegment &segment = gPhysicMgr.segments[i];
                bool hasMaterial = false;
                for (int j = 0; j < 8; ++j) {
                    hasMaterial = hasMaterial || segment.materials[j] < 8;
                }
                for (int j = 0; j < segment.layers.size(); ++j) {
                    // The last color shows the segments without any material.
                    // Branch hint, the only one in this function: "> 0" on a bool means the same as the plain value.
                    // GCC estimates 27 percent for it, not 50, which puts two stack slots of this loop in retail's order.
                    if ((material == 8 && !(hasMaterial > 0)) || gPhysicMgr.segments[i].materials[material] == j) {
                        const HeightmapLayer &layer = segment.layers[j];
                        for (int k = 0; k < layer.triangles.size(); ++k) {
                            const TriangleUID uid(i, j, k);
                            Vector3 a;
                            Vector3 b;
                            Vector3 c;
                            uid.getPositions(a, b, c);
                            a += Vector3(0.0f, 0.0f, 30.0f);
                            b += Vector3(0.0f, 0.0f, 30.0f);
                            c += Vector3(0.0f, 0.0f, 30.0f);
                            draw3DLineBuffered(a, b, colors[material]);
                            draw3DLineBuffered(b, c, colors[material]);
                            draw3DLineBuffered(c, a, colors[material]);
                        }
                    }
                }
            }
        }
    }

    if (gDebugWrongWay) {
        for (size_t i = 0; i < gPhysicMgr.segments.size(); ++i) {
            const HeightmapSegment &segment = gPhysicMgr.segments[i];
            for (int j = 0; j < segment.layers.size(); ++j) {
                const HeightmapLayer &layer = segment.layers[j];
                if (!layer.hasIntersections)
                    continue;
                for (int k = 0; k < layer.triangles.size(); ++k) {
                    const TriangleUID uid(i, j, k);
                    const WrongWay &wrongWay = uid.getTriangle().wrongWay;
                    const int red = wrongWay.red;
                    const int marked = wrongWay.marked;
                    const int blue = wrongWay.blue;
                    const int arrows = wrongWay.arrows;
                    if (red) {
                        const Vector3 first = uid.getPosition(red - 1);
                        const Vector3 second = uid.getPosition(red % 3);
                        const Vector3 center = scaled(translated(translated(uid.getPosition(0), uid.getPosition(1)), uid.getPosition(2)), 0.333333343f);
                        const Vector3 middle = scaled(translated(first, second), 0.5f);
                        const Vector3 up(0.0f, 0.0f, 30.0f);
                        draw3DLineBuffered(
                            translated(center, up), translated(middle, up),
                            SColor(255, 0, 0, 255));
                    }
                    if (marked) {
                        const Vector3 first = uid.getPosition(marked - 1);
                        const Vector3 second = uid.getPosition(marked % 3);
                        const Vector3 center = scaled(translated(translated(uid.getPosition(0), uid.getPosition(1)), uid.getPosition(2)), 0.333333343f);
                        const Vector3 middle = scaled(translated(first, second), 0.5f);
                        const Vector3 up(0.0f, 0.0f, 30.0f);
                        draw3DLineBuffered(
                            translated(center, up), translated(middle, up),
                            SColor(255, 0, 0, 255));
                        if (arrows) {
                            const Vector3 start = uid.getPosition(marked % 3);
                            Vector3 direction = difference(uid.getPosition((marked % 3 + 1) % 3), start);
                            direction.normalize();
                            for (int arrow = 0; arrow < arrows; ++arrow) {
                                draw3DLineBuffered(
                                    translated(translated(start, scaled(scaled(direction, arrow), 500.0f)), Vector3(0.0f, 0.0f, 30.0f)),
                                    translated(translated(start, scaled(scaled(direction, arrow + 1), 500.0f)), Vector3(0.0f, 0.0f, 30.0f)),
                                    SColor(0, arrow * 255 / arrows, 0, 255));
                            }
                        }
                    }
                    if (blue) {
                        const Vector3 first = translated(uid.getPosition(blue - 1), Vector3(0.0f, 0.0f, 5.0f));
                        const Vector3 second = translated(uid.getPosition(blue % 3), Vector3(0.0f, 0.0f, 5.0f));
                        const Vector3 center = scaled(translated(translated(uid.getPosition(0), uid.getPosition(1)), uid.getPosition(2)), 0.333333343f);
                        const Vector3 middle = scaled(translated(first, second), 0.5f);
                        draw3DLineBuffered(
                            translated(center, Vector3(0.0f, 0.0f, 30.0f)), translated(middle, Vector3(0.0f, 0.0f, 30.0f)),
                            SColor(0, 0, 255, 255));
                    }
                    // Whether the edge to the next layer is drawn. The test of "crossing" before the second comparison is a fitted
                    // form that the compiler removes: an else in its place splits the block in another way.
                    bool crossing = false;
                    if (arrows && gPhysicMgr.segments[i].materials[4] == j)
                        crossing = true;
                    if (!crossing)
                        crossing = gPhysicMgr.segments[i].materials[5] == j;
                    if (crossing) {
                        const HeightmapTriangle &triangle = gPhysicMgr.segments[i].layers[j].triangles[k];
                        for (int current = 0; current < 3; ++current) {
                            const TriangleUID &neighbor = triangle.neighbors[current];
                            if (neighbor.isIntersection()) {
                                const int previous = current == 0 ? 2 : current - 1;
                                const Vector3 start = uid.getPosition(previous);
                                Vector3 direction = difference(uid.getPosition(current), start);
                                direction.normalize();
                                for (int arrow = 0; arrow < arrows; ++arrow) {
                                    draw3DLineBuffered(
                                        translated(translated(start, scaled(scaled(direction, arrow), 500.0f)), Vector3(0.0f, 0.0f, 60.0f)),
                                        translated(translated(start, scaled(scaled(direction, arrow + 1), 500.0f)), Vector3(0.0f, 0.0f, 60.0f)),
                                        SColor(0, arrow * 255 / arrows, 0, 255));
                                }
                                break;
                            }
                        }
                    }
                }
            }
        }
    }

    if (gDebugCurrentTriangle) {
        for (LevelObject *object = gom->GetFirst(0); object;) {
            if (object->physicAttributes) {
                // Two ways to the same identifier, as a fitted form: with one of them GCC calculates the triangle of the further
                // neighbors only once, and retail does so twice. The reason in the original source is not known.
                const PhysicAttributes::Ground *ground = object->physicAttributes->ground;
                const TriangleUID &uid = ground->triangle;
                for (int i = 0; i < ground->triangle.getTriangle().moreNeighborCount + 3; ++i) {
                    if (i < 3) {
                        if (!ground->triangle.getTriangle().hasNeighbor(i))
                            continue;
                        const Vector3 a = translated(ground->triangle.getTriangle().neighbors[i].getPosition(0), Vector3(0.0f, 0.0f, 3.0f));
                        const Vector3 b = translated(ground->triangle.getTriangle().neighbors[i].getPosition(1), Vector3(0.0f, 0.0f, 3.0f));
                        const Vector3 c = translated(ground->triangle.getTriangle().neighbors[i].getPosition(2), Vector3(0.0f, 0.0f, 3.0f));
                        draw3DLineBuffered(a, b, SColor(255, 0, 0, 255));
                        draw3DLineBuffered(b, c, SColor(255, 0, 0, 255));
                        draw3DLineBuffered(c, a, SColor(255, 0, 0, 255));
                    } else {
                        const Vector3 a = translated(uid.getTriangle().getMoreNeighbors()[i - 3].getPosition(0), Vector3(0.0f, 0.0f, 3.0f));
                        const Vector3 b = translated(uid.getTriangle().getMoreNeighbors()[i - 3].getPosition(1), Vector3(0.0f, 0.0f, 3.0f));
                        const Vector3 c = translated(uid.getTriangle().getMoreNeighbors()[i - 3].getPosition(2), Vector3(0.0f, 0.0f, 3.0f));
                        draw3DLineBuffered(a, b, SColor(255, 0, 0, 255));
                        draw3DLineBuffered(b, c, SColor(255, 0, 0, 255));
                        draw3DLineBuffered(c, a, SColor(255, 0, 0, 255));
                    }
                }
                const Vector3 a = translated(uid.getPosition(0), Vector3(0.0f, 0.0f, 3.0f));
                const Vector3 b = translated(uid.getPosition(1), Vector3(0.0f, 0.0f, 3.0f));
                const Vector3 c = translated(uid.getPosition(2), Vector3(0.0f, 0.0f, 3.0f));
                draw3DLineBuffered(a, b, SColor(0, 0, 255, 255));
                draw3DLineBuffered(b, c, SColor(0, 0, 255, 255));
                draw3DLineBuffered(c, a, SColor(0, 0, 255, 255));
                draw3DLineBuffered(object->GetPosition(), scaled(translated(translated(a, b), c), 0.333333343f), SColor(0, 0, 255, 255));
            }
            // Each branch assigns the object itself. A function that returns the next object joins the branches before the head of
            // the loop, which gives other block frequencies.
            if (object == Player::s_player)
                object = 0;
            else if (object->next)
                object = object->next;
            else
                object = Player::s_player;
        }
    }

    if (gDebugIntersectionQueue) {
        for (size_t i = 0; i < gPhysicMgr.intersections.size(); ++i) {
            const Intersection &intersection = gPhysicMgr.intersections[i];
            drawCircle(intersection.getCenter() += Vector3(0.0f, 0.0f, 50.0f), __builtin_sqrtf(intersection.squaredRadius), 360,
                SColor(255, 255, 255, 255));
        }
    }

    const bool debugBodies = gDebugCollisionShape || gDebugCollisionAABB || gDebugCollisionFatAABB;
    if (debugBodies) {
        for (b2Body *body = PhysicAttributes::s_world->bodies; body; body = body->next)
            drawBody(body, SColor(0, 0, 0, 255));
    }

    if (gDebugCopPosition) {
        for (LevelObject *object = GameObjectManager::sGom.GetFirst(0); object; object = object->next) {
            if (GameObjectManager::isCop(object->metatype)) {
                Vector3 start = Player::s_player->GetPosition();
                Vector3 end = object->GetPosition();
                start.Z += 100.0f;
                end.Z += 100.0f;
                const SColor color(0, 0, 0, 255);
                draw3DLineBuffered(start, end, color);
            }
        }
    }

    if (gDebugCollisionContactPair) {
        for (b2Contact *contact = PhysicAttributes::s_world->contacts; contact; contact = contact->next) {
            const b2Fixture *fixtureA = contact->fixtureA;
            const b2Fixture *fixtureB = contact->fixtureB;
            SColor color(255, 0, 0, 255);
            const Vector3 centerA = centerOf(fixtureA->aabb);
            const Vector3 centerB = centerOf(fixtureB->aabb);
            draw3DLineBuffered(centerA, centerB, SColor(255, 0, 0, 255));
            b2WorldManifold manifold;
            contact->GetWorldManifold(&manifold);
            for (int i = 0; i < contact->manifold.pointCount; ++i) {
                const b2Vec2 spanA = fixtureA->GetBody()->GetZSpanFromPoint(fixtureA->GetShape(), manifold.points[i]);
                const b2Vec2 spanB = fixtureB->GetBody()->GetZSpanFromPoint(fixtureB->GetShape(), manifold.points[i]);
                if (spanA.x > spanB.y || spanA.y < spanB.x)
                    color = SColor(0, 255, 0, 255);
                draw3DLineBuffered(toWorld(manifold.points[i], spanA.x), toWorld(manifold.points[i], spanA.y), color);
                draw3DLineBuffered(toWorld(manifold.points[i], spanB.x), toWorld(manifold.points[i], spanB.y), color * 0.5f);
            }
        }
    }

    if (gDebugCollisionShape) {
        const Vector3 front = Player::s_player->GetFront();
        const Vector3 right = Player::s_player->GetRight();
        Vector3 position = Player::s_player->GetPosition();
        {
            const Vector3 west(position.X - 100.0f, position.Y, position.Z);
            const Vector3 east(position.X + 100.0f, position.Y, position.Z);
            const Vector3 south(position.X, position.Y - 100.0f, position.Z);
            const Vector3 north(position.X, position.Y + 100.0f, position.Z);
            draw3DLineBuffered(west, east, SColor(0, 0, 0, 255));
            draw3DLineBuffered(south, north, SColor(0, 0, 0, 255));
        }
        position.Z += 200.0f;
        draw3DLineBuffered(position, pointAlong(position, front, 100.0f), SColor(255, 0, 0, 255));
        draw3DLineBuffered(position, pointAlong(position, right, 100.0f), SColor(0, 255, 0, 255));
    }

    if (gDebugPathFinding) {
        for (LevelObject *object = gom->GetFirst(0); object;) {
            if (object->physicAttributes) {
                if (object->physicAttributes->path.size()) {
                    int i = object->physicAttributes->pathIndex;
                    Vector3 last = object->GetPosition();
                    while (i < object->physicAttributes->getPathLength()) {
                        const Vector3 a = translated(object->physicAttributes->path[i].getPosition(0), Vector3(0.0f, 0.0f, 50.0f));
                        const Vector3 b = translated(object->physicAttributes->path[i].getPosition(1), Vector3(0.0f, 0.0f, 50.0f));
                        const Vector3 c = translated(object->physicAttributes->path[i].getPosition(2), Vector3(0.0f, 0.0f, 50.0f));
                        draw3DLineBuffered(a, b, SColor(0, 0, 255, 255));
                        draw3DLineBuffered(b, c, SColor(0, 0, 255, 255));
                        draw3DLineBuffered(c, a, SColor(0, 0, 255, 255));
                        Vector3 point;
                        point = object->physicAttributes->GetPathPos(i++, object->GetPosition(), Player::s_player != object);
                        draw3DLineBuffered(translated(last, Vector3(0.0f, 0.0f, 50.0f)), translated(point, Vector3(0.0f, 0.0f, 50.0f)),
                            SColor(255, 255, 0, 255));
                        last = point;
                    }
                    draw3DLineBuffered(translated(last, Vector3(0.0f, 0.0f, 50.0f)),
                        object->physicAttributes->getPathDestination() += Vector3(0.0f, 0.0f, 50.0f), SColor(255, 255, 0, 255));
                }
                if (object->isHuman()) {
                    Character *const character = static_cast<Character *>(object);
                    const Vector3 offset = difference(Vector3(character->physicAttributes->physicPosition.x * PHYSICS_SCALE,
                        character->physicAttributes->physicPosition.y * PHYSICS_SCALE, character->destination.Z), character->destination);
                    draw3DLineBuffered(character->getDestination() += Vector3(0.0f, 0.0f, 50.0f),
                        translated(translated(character->destination, offset), Vector3(0.0f, 0.0f, 50.0f)), SColor(0, 255, 0, 255));
                    drawPoint(Vector3(character->physicAttributes->physicPosition.x * PHYSICS_SCALE,
                                      character->physicAttributes->physicPosition.y * PHYSICS_SCALE, character->destination.Z),
                        0.0f, 10.0f, SColor(0, 255, 0, 255));
                    draw3DLineBuffered(translated(character->GetPosition(), Vector3(0.0f, 0.0f, 50.0f)),
                        translated(character->getDriveDestination(), Vector3(0.0f, 0.0f, 50.0f)), SColor(0, 0, 255, 255));
                    draw3DLineBuffered(translated(character->GetPosition(), Vector3(0.0f, 0.0f, 50.0f)),
                        character->getDestination() += Vector3(0.0f, 0.0f, 50.0f), SColor(0, 0, 255, 255));
                    drawPoint(character->destination, 0.0f, 10.0f, SColor(0, 0, 255, 255));

                    Vector3 start;
                    Vector3 end;
                    if (character->physicAttributes->getPathLength() > 0) {
                        if (character->physicAttributes->pathIndex == 0)
                            start = translated(character->GetPosition(), Vector3(0.0f, 0.0f, 50.0f));
                        else
                            start = translated(character->physicAttributes->GetPathPos(character->physicAttributes->pathIndex - 1, character->GetPosition(),
                                                   Player::s_player != character),
                                Vector3(0.0f, 0.0f, 50.0f));
                        end = translated(character->physicAttributes->GetPathPos(character->physicAttributes->pathIndex, character->GetPosition(),
                                             Player::s_player != character),
                            Vector3(0.0f, 0.0f, 50.0f));
                    } else if (character->path && character->path->getWaypointCount() > 0) {
                        if (character->physicAttributes->pathIndex == 0)
                            start = character->GetPosition() + Vector3(0.0f, 0.0f, 50.0f);
                        else
                            character->path->getWaypoint(character->physicAttributes->pathIndex - 1, start);
                        character->path->getWaypoint(character->physicAttributes->pathIndex, end);
                        start += Vector3(0.0f, 0.0f, 50.0f);
                        end += Vector3(0.0f, 0.0f, 50.0f);
                    }
                    drawPoint(interpolated(start, end, character->physicAttributes->pathProgress), 0.0f, 10.0f, SColor(255, 255, 0, 255));
                }
            }
            if (object == Player::s_player)
                object = 0;
            else if (object->next)
                object = object->next;
            else
                object = Player::s_player;
        }
    }

    if (driver)
        driver->setOption(4, false);
}
