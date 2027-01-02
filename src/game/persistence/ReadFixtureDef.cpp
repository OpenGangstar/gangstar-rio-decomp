// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-tree-dominator-opts

// Reads a collision shape. Apart from globals.cpp because of -fno-tree-dominator-opts. That flag is
// fitted: only the matching bytes support it. Without it GCC reads the stored type once, before the
// test for swapped bytes, where retail reads it in both branches (920 bytes against 928).

void *CustomAlloc(unsigned int size);
void *CustomAlloc(unsigned int size, const char *file, int line, int hint);
void CustomFree(void *memory, int type);

inline void *operator new(unsigned int, void *place) throw() { return place; }
inline void *operator new(unsigned int size, const char *file, int line) { return CustomAlloc(size, file, line, 1); }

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

// The separate copies of this and of readValue make GCC inline them late, which gives the block order of retail.
// Stand-in for callers elsewhere in the retail file: without used ReadStream& operator>><b2FixtureDef> does not match.
template <> __attribute__((used)) inline unsigned int swapBytes(unsigned int value)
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

class ReadStream {
public:
    virtual int read(void *data, unsigned int size) = 0;

    // Stand-in for callers elsewhere in the retail file: without used ReadStream& operator>><b2FixtureDef> does not match.
    template <class T> __attribute__((used)) void readValue(T &value)
    {
        read(&value, sizeof(T));
        if (m_isSwapped)
            value = swapBytes(value);
    }

    int m_unknown_04;
    bool m_isSwapped;
};

template <class T> ReadStream &operator>>(ReadStream &stream, T &value);

template <> ReadStream &operator>>(ReadStream &stream, float &value);

template <> inline ReadStream &operator>>(ReadStream &stream, int &value)
{
    stream.readValue(value);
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

#define SOURCE_FILE "e:\\HRP\\GangstarRio\\project_vs2008/../sources/Batching/ReadWriteStream.cpp"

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

// The stored shape types.
enum { STORED_NONE, STORED_CIRCLE, STORED_POLYGON };

template <> ReadStream &operator>>(ReadStream &stream, b2FixtureDef &fixture)
{
    unsigned char type = STORED_NONE;
    stream >> type;
    if (type == STORED_CIRCLE) {
        b2CircleShape *circle = new (SOURCE_FILE, 121) b2CircleShape;
        stream >> circle->m_radius >> circle->m_p.x >> circle->m_p.y >> circle->m_unknown_14 >> circle->m_unknown_18;
        fixture.shape = circle;
    } else if (type == STORED_POLYGON) {
        b2PolygonShape *polygon = new (SOURCE_FILE, 128) b2PolygonShape;
        stream >> polygon->m_vertexCount;
        b2Vec2 vertices[4];
        float extents[8];
        for (int i = 0; i < polygon->m_vertexCount; ++i) {
            stream.readValue(vertices[i].x);
            stream.readValue(vertices[i].y);
            stream.readValue(extents[i]);
            stream.readValue(extents[i + polygon->m_vertexCount]);
        }
        polygon->Set(vertices, polygon->m_vertexCount, extents);
        fixture.shape = polygon;
    }
    stream >> fixture.density >> fixture.restitution >> fixture.filter.categoryBits >> fixture.filter.maskBits;
    return stream;
}
