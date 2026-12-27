// FLAGS: -O3 -fno-strict-aliasing -fsigned-char

// Stream operators and the C interface of DataSharing.

struct _jclass;
typedef _jclass *jclass;
struct _JNIEnv;

namespace std {

// Only a stand-in for the library string: one pointer, not trivially copyable.
class string {
public:
    string(const string &other);
    ~string();

private:
    char *m_data;
};

}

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
        if (count < size())
            _M_erase_at_end(_M_start + count);
        else
            _M_fill_insert(_M_finish, count - size(), value);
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

template<class T, class Allocator>
inline unsigned int vector<T, Allocator>::size() const
{
    return _M_finish - _M_start;
}

inline const unsigned int &max(const unsigned int &a, const unsigned int &b)
{
    return a < b ? b : a;
}

void __throw_length_error(const char *message) __attribute__((noreturn));

}

struct DataSharing {
    static void init(jclass type);
    static void setSharedValue(const char *key, const char *value);
    static std::string getSharedValue(const char *key);
    static void deleteSharedValue(const char *key);
    static bool isSharedValue(const char *key);
};

extern "C" {

void DataSharing_setSharedValue(const char *key, const char *value)
{
    DataSharing::setSharedValue(key, value);
}

std::string DataSharing_getSharedValue(const char *key)
{
    return DataSharing::getSharedValue(key);
}

void DataSharing_deleteSharedValue(const char *key)
{
    DataSharing::deleteSharedValue(key);
}

bool DataSharing_isSharedValue(const char *key)
{
    return DataSharing::isSharedValue(key);
}

void Java_com_gameloft_android_ANMP_GloftG4HM_DataSharing_nativeInit(_JNIEnv *, jclass type)
{
    DataSharing::init(type);
}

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

template <> WriteStream &operator<<(WriteStream &stream, const float &value)
{
    stream.writeValue(value);
    return stream;
}

template <> ReadStream &operator>>(ReadStream &stream, float &value)
{
    stream.readValue(value);
    return stream;
}

template <> WriteStream &operator<<(WriteStream &stream, const unsigned char &value)
{
    stream.writeValue(value);
    return stream;
}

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

template <> ReadStream &operator>>(ReadStream &stream, bool &value)
{
    unsigned char data;
    stream.read(&data, 1);
    value = data != 0;
    return stream;
}

template <> WriteStream &operator<<(WriteStream &stream, const bool &value)
{
    unsigned char data = value ? 255 : 0;
    stream.write(&data, 1);
    return stream;
}

struct Box2DUserInfo {
    Box2DUserInfo() : m_unknown_00(0), m_unknown_04(0), m_unknown_08(0), m_unknown_0c(0), m_unknown_10(0) {}

    int m_unknown_00;
    float m_unknown_04;
    float m_unknown_08;
    int m_unknown_0c;
    int m_unknown_10;
};

template <> WriteStream &operator<<(WriteStream &stream, const Box2DUserInfo &info)
{
    stream << info.m_unknown_04 << info.m_unknown_08 << info.m_unknown_0c;
    return stream;
}

template <> ReadStream &operator>>(ReadStream &stream, Box2DUserInfo &info)
{
    stream >> info.m_unknown_04 >> info.m_unknown_08 >> info.m_unknown_0c;
    return stream;
}

struct SCollisionVertexIndex {
    SCollisionVertexIndex() : m_unknown_00(0), m_unknown_02(0), m_unknown_04(0), m_unknown_06(0), m_unknown_08(false) {}

    unsigned short m_unknown_00;
    unsigned short m_unknown_02;
    unsigned short m_unknown_04;
    unsigned short m_unknown_06;
    bool m_unknown_08;
    unsigned char m_unknown_09;  // Copied but neither set nor stored.
};

template <> WriteStream &operator<<(WriteStream &stream, const SCollisionVertexIndex &index)
{
    stream << index.m_unknown_00;
    stream << index.m_unknown_02;
    stream << index.m_unknown_04;
    stream << index.m_unknown_06;
    stream << index.m_unknown_08;
    return stream;
}

template <> ReadStream &operator>>(ReadStream &stream, SCollisionVertexIndex &index)
{
    stream >> index.m_unknown_00;
    stream >> index.m_unknown_02;
    stream >> index.m_unknown_04;
    stream >> index.m_unknown_06;
    stream >> index.m_unknown_08;
    return stream;
}

struct SegmentHandle {
    int m_unknown_00;
    int m_unknown_04;
};

template <> WriteStream &operator<<(WriteStream &stream, const SegmentHandle &handle)
{
    stream << handle.m_unknown_04;
    return stream;
}

template <> ReadStream &operator>>(ReadStream &stream, SegmentHandle &handle)
{
    handle.m_unknown_00 = stream.m_unknown_04;
    stream >> handle.m_unknown_04;
    return stream;
}

#define SOURCE_FILE "e:\\HRP\\GangstarRio\\project_vs2008/../sources/Batching/ReadWriteStream.cpp"

typedef std::vector<SCollisionVertexIndex, GameAllocator<SCollisionVertexIndex> > IndexVector;

namespace std {

// Retail keeps this one out of line.
template <> unsigned int IndexVector::size() const;

template <>
inline unsigned int IndexVector::_M_check_len(unsigned int count, const char *message) const
{
    if (max_size() - size() < count)
        std::__throw_length_error(message);
    const unsigned int length = size() + std::max(size(), count);
    return (length < size() || length > max_size()) ? max_size() : length;
}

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

// The stored shape types.
enum { STORED_NONE, STORED_CIRCLE, STORED_POLYGON };

template <> WriteStream &operator<<(WriteStream &stream, const b2FixtureDef &fixture)
{
    unsigned char type = STORED_NONE;
    if (fixture.shape->m_type == b2Shape::e_circle) {
        const b2CircleShape *circle = static_cast<const b2CircleShape *>(fixture.shape);
        type = STORED_CIRCLE;
        stream << type << circle->m_radius << circle->m_p.x << circle->m_p.y << circle->m_unknown_14
               << circle->m_unknown_18;
    } else if (fixture.shape->m_type == b2Shape::e_polygon) {
        const b2PolygonShape *polygon = static_cast<const b2PolygonShape *>(fixture.shape);
        type = STORED_POLYGON;
        stream << type << polygon->m_vertexCount;
        for (int i = 0; i < polygon->m_vertexCount; ++i) {
            stream.writeValue(polygon->m_vertices[i].x);
            stream.writeValue(polygon->m_vertices[i].y);
            stream.writeValue(polygon->m_extents[i]);
            stream.writeValue(polygon->m_extents[i + polygon->m_vertexCount]);
        }
    }
    stream << fixture.density << fixture.restitution << fixture.filter.categoryBits << fixture.filter.maskBits;
    return stream;
}

template <> WriteStream &operator<<(WriteStream &stream, const CollisionBodyDef &definition)
{
    stream << definition.body.angle << definition.body.position.x << definition.body.position.y;
    bool hasInfo = definition.body.userData != 0;
    stream << hasInfo;
    if (hasInfo)
        stream << *definition.body.userData;
    int count = definition.fixtures.size();
    stream << count;
    if (count != 0) {
        for (int i = 0; i < count; ++i)
            stream << *definition.fixtures[i];
    }
    return stream;
}

template <> WriteStream &operator<<(WriteStream &stream, const SSegmentExt &segment)
{
    const unsigned short first = segment.m_unknown_00;
    const unsigned short second = segment.m_unknown_02;
    stream << first;
    stream << second;
    stream << segment.handle;
    bool hasCollision = segment.collision != 0;
    stream << hasCollision;
    if (hasCollision)
        stream << *segment.collision;
    bool hasIndices = segment.indices.begin() != segment.indices.end();
    stream << hasIndices;
    if (hasIndices) {
        unsigned short count = segment.indices.end() - segment.indices.begin();
        stream << count;
        for (unsigned int i = 0; i < count; ++i)
            stream << segment.indices[i];
    }
    return stream;
}
