// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// The extra data of one batch segment. Adapted from gangstar-mv-decomp src/game/rendering/GS3DStuff.cpp;
// Rio builds the collision walls here and has another layout.
//
// Irrlicht 1.4.2: altered excerpts of the vector3d and scene node interfaces.
// Copyright (C) 2002-2008 Nikolaus Gebhardt
// Box2D 2.1: b2Vec2, b2BodyDef, b2Shape, b2PolygonShape and b2FixtureDef are altered partial declarations.
// Copyright (c) 2006-2009 Erin Catto http://www.gphysics.com
// This software is provided 'as-is', without any express or implied
// warranty. In no event will the authors be held liable for any damages
// arising from the use of this software.
// Permission is granted to anyone to use this software for any purpose,
// including commercial applications, and to alter it and redistribute it
// freely, subject to the following restrictions:
// 1. The origin of this software must not be misrepresented; you must not
// claim that you wrote the original software. If you use this software
// in a product, an acknowledgment in the product documentation would be
// appreciated but is not required.
// 2. Altered source versions must be plainly marked as such, and must not be
// misrepresented as being the original software.
// 3. This notice may not be removed or altered from any source distribution.
void *CustomAlloc(unsigned int size, const char *file, int line, int type);
void CustomFree(void *memory, int type);

inline void *operator new(unsigned int size, const char *file, int line, int type)
{
    return CustomAlloc(size, file, line, type);
}

template <class T> class GameAllocator {
public:
    ~GameAllocator() {}
};

namespace std {
template <class T> struct char_traits;
template <class T, class Traits, class Allocator> class basic_string;

// The parts of the library's vector that this file uses.
template <class T, class Allocator> struct _Vector_base {
    struct _Vector_impl : public Allocator {
        _Vector_impl() : start(0), finish(0), endOfStorage(0) {}

        T *start;
        T *finish;
        T *endOfStorage;
    };

    ~_Vector_base() { deallocate(impl.start, impl.endOfStorage - impl.start); }
    void deallocate(T *pointer, unsigned int)
    {
        if (pointer)
            CustomFree(pointer, 0);
    }

    _Vector_impl impl;
};

template <class T> inline void destroyRange(T *, T *)
{
}

template <class T, class Allocator> class vector : public _Vector_base<T, Allocator> {
public:
    ~vector() { destroyRange(this->impl.start, this->impl.finish); }

    unsigned int size() const { return this->impl.finish - this->impl.start; }
    T &operator[](unsigned int index) { return *(this->impl.start + index); }
    void push_back(const T &value);
    void swap(vector &other)
    {
        exchange(this->impl.start, other.impl.start);
        exchange(this->impl.finish, other.impl.finish);
        exchange(this->impl.endOfStorage, other.impl.endOfStorage);
    }

private:
    static void exchange(T *&first, T *&second)
    {
        T *value = first;
        first = second;
        second = value;
    }
};
}

namespace boost {
template <class T> class intrusive_ptr {
public:
    ~intrusive_ptr()
    {
        if (px)
            intrusive_ptr_release(px);
    }
    T *get() const { return px; }

private:
    T *px;
};
}

namespace glitch {
namespace memory {
enum E_MEMORY_HINT { EMH_DEFAULT = 0 };
}

namespace core {
template <class T, memory::E_MEMORY_HINT Hint> class SAllocator;
template <class T> class CMatrix4;
template <class T> class aabbox3d;
class quaternion;

template <class T> class vector3d {
public:
    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}

    vector3d operator-(const vector3d &other) const { return vector3d(X - other.X, Y - other.Y, Z - other.Z); }
    T getLengthSQ() const { return X * X + Y * Y + Z * Z; }

    T X, Y, Z;
};

typedef vector3d<float> SceneVector;
typedef std::basic_string<char, std::char_traits<char>, SAllocator<char, memory::EMH_DEFAULT> > SceneName;
}

class IReferenceCounted {
public:
    virtual ~IReferenceCounted() {}
    virtual void onDelete();

    int referenceCount;
};

void intrusive_ptr_release(const IReferenceCounted *object);

namespace io {
class IAttributes;
struct SAttributeReadWriteOptions;

class IAttributeExchangingObject : public virtual IReferenceCounted {
public:
    virtual void serializeAttributes(IAttributes *out, SAttributeReadWriteOptions *options) const;
    virtual void deserializeAttributes(IAttributes *in, SAttributeReadWriteOptions *options);
    virtual ~IAttributeExchangingObject() {}
};
}

namespace scene {
class ISceneNodeAnimator;
class ITriangleSelector;
class ICullingDataConsumer;
class SRenderTree;
enum E_CULLING_TYPE { EAC_OFF = 0 };

class CSceneManager;

class ISceneNode : public virtual io::IAttributeExchangingObject {
public:
    virtual void serializeAttributes(io::IAttributes *out, io::SAttributeReadWriteOptions *options) const;
    virtual void deserializeAttributes(io::IAttributes *in, io::SAttributeReadWriteOptions *options);
    virtual ~ISceneNode();
    virtual bool onRegisterSceneNode(const void *data);
    virtual void onRegisterSceneNodeCompile(const void *data);
    virtual void onAnimate(float time);
    virtual void onAnimate(unsigned int time);
    virtual void onUpdateTime(float time);
    virtual void onUpdateTime(unsigned int time);
    virtual void render(void *data) = 0;
    virtual void renderCompile(void *data);
    virtual void getRenderTree(SRenderTree *tree);
    virtual unsigned int getRenderVertexCount(void *data) const;
    virtual const char *getName() const;
    virtual void setName(const char *name);
    virtual void setName(const core::SceneName &name);
    virtual const core::aabbox3d<float>& getBoundingBox() const = 0;
    virtual core::aabbox3d<float> getTransformedBoundingBox() const;
    virtual void getTransformedBoundingBox(const void *data, core::aabbox3d<float>& box) const;
    virtual const core::CMatrix4<float>& getAbsoluteTransformation() const;
    virtual void setVisible(bool visible);
    virtual bool isVisible(const void *data) const;
    virtual void getCullingData(ICullingDataConsumer &consumer);
    virtual int getID() const;
    virtual void setID(int id);
    virtual const char *getUID() const;
    virtual unsigned int getScopeID() const;
    virtual void addChild(const boost::intrusive_ptr<ISceneNode>& child);
    virtual bool removeChild(const boost::intrusive_ptr<ISceneNode>& child);
    virtual void removeAll();
    virtual void remove();
    virtual void addAnimator(const boost::intrusive_ptr<ISceneNodeAnimator>& animator);
    virtual void removeAnimator(const boost::intrusive_ptr<ISceneNodeAnimator>& animator);
    virtual void removeAnimators();
    virtual void *getMaterial(unsigned int index) const;
    virtual unsigned int getMaterialCount() const;
    virtual const core::SceneVector &getScale() const;
    virtual void setScale(const core::SceneVector &scale);
    virtual const core::quaternion &getRotation() const;
    virtual void setRotation(const core::quaternion &rotation);
    virtual const core::SceneVector &getPosition() const;
    virtual void setPosition(const core::SceneVector &position);
    virtual void setAutomaticCulling(const void *data, E_CULLING_TYPE type);
    virtual E_CULLING_TYPE getAutomaticCulling(const void *data) const;
    virtual void *getUserProperty() const;
    virtual const char *getUserPropertyStr() const;
    virtual void setTriangleSelector(const boost::intrusive_ptr<ITriangleSelector>& selector);
    virtual void updateAbsolutePositionInternal();
    virtual int getType() const;
    virtual ISceneNode *clone() const;
    virtual void setCameraOffset(float offset);
    virtual float getCameraOffset() const;
    virtual void setRenderingLayer(int layer);
    virtual int getRenderingLayer() const;
    virtual void resetTransform(bool recursive);
    virtual void setAsShadowCaster(bool caster);
    virtual void onDelete();
    virtual void setSceneManager(CSceneManager *manager);
    virtual void onVisibilityChange(bool visible);
    virtual void onChangedSceneManager();

    void updateAbsolutePosition(bool recursive);
    core::SceneVector getAbsolutePosition() const;

    unsigned char unknown_004[236];
    CSceneManager *sceneManager;
    unsigned char unknown_0f4[44];
};

class IMesh : public IReferenceCounted {
};

class CMeshSceneNode : public ISceneNode {
public:
    virtual void unknown_f4();
    virtual boost::intrusive_ptr<IMesh> getMesh();
};
}
}

struct b2Vec2 {
    b2Vec2() {}
    b2Vec2(float x, float y) : x(x), y(y) {}
    void Set(float newX, float newY) { x = newX; y = newY; }

    float LengthSquared() const { return x * x + y * y; }

    float x;
    float y;
};

inline b2Vec2 operator-(const b2Vec2 &left, const b2Vec2 &right)
{
    return b2Vec2(left.x - right.x, left.y - right.y);
}

enum b2BodyType { b2_staticBody, b2_kinematicBody, b2_dynamicBody };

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
        type = b2_staticBody;
        active = true;
        inertiaScale = 1.0f;
    }

    b2BodyType type;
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
};

#define b2_epsilon __FLT_EPSILON__

class b2Shape {
public:
    enum Type { e_circle = 0, e_polygon = 1 };

    virtual ~b2Shape();

protected:
    Type type;
    float radius;
};

class b2PolygonShape : public b2Shape {
public:
    b2PolygonShape()
    {
        type = e_polygon;
        radius = 0.01f;
        vertexCount = 0;
        centroid.Set(0.0f, 0.0f);
    }
    virtual ~b2PolygonShape();
    void Set(const b2Vec2 *vertices, int count, const float *heights);

private:
    b2Vec2 centroid;
    unsigned char unknown_14[96];
    int vertexCount;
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
        filter.categoryBits = 0x0001;
        filter.maskBits = 0xffff;
        filter.groupIndex = 0;
        isSensor = false;
    }
    virtual ~b2FixtureDef();

    const b2Shape *shape;
    void *userData;
    float friction;
    float restitution;
    float density;
    bool isSensor;
    b2Filter filter;
};

class b2Body {
public:
    void *CreateFixture(const b2FixtureDef *definition);
};

class b2World {
public:
    b2Body *CreateBody(const b2BodyDef *definition);
};

void DestroyBody(b2World *world, b2Body *&body, bool unknown);

struct CollisionBodyDef {
    CollisionBodyDef();
    ~CollisionBodyDef();

    b2BodyDef body;
    b2Vec2 unknown_34;
    std::vector<b2FixtureDef *, GameAllocator<b2FixtureDef *> > fixtures;
};

// Other files instantiate this vector as well. The compiler has to know, because it expands functions
// with few callers early.
extern template class std::vector<b2FixtureDef *, GameAllocator<b2FixtureDef *> >;

class PhysicAttributes {
public:
    static b2World *s_world;
};

class DayTime {
public:
    static DayTime &Get()
    {
        static DayTime s_dayTime;
        return s_dayTime;
    }

private:
    DayTime();
    ~DayTime();

    unsigned char unknown_000[424];
};

struct DestructibleInfo;

void ReleaseDestructible(DestructibleInfo *info);

namespace glf {
class Console {
public:
    static void Println(const char *format, ...);
};
}

class SegmentHandle {
public:
    SegmentHandle();

private:
    void *mesh;
    unsigned int segment;
};

typedef glitch::core::vector3d<float> Vector3;

struct SSegmentExt {
    enum E_SEGMENT_TYPE { SEGMENT_NONE = -1, SEGMENT_DAY_TIME = 5 };

    SSegmentExt();
    SSegmentExt(E_SEGMENT_TYPE segmentType);
    ~SSegmentExt();

    void setCollisions(glitch::scene::ISceneNode *node, bool unknown);
    void CreateWallCollisionsList(glitch::scene::ISceneNode *node, glitch::scene::IMesh *mesh, bool unknown);
    void CreateWallCollisionsList(glitch::scene::ISceneNode *node, bool unknown);
    void MakeWallCollision(Vector3 &first, Vector3 &second, Vector3 &third, Vector3 &fourth,
                           glitch::scene::ISceneNode *node);
    bool FindWallOrder(Vector3 &first, Vector3 &second, Vector3 &third, Vector3 &fourth, Vector3 &fifth,
                       Vector3 &sixth, glitch::scene::ISceneNode *node);
    void Unload();
    void LoadBody();
    void Hit();
    void Restore();
    bool hasFlag(int flag) const { return (flags & flag) != 0; }

    enum { HIT = 0x10, BODY_LOADED = 0x80 };

    short type;
    short flags;
    std::vector<int, GameAllocator<int> > unknown_04;
    SegmentHandle handle;
    b2Body *body;
    CollisionBodyDef *definition;
    DestructibleInfo *destructible;
    int unknown_24;
    unsigned int magic;
};

SSegmentExt::SSegmentExt()
    : type(SEGMENT_NONE), flags(0), body(0), definition(0), destructible(0), unknown_24(-1), magic('SEGE')
{
}

SSegmentExt::SSegmentExt(E_SEGMENT_TYPE segmentType)
    : type(segmentType), flags(0), body(0), definition(0), destructible(0), unknown_24(-1), magic('SEGE')
{
}

SSegmentExt::~SSegmentExt()
{
    Unload();
    magic = 'DELS';
}

#define SEGMENT_FILE "e:\\HRP\\GangstarRio\\project_vs2008/../sources/Batching/SegmentExt.cpp"

void SSegmentExt::setCollisions(glitch::scene::ISceneNode *node, bool unknown)
{
    definition = new (SEGMENT_FILE, 71, 1) CollisionBodyDef;
    CreateWallCollisionsList(node, unknown);
}

void SSegmentExt::CreateWallCollisionsList(glitch::scene::ISceneNode *node, bool unknown)
{
    node->setVisible(false);
    node->updateAbsolutePosition(false);
    glitch::scene::IMesh *mesh = static_cast<glitch::scene::CMeshSceneNode *>(node)->getMesh().get();
    CreateWallCollisionsList(node, mesh, unknown);
}

bool SSegmentExt::FindWallOrder(Vector3 &first, Vector3 &second, Vector3 &third, Vector3 &fourth,
                                Vector3 &fifth, Vector3 &sixth, glitch::scene::ISceneNode *node)
{
    const float thirdHeight = third.Z;
    const float fourthHeight = fourth.Z;
    const float fifthHeight = fifth.Z;
    Vector3 difference = third - fourth;
    difference.Z = 0.0f;
    const float toFourth = difference.getLengthSQ();
    difference = third - fifth;
    difference.Z = 0.0f;
    const float toFifth = difference.getLengthSQ();
    if (toFourth < toFifth) {
        if (toFourth < 100.0f) {
            if (thirdHeight < fourthHeight)
                MakeWallCollision(third, first, sixth, fourth, node);
            else
                MakeWallCollision(sixth, fourth, third, first, node);
            return true;
        }
    } else if (toFifth < 100.0f) {
        if (thirdHeight < fifthHeight)
            MakeWallCollision(second, third, fifth, sixth, node);
        else
            MakeWallCollision(fifth, sixth, second, third, node);
        return true;
    }
    return false;
}

void SSegmentExt::Unload()
{
    b2World *world = PhysicAttributes::s_world;
    if (destructible)
        ReleaseDestructible(destructible);
    if (hasFlag(BODY_LOADED)) {
        DestroyBody(world, body, false);
        body = 0;
        flags &= ~BODY_LOADED;
    }
    if (definition) {
        delete definition;
        definition = 0;
    }
}

// Builds the body and drops the fixture definitions.
void SSegmentExt::LoadBody()
{
    body = PhysicAttributes::s_world->CreateBody(&definition->body);
    std::vector<b2FixtureDef *, GameAllocator<b2FixtureDef *> > &fixtures = definition->fixtures;
    for (int i = 0; static_cast<unsigned int>(i) < fixtures.size(); ++i) {
        body->CreateFixture(fixtures[i]);
        delete fixtures[i]->shape;
        delete fixtures[i];
        fixtures[i] = 0;
    }
    std::vector<b2FixtureDef *, GameAllocator<b2FixtureDef *> >().swap(definition->fixtures);
    flags |= BODY_LOADED;
}

void SSegmentExt::Hit()
{
}

// The day time is only fetched; retail does not use it.
void SSegmentExt::Restore()
{
    if (type != SEGMENT_DAY_TIME)
        return;
    flags &= ~HIT;
    DayTime::Get();
}
