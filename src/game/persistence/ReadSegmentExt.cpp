// FLAGS: -O3 -fno-strict-aliasing -fsigned-char

// Reads a segment of the map with its collision body and vertex indices.

#define GAME_VECTOR_GROWTH
#include "../core/LibraryContainers.h"

inline void *operator new(size_t size, const char *file, int line) { return CustomAlloc(size, file, line, 1); }

// Returns the value with its bytes in reverse order.
template <class T> inline T swapBytes(T value)
{
    T result;
    const unsigned char *source = (const unsigned char *)&value;
    unsigned char *target = (unsigned char *)&result + sizeof(T);
    for (unsigned int i = 0; i < sizeof(T); ++i)
        *--target = *source++;
    return result;
}

template <> inline unsigned short swapBytes(unsigned short value)
{
    return (value >> 8) | (value << 8);
}

template <> inline unsigned int swapBytes(unsigned int value)
{
    return (value >> 24) | (value << 24) | ((value & 0x00ff0000) >> 8) | ((value & 0x0000ff00) << 8);
}

template <> inline int swapBytes(int value)
{
    return swapBytes((unsigned int)value);
}

template <> inline float swapBytes(float value)
{
    int bits = swapBytes(*(int *)&value);
    return *(float *)&bits;
}

class WriteStream {
public:
    virtual int write(const void *data, unsigned int size) = 0;

    template <class T> void writeValue(const T &source)
    {
        T value = source;
        if (m_isSwapped)
            value = swapBytes(value);
        write(&value, sizeof(T));
    }

    bool m_isSwapped;
};

class ReadStream {
public:
    virtual int read(void *data, unsigned int size) = 0;

    template <class T> void readValue(T &value)
    {
        read(&value, sizeof(T));
        if (m_isSwapped)
            value = swapBytes(value);
    }

    int m_unknown_04;
    bool m_isSwapped;
};

template <class T> WriteStream &operator<<(WriteStream &stream, const T &value);
template <class T> ReadStream &operator>>(ReadStream &stream, T &value);

template <> WriteStream &operator<<(WriteStream &stream, const float &value);

template <> ReadStream &operator>>(ReadStream &stream, float &value);

template <> WriteStream &operator<<(WriteStream &stream, const unsigned char &value);

template <> inline WriteStream &operator<<(WriteStream &stream, const int &value)
{
    stream.writeValue(value);
    return stream;
}

template <> inline ReadStream &operator>>(ReadStream &stream, int &value)
{
    stream.readValue(value);
    return stream;
}

template <> inline WriteStream &operator<<(WriteStream &stream, const unsigned short &value)
{
    stream.writeValue(value);
    return stream;
}

template <> inline ReadStream &operator>>(ReadStream &stream, unsigned short &value)
{
    stream.readValue(value);
    return stream;
}

template <> inline ReadStream &operator>>(ReadStream &stream, unsigned char &value)
{
    stream.readValue(value);
    return stream;
}

template <> ReadStream &operator>>(ReadStream &stream, bool &value);

template <> WriteStream &operator<<(WriteStream &stream, const bool &value);

struct Box2DUserInfo {
    Box2DUserInfo() : m_unknown_00(0), m_unknown_04(0), m_unknown_08(0), m_unknown_0c(0), m_unknown_10(0) {}

    int m_unknown_00;
    float m_unknown_04;
    float m_unknown_08;
    int m_unknown_0c;
    int m_unknown_10;
};

template <> WriteStream &operator<<(WriteStream &stream, const Box2DUserInfo &info);

template <> ReadStream &operator>>(ReadStream &stream, Box2DUserInfo &info);

struct SCollisionVertexIndex {
    SCollisionVertexIndex() : m_unknown_00(0), m_unknown_02(0), m_unknown_04(0), m_unknown_06(0), m_unknown_08(false) {}

    unsigned short m_unknown_00;
    unsigned short m_unknown_02;
    unsigned short m_unknown_04;
    unsigned short m_unknown_06;
    bool m_unknown_08;
    unsigned char m_unknown_09;  // Copied but neither set nor stored.
};

template <> WriteStream &operator<<(WriteStream &stream, const SCollisionVertexIndex &index);

template <> ReadStream &operator>>(ReadStream &stream, SCollisionVertexIndex &index);

struct SegmentHandle {
    int m_unknown_00;
    int m_unknown_04;
};

template <> WriteStream &operator<<(WriteStream &stream, const SegmentHandle &handle);

template <> ReadStream &operator>>(ReadStream &stream, SegmentHandle &handle);

#define SOURCE_FILE "e:\\HRP\\GangstarRio\\project_vs2008/../sources/Batching/ReadWriteStream.cpp"

typedef std::vector<SCollisionVertexIndex, GameAllocator<SCollisionVertexIndex> > IndexVector;

namespace std {

// Retail keeps this one out of line.
template <> unsigned int IndexVector::size() const;

}

// Box2D 2.1: altered partial declarations.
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
struct b2Vec2 {
    b2Vec2() {}
    b2Vec2(float x, float y) : x(x), y(y) {}
    void Set(float newX, float newY) { x = newX; y = newY; }

    float x;
    float y;
};

class b2Shape {
public:
    enum Type { e_circle, e_polygon };

    b2Shape() {}
    virtual ~b2Shape() {}

    Type m_type;
    float m_radius;
};

class b2CircleShape : public b2Shape {
public:
    b2CircleShape()
    {
        m_type = e_circle;
        m_radius = 0.0f;
        m_p.Set(0.0f, 0.0f);
    }
    virtual ~b2CircleShape();

    b2Vec2 m_p;
    float m_unknown_14;
    float m_unknown_18;
};

class b2PolygonShape : public b2Shape {
public:
    b2PolygonShape()
    {
        m_type = e_polygon;
        m_radius = 0.01f;
        m_vertexCount = 0;
        m_centroid.Set(0.0f, 0.0f);
    }
    virtual ~b2PolygonShape();

    void Set(const b2Vec2 *vertices, int count, const float *extents);

    b2Vec2 m_centroid;
    b2Vec2 m_vertices[8];
    float m_extents[8];  // Two for each vertex, meaning unknown. Specific to this game.
    int m_vertexCount;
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
        unknown_34.Set(0.0f, 0.0f);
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
    Box2DUserInfo *userData;
    float inertiaScale;
    b2Vec2 unknown_34;  // Not part of the published Box2D 2.1 definition.
};

struct CollisionBodyDef {
    CollisionBodyDef();
    ~CollisionBodyDef();

    b2BodyDef body;
    std::vector<b2FixtureDef *, GameAllocator<b2FixtureDef *> > fixtures;
};

struct SSegmentExt {
    unsigned short m_unknown_00;
    unsigned short m_unknown_02;
    IndexVector indices;
    SegmentHandle handle;
    int m_unknown_18;
    CollisionBodyDef *collision;
};

template <> ReadStream &operator>>(ReadStream &stream, CollisionBodyDef &definition);

// The stored shape types.
enum { STORED_NONE, STORED_CIRCLE, STORED_POLYGON };

template <> WriteStream &operator<<(WriteStream &stream, const b2FixtureDef &fixture);

template <> WriteStream &operator<<(WriteStream &stream, const CollisionBodyDef &definition);

template <> WriteStream &operator<<(WriteStream &stream, const SSegmentExt &segment);

namespace std {
// The library moves plain data as one block. _M_insert_aux never takes this branch here, but its form decides how
// GCC numbers the variables of the other one.
template <>
inline SCollisionVertexIndex *copy_backward(SCollisionVertexIndex *first, SCollisionVertexIndex *last, SCollisionVertexIndex *result)
{
    const int count = last - first;
    __builtin_memmove(result - count, first, sizeof(SCollisionVertexIndex) * count);
    return result - count;
}
}

template <> ReadStream &operator>>(ReadStream &stream, SSegmentExt &segment)
{
    unsigned short first = 0;
    unsigned short second = 0;
    stream >> first;
    stream >> second;
    stream >> segment.handle;
    segment.m_unknown_00 = first;
    segment.m_unknown_02 = second;
    bool hasCollision;
    stream >> hasCollision;
    if (hasCollision) {
        CollisionBodyDef *collision = new (SOURCE_FILE, 258) CollisionBodyDef;
        segment.collision = collision;
        stream >> *collision;
    }
    bool hasIndices;
    stream >> hasIndices;
    if (hasIndices) {
        unsigned short count;
        stream >> count;
        for (unsigned int i = 0; i < count; ++i) {
            SCollisionVertexIndex index;
            stream >> index;
            segment.indices.push_back(index);
        }
    }
    return stream;
}
