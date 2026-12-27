// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// NONMATCHING: setMesh: 25 of 715 words; the size and all instructions agree, but the
// block for a null mesh buffer stands two blocks earlier than in retail.
//
// CollisionMesh::setMesh, apart from the rest of the class because it needs the
// mesh classes of the engine and the growing half of the vector.
// Adapted from gangstar-mv-decomp src/game/world/PhysicAttributes.cpp; offsets,
// reference counting and containers follow Rio.

#include <float.h>
#include <stddef.h>

void CustomFree(void *memory, int pool);
void *CustomAlloc(size_t size);

extern "C" void __assert2(const char *file, int line, const char *function, const char *condition);
extern "C" void *memmove(void *destination, const void *source, size_t size);

inline void *operator new(size_t, void *place) throw() { return place; }

namespace glf {
class Console {
public:
    static void Println(const char *format, ...);
};
}

template <class T>
class GameAllocator {
};

namespace __gnu_cxx {
template <typename Iterator, typename Container>
class __normal_iterator {
public:
    explicit __normal_iterator(const Iterator &position) : current(position) {}
    const Iterator &base() const { return current; }

private:
    Iterator current;
};

template <typename Iterator, typename Container>
inline int operator-(const __normal_iterator<Iterator, Container> &left,
                     const __normal_iterator<Iterator, Container> &right)
{
    return left.base() - right.base();
}
}

namespace std {
// The parts of libstdc++'s vector that are used here, in the shape of GCC 4.4.
template <class T, class Alloc>
class vector {
public:
    typedef __gnu_cxx::__normal_iterator<T *, vector> iterator;

    iterator begin() { return iterator(start); }
    iterator end() { return iterator(finish); }
    size_t size() const { return finish - start; }
    void clear()
    {
        if (size() != 0)
            finish = start;
    }
    void push_back(const T &value)
    {
        if (finish != endOfStorage) {
            construct(finish, value);
            ++finish;
        } else {
            _M_insert_aux(end(), value);
        }
    }

private:
    static void construct(T *place, const T &value) { new (static_cast<void *>(place)) T(value); }
    static T *copy(T *first, T *last, T *result)
    {
        for (; first != last; ++first, ++result)
            construct(result, *first);
        return result;
    }
    static void destroy(T *first, T *last)
    {
        for (; first != last; ++first)
            first->~T();
    }
    static T *allocate(size_t count)
    {
        return count != 0 ? static_cast<T *>(CustomAlloc(count * sizeof(T))) : 0;
    }
    size_t _M_check_len(size_t count, const char *message) const;
    // The first branch is dead where push_back inlines this function, but it
    // affects how the compiler treats the rest.
    void _M_insert_aux(iterator position, const T &value)
    {
        if (finish != endOfStorage) {
            construct(finish, *(finish - 1));
            ++finish;
            const T copied = value;
            memmove(position.base() + 1, position.base(), (finish - 2 - position.base()) * sizeof(T));
            *position.base() = copied;
            return;
        }
        const size_t length = _M_check_len(1, "vector::_M_insert_aux");
        const size_t before = position - begin();
        T *newStart = allocate(length);
        construct(newStart + before, value);
        T *newFinish = copy(start, position.base(), newStart);
        ++newFinish;
        newFinish = copy(position.base(), finish, newFinish);
        destroy(start, finish);
        if (start)
            CustomFree(start, 0);
        start = newStart;
        finish = newFinish;
        endOfStorage = newStart + length;
    }

    T *start;
    T *finish;
    T *endOfStorage;
};
}

namespace boost {
template <class T>
class intrusive_ptr {
public:
    intrusive_ptr(T *pointer) : px(pointer)
    {
        if (px)
            px->grab();
    }
    template <class U>
    intrusive_ptr(const intrusive_ptr<U> &other) : px(other.get())
    {
        if (px)
            px->grab();
    }
    intrusive_ptr(const intrusive_ptr &other) : px(other.px)
    {
        if (px)
            px->grab();
    }
    ~intrusive_ptr()
    {
        if (px)
            px->drop();
    }

    T *get() const { return px; }
    T *operator->() const
    {
        if (!px)
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__, "px != 0");
        return px;
    }

private:
    T *px;
};
}

namespace glitch {
class IReferenceCounted {
public:
    virtual ~IReferenceCounted();
    // Called before the deletion; the name is inferred.
    virtual void onZeroReferences() const;

    void grab() const { __sync_add_and_fetch(&references, 1); }
    void drop() const
    {
        if (__sync_sub_and_fetch(&references, 1) == 0) {
            onZeroReferences();
            delete this;
        }
    }

private:
    mutable int references;
};

namespace core {
template <class T>
class vector3d {
public:
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d<T> &other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d<T> &operator=(const vector3d<T> &other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }

    T X, Y, Z;
};

template <class T>
class aabbox3d {
public:
    void addInternalPoint(T x, T y, T z)
    {
        if (x > MaxEdge.X)
            MaxEdge.X = x;
        if (y > MaxEdge.Y)
            MaxEdge.Y = y;
        if (z > MaxEdge.Z)
            MaxEdge.Z = z;
        if (x < MinEdge.X)
            MinEdge.X = x;
        if (y < MinEdge.Y)
            MinEdge.Y = y;
        if (z < MinEdge.Z)
            MinEdge.Z = z;
    }
    void addInternalPoint(const vector3d<T> &point) { addInternalPoint(point.X, point.Y, point.Z); }

    vector3d<T> MinEdge;
    vector3d<T> MaxEdge;
};
}

namespace video {
// Partial layout.
class IBuffer : public IReferenceCounted {
public:
    unsigned char *data;
};

// Partial layout. Names are inferred.
struct SVertexStream {
    boost::intrusive_ptr<IBuffer> buffer;
    unsigned int offset;
    unsigned char unknown_08[6];
    unsigned short stride;
};

// Partial layout. The streams follow the object.
class CVertexStreams {
public:
    ~CVertexStreams();
    const SVertexStream *begin() const { return reinterpret_cast<const SVertexStream *>(this + 1); }
    void grab() const { __sync_add_and_fetch(&references, 1); }
    void drop() const
    {
        if (__sync_sub_and_fetch(&references, 1) == 0)
            delete this;
    }

    mutable int references;
    int unknown_04;
    unsigned int vertexCount;
    unsigned char unknown_0c[8];
};
}

namespace scene {
// Partial layout. Member names are inferred.
class CMeshBuffer : public IReferenceCounted {
public:
    boost::intrusive_ptr<const video::CVertexStreams> getVertexStreams() const { return streams; }
    unsigned int getVertexCount() const { return getVertexStreams()->vertexCount; }

    boost::intrusive_ptr<video::CVertexStreams> streams;
    boost::intrusive_ptr<video::IBuffer> indexBuffer;
    unsigned int indexOffset;
    int indexCount;
    unsigned char unknown_18[10];
    unsigned short primitiveType;
};

class IMesh : public IReferenceCounted {
public:
    virtual void unknown_08();
    virtual unsigned int getMeshBufferCount() const;
    virtual boost::intrusive_ptr<CMeshBuffer> getMeshBuffer(int index) const;
};
}
}

typedef glitch::core::vector3d<float> Vector3;
typedef std::vector<Vector3, GameAllocator<Vector3> > PositionVector;

// A compiler clone of resize(0), not named in retail; the name is inferred.
void clearPositions(PositionVector &positions, const Vector3 &filler);

class CollisionMesh {
public:
    void setMesh(boost::intrusive_ptr<glitch::scene::IMesh> mesh);

public:
    struct Triangle {
        Triangle(int first, int second, int third) : a(first), b(second), c(third) {}
        int a, b, c;
    };

    PositionVector vertices;
    PositionVector transformed;
    std::vector<Triangle, GameAllocator<Triangle> > triangles;
    glitch::core::aabbox3d<float> box;
};

// Reads positions from the first vertex stream.
class PositionReader {
public:
    PositionReader(const glitch::video::SVertexStream *source)
        : stream(source), data(reinterpret_cast<const Vector3 *>(source->buffer->data + source->offset))
    {
    }
    const Vector3 &operator[](int i) const
    {
        return *reinterpret_cast<const Vector3 *>(reinterpret_cast<const char *>(data) + stream->stride * static_cast<unsigned int>(i));
    }

private:
    const glitch::video::SVertexStream *stream;
    const Vector3 *data;
};

// Reads the 16-bit indices of a triangle list.
class IndexReader {
public:
    IndexReader(const glitch::scene::CMeshBuffer *source)
        : data(reinterpret_cast<const unsigned short *>(source->indexBuffer->data + source->indexOffset))
    {
    }
    const unsigned short &operator[](int i) const { return data[i]; }

private:
    const unsigned short *data;
};

// The compiler inlines the iterator difference late, as in retail, only when it has
// several callers. This function stands in for the other callers and is not in retail.
int unusedUser(PositionVector::iterator *p)
{
    int n = 0;
    n += p[0] - p[1];
    n += p[1] - p[2];
    n += p[2] - p[3];
    n += p[3] - p[4];
    n += p[4] - p[5];
    n += p[5] - p[6];
    n += p[6] - p[7];
    n += p[7] - p[8];
    n += p[8] - p[9];
    n += p[9] - p[10];
    n += p[10] - p[11];
    n += p[11] - p[12];
    return n;
}
template int __gnu_cxx::operator-(const std::vector<CollisionMesh::Triangle, GameAllocator<CollisionMesh::Triangle> >::iterator &, const std::vector<CollisionMesh::Triangle, GameAllocator<CollisionMesh::Triangle> >::iterator &);
// Reads the vertices, the triangles and the bounding box; the last buffer wins.
void CollisionMesh::setMesh(boost::intrusive_ptr<glitch::scene::IMesh> mesh)
{
    const int bufferCount = mesh->getMeshBufferCount();
    for (int i = 0; i < bufferCount; ++i) {
        boost::intrusive_ptr<const glitch::scene::CMeshBuffer> buffer(mesh->getMeshBuffer(i));
        const int indexCount = buffer->indexCount;
        const int vertexCount = buffer->getVertexCount();
        int triangleCount = 0;
        switch (buffer->primitiveType) {
        case 6:
            triangleCount = indexCount / 3;
            break;
        default:
            glf::Console::Println("\t UNHANDLED COLLISION PRIMITIVE TYPE\n");
            break;
        }
        clearPositions(vertices, Vector3());
        clearPositions(transformed, Vector3());
        triangles.clear();
        const IndexReader indices(buffer.get());
        const PositionReader positions(buffer->getVertexStreams()->begin());
        box.MaxEdge = Vector3(-FLT_MAX, -FLT_MAX, -FLT_MAX);
        box.MinEdge = Vector3(FLT_MAX, FLT_MAX, FLT_MAX);
        for (int j = 0; j < vertexCount; ++j) {
            vertices.push_back(positions[j]);
            transformed.push_back(positions[j]);
            box.addInternalPoint(positions[j]);
        }
        for (int j = 0; j < triangleCount; ++j) {
            Triangle triangle(indices[j * 3], indices[j * 3 + 1], indices[j * 3 + 2]);
            triangles.push_back(triangle);
        }
    }
}
