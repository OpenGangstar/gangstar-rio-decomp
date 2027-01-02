// FLAGS: -O3 -fno-strict-aliasing -fsigned-char

// Reads a body and its fixtures. Apart from globals.cpp because the block order depends on the
// separate copy of size(), which makes GCC inline it late.

void *CustomAlloc(unsigned int size);
void *CustomAlloc(unsigned int size, const char *file, int line, int hint);
void CustomFree(void *memory, int type);

inline void *operator new(unsigned int, void *place) throw() { return place; }
inline void *operator new(unsigned int size, const char *file, int line) { return CustomAlloc(size, file, line, 1); }

template<class T> class GameAllocator {
public:
    T *allocate(unsigned int count) { return static_cast<T *>(CustomAlloc(count * sizeof(T))); }
    void deallocate(T *pointer) { CustomFree(pointer, 0); }
    void construct(T *pointer, const T &value) { new (pointer) T(value); }
};

// The parts of the GCC 4.4 vector used here.
namespace std {

template<class T> class Iterator {
public:
    Iterator(T *current) : current(current) {}
    T &operator*() const { return *current; }
    Iterator &operator++()
    {
        ++current;
        return *this;
    }
    bool operator!=(const Iterator &other) const { return current != other.current; }

private:
    T *current;
};

template<class T, class Allocator> class vector : private Allocator {
public:
    vector() : _M_start(0), _M_finish(0), _M_end_of_storage(0) {}
    ~vector() { _M_deallocate(_M_start); }

    unsigned int size() const;
    T *begin() const { return _M_start; }
    T *end() const { return _M_finish; }
    T &operator[](unsigned int index) const { return _M_start[index]; }
    void clear() { _M_erase_at_end(_M_start); }

    void push_back(const T &value)
    {
        if (_M_finish != _M_end_of_storage) {
            this->construct(_M_finish, value);
            ++_M_finish;
        } else {
            _M_insert_aux(_M_finish, value);
        }
    }

    void resize(unsigned int count, T value = T())
    {
        const unsigned int current = size();
        if (count < current)
            _M_erase_at_end(_M_start + count);
        else
            _M_fill_insert(_M_finish, count - current, value);
    }

private:
    unsigned int max_size() const { return 0xffffffffu / sizeof(T); }
    unsigned int _M_check_len(unsigned int count, const char *message) const;

    T *_M_allocate(unsigned int count) { return count != 0 ? this->allocate(count) : 0; }
    void _M_deallocate(T *pointer)
    {
        if (pointer)
            this->deallocate(pointer);
    }
    void _M_erase_at_end(T *position) { _M_finish = position; }

    T *_M_move(T *first, T *last, T *result)
    {
        for (; first != last; ++first, ++result)
            this->construct(result, *first);
        return result;
    }

    void _M_fill(T *first, unsigned int count, const T &value)
    {
        for (; count > 0; --count, ++first)
            this->construct(first, value);
    }

    void _M_insert_aux(T *position, const T &value)
    {
        if (_M_finish != _M_end_of_storage) {
            this->construct(_M_finish, *(_M_finish - 1));
            ++_M_finish;
            T copy = value;
            for (T *last = _M_finish - 2; last != position; --last)
                *last = *(last - 1);
            *position = copy;
        } else {
            const unsigned int length = _M_check_len(1, "vector::_M_insert_aux");
            const unsigned int before = position - _M_start;
            T *start = _M_allocate(length);
            this->construct(start + before, value);
            T *finish = _M_move(_M_start, position, start);
            ++finish;
            finish = _M_move(position, _M_finish, finish);
            _M_deallocate(_M_start);
            _M_start = start;
            _M_finish = finish;
            _M_end_of_storage = start + length;
        }
    }

    void _M_fill_insert(T *position, unsigned int count, const T &value)
    {
        if (count == 0)
            return;
        if (static_cast<unsigned int>(_M_end_of_storage - _M_finish) >= count) {
            // Only insertion at the end is needed here.
            T copy = value;
            _M_fill(_M_finish, count, copy);
            _M_finish += count;
        } else {
            const unsigned int length = _M_check_len(count, "vector::_M_fill_insert");
            const unsigned int before = position - _M_start;
            T *start = _M_allocate(length);
            _M_fill(start + before, count, value);
            T *finish = _M_move(_M_start, position, start);
            finish += count;
            finish = _M_move(position, _M_finish, finish);
            _M_deallocate(_M_start);
            _M_start = start;
            _M_finish = finish;
            _M_end_of_storage = start + length;
        }
    }

    T *_M_start;
    T *_M_finish;
    T *_M_end_of_storage;
};

// Stand-in for callers elsewhere in the retail file: without used ReadStream& operator>><CollisionBodyDef> does not match.
template<class T, class Allocator>
__attribute__((used)) inline unsigned int vector<T, Allocator>::size() const
{
    return _M_finish - _M_start;
}

inline const unsigned int &max(const unsigned int &a, const unsigned int &b)
{
    return a < b ? b : a;
}

void __throw_length_error(const char *message) __attribute__((noreturn));

}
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

struct Box2DUserInfo {
    Box2DUserInfo() : m_unknown_00(0), m_unknown_04(0), m_unknown_08(0), m_unknown_0c(0), m_unknown_10(0) {}

    int m_unknown_00;
    float m_unknown_04;
    float m_unknown_08;
    int m_unknown_0c;
    int m_unknown_10;
};

template <> ReadStream &operator>>(ReadStream &stream, Box2DUserInfo &info);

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

template <> ReadStream &operator>>(ReadStream &stream, b2FixtureDef &fixture);

struct CollisionBodyDef {
    CollisionBodyDef();
    ~CollisionBodyDef();

    b2BodyDef body;
    std::vector<b2FixtureDef *, GameAllocator<b2FixtureDef *> > fixtures;
};

template <> ReadStream &operator>>(ReadStream &stream, CollisionBodyDef &definition)
{
    definition.body = b2BodyDef();
    stream >> definition.body.angle >> definition.body.position.x >> definition.body.position.y;
    bool hasInfo;
    stream >> hasInfo;
    if (hasInfo) {
        Box2DUserInfo *info = new (SOURCE_FILE, 166) Box2DUserInfo;
        stream >> *info;
        definition.body.userData = info;
    }
    int count;
    stream >> count;
    definition.fixtures.resize(count);
    for (int i = 0; i < count; ++i) {
        b2FixtureDef *fixture = new (SOURCE_FILE, 178) b2FixtureDef;
        stream >> *fixture;
        definition.fixtures[i] = fixture;
    }
    return stream;
}
