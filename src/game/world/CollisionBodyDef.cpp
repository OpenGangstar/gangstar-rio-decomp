// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Adapted from gangstar-mv-decomp src/game/rendering/GS3DStuff.cpp. Rio uses Box2D 2.1, so the definition
// holds a pool of fixtures instead of bodies.
//
// Box2D 2.1: b2Vec2, b2BodyDef and b2FixtureDef are altered partial declarations.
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
void CustomFree(void *memory, int type);

struct b2Vec2 {
    b2Vec2() {}
    b2Vec2(float x, float y) : x(x), y(y) {}
    void Set(float newX, float newY) { x = newX; y = newY; }

    float x;
    float y;
};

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

class b2Shape {
public:
    virtual ~b2Shape();
};

struct b2FixtureDef {
    virtual ~b2FixtureDef();

    const b2Shape *shape;
};

// The first member is cleared to -1 when the record dies; its other members are not needed here.
struct Box2DUserInfo {
    ~Box2DUserInfo() { type = -1; }

    int type;
};

template <class T> class GameAllocator {
public:
    ~GameAllocator() {}
};

// The parts of the library's vector that this file uses.
template <class T, class Allocator> struct VectorBase {
    struct Impl : public Allocator {
        Impl() : start(0), finish(0), endOfStorage(0) {}

        T *start;
        T *finish;
        T *endOfStorage;
    };

    ~VectorBase() { deallocate(impl.start, impl.endOfStorage - impl.start); }
    void deallocate(T *pointer, unsigned int)
    {
        if (pointer)
            CustomFree(pointer, 0);
    }

    Impl impl;
};

template <class T> inline void destroyRange(T *first, T *last)
{
}

template <class T, class Allocator = GameAllocator<T> > struct GameVector : public VectorBase<T, Allocator> {
    ~GameVector() { destroyRange(this->impl.start, this->impl.finish); }
    unsigned int size() const { return this->impl.finish - this->impl.start; }
    T &operator[](unsigned int index) { return *(this->impl.start + index); }
};

struct CollisionBodyDef {
    CollisionBodyDef();
    ~CollisionBodyDef();

    b2BodyDef body;
    b2Vec2 unknown_34;
    GameVector<b2FixtureDef *> fixtures;
};

CollisionBodyDef::CollisionBodyDef()
    : unknown_34(0.0f, 0.0f)
{
}

CollisionBodyDef::~CollisionBodyDef()
{
    Box2DUserInfo *info = static_cast<Box2DUserInfo *>(body.userData);
    body.userData = 0;
    delete info;
    for (unsigned int i = 0; i < fixtures.size(); ++i) {
        delete fixtures[i]->shape;
        delete fixtures[i];
    }
}
