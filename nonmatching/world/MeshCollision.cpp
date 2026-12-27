// FLAGS: -O3 -fsigned-char -fno-strict-aliasing -fno-early-inlining
// Reused from gangstar-mv-decomp (src/game/world/MeshCollision.cpp) and adapted to Rio.
// Partial views; only the members used here are named.

extern "C" void __assert2(const char* file, int line, const char* function, const char* expression);

int atomicAdd(volatile int* value, int amount); // Unnamed in retail (0x386c40); name inferred.

namespace glitch {

class IReferenceCounted {
public:
    virtual ~IReferenceCounted();
    virtual void onDelete();
    void grab() const { atomicAdd(&ReferenceCounter, 1); }

private:
    mutable int ReferenceCounter;
};

template<class T> inline void intrusive_ptr_add_ref(const T* object)
{
    const IReferenceCounted* counted = object;
    if (object) {
        if (counted)
            counted->grab();
    }
}
void intrusive_ptr_release(const IReferenceCounted* object);

namespace core {
float reciprocal_squareroot(float value);

template<class T> inline const T& min_(const T& a, const T& b) { return a < b ? a : b; }
template<class T> inline const T& max_(const T& a, const T& b) { return a < b ? b : a; }

template<class T> class vector3d {
public:
    T X, Y, Z;
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d<T>& operator=(const vector3d<T>& other) { X = other.X; Y = other.Y; Z = other.Z; return *this; }
    vector3d<T> operator-(const vector3d<T>& other) const { return vector3d<T>(X - other.X, Y - other.Y, Z - other.Z); }
    vector3d<T>& operator*=(const T v) { X *= v; Y *= v; Z *= v; return *this; }
    vector3d<T>& normalize()
    {
        T length = X * X + Y * Y + Z * Z;
        if (length != 0)
            *this *= reciprocal_squareroot(length);
        return *this;
    }
    T getLengthSQ() const { return X * X + Y * Y + Z * Z; }
    T getDistanceFromSQ(const vector3d<T>& other) const
    {
        return vector3d<T>(X - other.X, Y - other.Y, Z - other.Z).getLengthSQ();
    }
};

template<class T> class line3d {
public:
    line3d(const line3d& other) : start(other.start), end(other.end) {}
    vector3d<T> start;
    vector3d<T> end;
};

template<class T> class triangle3d {
public:
    triangle3d(const vector3d<T>& a, const vector3d<T>& b, const vector3d<T>& c)
        : pointA(a), pointB(b), pointC(c) {}
    triangle3d() {} void set(const vector3d<T>& a, const vector3d<T>& b, const vector3d<T>& c) { pointA = a; pointB = b; pointC = c; }
    bool getIntersectionWithLine(const vector3d<T>& linePoint, const vector3d<T>& lineVect,
        vector3d<T>& outIntersection) const;
    vector3d<T> pointA;
    vector3d<T> pointB;
    vector3d<T> pointC;
};

template<class T> class CMatrix4 {
public:
    CMatrix4()
    {
        definitelyIdentityMatrix = false;
        makeIdentity();
    }
    CMatrix4<T>& makeIdentity();
    bool getInverse(CMatrix4<T>& out) const;
    void transformVect(vector3d<T>& vect) const
    {
        T vector[3];
        vector[0] = vect.X * M[0] + vect.Y * M[4] + vect.Z * M[8] + M[12];
        vector[1] = vect.X * M[1] + vect.Y * M[5] + vect.Z * M[9] + M[13];
        vector[2] = vect.X * M[2] + vect.Y * M[6] + vect.Z * M[10] + M[14];
        vect.X = vector[0];
        vect.Y = vector[1];
        vect.Z = vector[2];
    }

private:
    T M[16];
    bool definitelyIdentityMatrix;
};
typedef CMatrix4<float> matrix4;
}
}

namespace boost {
template<class T>
class intrusive_ptr {
public:
    intrusive_ptr(T* p) : px(p)
    {
        intrusive_ptr_add_ref(px);
    }
    template<class U>
    intrusive_ptr(const intrusive_ptr<U>& other) : px(other.get())
    {
        intrusive_ptr_add_ref(px);
    }
    intrusive_ptr(const intrusive_ptr& other) : px(other.px)
    {
        intrusive_ptr_add_ref(px);
    }
    ~intrusive_ptr()
    {
        if (px)
            intrusive_ptr_release(px);
    }
    T* operator->() const
    {
        if (!(px != 0))
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__, "px != 0");
        return px;
    }
    T* get() const { return px; }
    T& operator*() const { return *px; }

private:
    T* px;
};
}

namespace glitch {
namespace video {
enum E_BUFFER_READ_MAP_ACCESS { EBRMA_READ = 1 };

class IBuffer : public IReferenceCounted {
public:
    void* map(E_BUFFER_READ_MAP_ACCESS access) const;
    void unmap() const;

};

struct SVertexStream {
    boost::intrusive_ptr<IBuffer> Buffer;
    unsigned int Offset;
    unsigned char unknown8[6];
    unsigned short Stride;         // +14
};

class CVertexStreams {
public:
    unsigned char unknown0[20];
    const SVertexStream* getPositionStream() const
    {
        return reinterpret_cast<const SVertexStream*>(this + 1);
    }
};
}

namespace scene {
class IMeshBuffer : public IReferenceCounted {
public:
    boost::intrusive_ptr<video::CVertexStreams> VertexStreams; // +8
    boost::intrusive_ptr<video::IBuffer> IndexBuffer;          // +12
    unsigned int IndexOffset;             // +16
    unsigned int VertexCount;             // +20
};

class IMesh : public IReferenceCounted {
public:
    virtual void method12() const;
    virtual unsigned int getMeshBufferCount() const;                       // +16
    virtual boost::intrusive_ptr<IMeshBuffer> getMeshBuffer(unsigned int i) const; // +20
};

class ISceneNode : public IReferenceCounted {
public:
    virtual void method12() const;
    virtual void method16() const;
    virtual void method20() const;
    virtual void method24() const;
    virtual void method28() const;
    virtual void method32() const;
    virtual void method36() const;
    virtual void method40() const;
    virtual void method44() const;
    virtual void method48() const;
    virtual void method52() const;
    virtual void method56() const;
    virtual void method60() const;
    virtual void method64() const;
    virtual void method68() const;
    virtual void method72() const;
    virtual void method76() const;
    virtual const core::matrix4& getAbsoluteTransformation() const; // +80
};
}
}

class MeshCollision {
public:
    MeshCollision(const glitch::scene::IMesh* mesh, const glitch::scene::ISceneNode* node);
    bool isRayCollideMesh(const glitch::core::line3d<float>& input) const;
    bool checkCollision(const glitch::core::triangle3d<float>& triangle,
                        const glitch::core::line3d<float>& line) const;

private:
    const glitch::scene::ISceneNode* node;                              // +0
    const glitch::scene::IMesh* mesh;                                   // +4
    mutable float lowerX, upperX, lowerY, upperY, lowerZ, upperZ;       // +8
    mutable float lengthSquared;                                        // +32
    mutable glitch::core::vector3d<float> rayDirection;                 // +36
};

static inline void unmapIndices(const unsigned char* indices, const boost::intrusive_ptr<const glitch::scene::IMeshBuffer>& buffer)
{
    if (indices)
        buffer->IndexBuffer->unmap();
}

static inline void unmapVertices(const unsigned char* vertices, const glitch::video::SVertexStream* stream)
{
    if (vertices)
        stream->Buffer->unmap();
}

// The access takes an unsigned index; the triangle loop counts with an int.
static inline const glitch::core::vector3d<float>& vertexAt(
    const unsigned char* vertices, const glitch::video::SVertexStream* stream, unsigned int index)
{
    return *reinterpret_cast<const glitch::core::vector3d<float>*>(vertices + stream->Stride * index);
}

// Right size, 10 of 421 words differ, all of them stack slots: the five hoisted addresses for the assertions of
// "meshRef" and "buffer" lie at sp + 28 to sp + 44. Retail gives the two of "buffer" the lowest slots, this source
// the three of "meshRef". GCC orders the slots by use frequency and all five tie at 53 here, so retail must have
// counted the null block of "buffer" slightly higher (90 to 99 instead of 89).
// The form of intrusive_ptr_add_ref decides the place of that block: the base pointer has to be taken before the test,
// and the converting constructor must not test it as well. The helper at the end of the loop moves the four unmap
// assertions into retail's order. Tried on the slots: 48 forms of add_ref and the constructors, 45 of the unmap calls
// and the return, 32 of result types and flags.
// Moves the ray into mesh space, caches its bounds, direction and squared length, then tests every
// vertex triple of each mesh buffer's position stream.
bool MeshCollision::isRayCollideMesh(const glitch::core::line3d<float>& input) const
{
    using namespace glitch::core;
    using namespace glitch::video;
    matrix4 inverse;
    node->getAbsoluteTransformation().getInverse(inverse);
    line3d<float> line(input);
    inverse.transformVect(line.start);
    inverse.transformVect(line.end);
    lowerX = min_(line.start.X, line.end.X);
    upperX = max_(line.start.X, line.end.X);
    lowerY = min_(line.start.Y, line.end.Y);
    upperY = max_(line.start.Y, line.end.Y);
    lowerZ = min_(line.start.Z, line.end.Z);
    upperZ = max_(line.start.Z, line.end.Z);
    rayDirection = (line.end - line.start).normalize();
    lengthSquared = line.start.getDistanceFromSQ(line.end);

    const unsigned int bufferCount = mesh->getMeshBufferCount();
    boost::intrusive_ptr<const glitch::scene::IMesh> meshRef(mesh);
    for (unsigned int b = 0; b < bufferCount; ++b) {
        boost::intrusive_ptr<const glitch::scene::IMeshBuffer> buffer(meshRef->getMeshBuffer(b));
        const unsigned char* indices = static_cast<const unsigned char*>(
            buffer->IndexBuffer->map(EBRMA_READ)) + buffer->IndexOffset;
        CVertexStreams* streams = buffer->VertexStreams.operator->();
        const SVertexStream* positions = streams->getPositionStream();
        const unsigned char* vertices = static_cast<const unsigned char*>(
            positions->Buffer->map(EBRMA_READ)) + positions->Offset;
        const unsigned int vertexCount = buffer->VertexCount;
        for (int i = 0; i < vertexCount; i += 3) {
            const vector3d<float>& a =
                vertexAt(vertices, positions, i + 2);
            const vector3d<float>& b =
                vertexAt(vertices, positions, i + 1);
            const vector3d<float>& c =
                vertexAt(vertices, positions, i);
            triangle3d<float> triangle(a, b, c);
            if (checkCollision(triangle, line)) {
                if (vertices)
                    positions->Buffer->unmap();
                if (indices)
                    buffer->IndexBuffer->unmap();
                return true;
            }
        }
        unmapVertices(vertices, positions);
        unmapIndices(indices, buffer);
    }
    return false;
}
