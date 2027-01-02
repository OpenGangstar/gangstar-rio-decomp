// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// ASprite::Renderer::AppendQuad. Other functions of the class are in the files here whose names begin with ASprite.
//
// IBuffer::unmap sets the flags of the changed buffer in the same form as IBuffer::setChanged in GPSDraw.cpp: one
// compound assignment for each case, with the new bits in a const unsigned char. That decides the registers.
//
// Adapted from gangstar-mv-decomp src/game/rendering/ASprite.cpp, which follows gangstar-wch-decomp. Rio counts
// references atomically and checks smart pointers with assertions. Names of engine members and slots are inferred
// from use.

extern "C" void __assert2(const char* file, int line, const char* function, const char* condition);

namespace glitch {

inline void atomicIncrement(int* value) { __sync_add_and_fetch(value, 1); }
inline int atomicDecrement(int* value) { return __sync_sub_and_fetch(value, 1); }

class IReferenceCounted {
public:
    virtual ~IReferenceCounted();
    virtual void onRelease();               // slot 2, called before the deletion

    mutable int ReferenceCounter;           // +4
};

inline void intrusive_ptr_add_ref(const IReferenceCounted* object) { atomicIncrement(&object->ReferenceCounter); }
inline void intrusive_ptr_release(const IReferenceCounted* object)
{
    if (atomicDecrement(&object->ReferenceCounter) == 0) {
        const_cast<IReferenceCounted*>(object)->onRelease();
        delete object;
    }
}

namespace core {
template<class T> struct position2d {
    T X, Y;
};
template<class T> struct rect {
    position2d<T> UpperLeftCorner;
    position2d<T> LowerRightCorner;
};
template<class T> struct vector2d {
    vector2d& operator=(const vector2d& other) { X = other.X; Y = other.Y; return *this; }
    void set(T nx, T ny) { X = nx; Y = ny; }
    T X, Y;
};
template<class T> struct vector3d {
    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d& operator=(const vector3d& other) { X = other.X; Y = other.Y; Z = other.Z; return *this; }
    void set(T nx, T ny, T nz) { X = nx; Y = ny; Z = nz; }
    T X, Y, Z;
};
} // namespace core

namespace video {

struct SColor {
    SColor(unsigned char red, unsigned char green, unsigned char blue, unsigned char alpha)
        : r(red), g(green), b(blue), a(alpha)
    {
    }
    unsigned char r, g, b, a;
} __attribute__((aligned(4)));

enum E_BUFFER_MAP_ACCESS { EBMA_WRITE = 4 };

class IBuffer : public IReferenceCounted {
public:
    virtual void reset(unsigned int size, void* data, bool own);
    virtual void slot4();
    virtual void slot5();
    virtual void slot6();
    virtual void unmapImpl();               // slot 7
    void* map(E_BUFFER_MAP_ACCESS access, unsigned int offset = 0, unsigned int size = 0xffffffff);

    // Ends one of up to 31 nested mappings; the last one marks the data as changed.
    void unmap()
    {
        if (static_cast<unsigned int>(mapState & 31) <= 1) {
            if (flags & 64) {
                unmapImpl();
            } else if (static_cast<unsigned int>(mapState) >> 5 > 2 && usage != 4) {
                const unsigned char changed = flags & 16 ? 0 : 4;
                if (data)
                    flags |= changed | 2;
                else
                    flags |= changed;
            }
            mapState = 0;
        } else {
            mapState = ((mapState & 31) - 1) | (mapState & ~31);
        }
    }

private:
    void* data;                             // +8
    unsigned char unknown12[13];
    unsigned char usage;                    // +25
    unsigned char flags;                    // +26
    unsigned char mapState;                 // +27: count in bits 0-4, access in bits 5-7
};

} // namespace video
} // namespace glitch

namespace boost {

template<class T>
class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
    intrusive_ptr(T* p) : px(p)
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    intrusive_ptr(const intrusive_ptr& other) : px(other.px)
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    ~intrusive_ptr()
    {
        if (px)
            intrusive_ptr_release(px);
    }

    T* operator->() const
    {
        px != 0 ? (void)0
                : __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__,
                            "px != 0");
        return px;
    }
    T* get() const { return px; }

private:
    T* px;
};

} // namespace boost

namespace glitch {
namespace video {

namespace detail {
template<class AccessType, AccessType Access>
class SMapBufferBase {
public:
    explicit SMapBufferBase(const boost::intrusive_ptr<IBuffer>& buffer)
        : Buffer(buffer), Data(buffer->map(Access))
    {
    }
    ~SMapBufferBase()
    {
        if (Data)
            Buffer->unmap();
    }
    void* get() const { return Data; }

private:
    boost::intrusive_ptr<IBuffer> Buffer;
    void* Data;
};
} // namespace detail

template<class AccessType, AccessType Access>
class SMapBuffer : public detail::SMapBufferBase<AccessType, Access> {
public:
    explicit SMapBuffer(const boost::intrusive_ptr<IBuffer>& buffer)
        : detail::SMapBufferBase<AccessType, Access>(buffer)
    {
    }
};

class ITexture;
class CMaterial;

struct SVertexStream {
    boost::intrusive_ptr<IBuffer> buffer;   // +0
    unsigned int offset;                    // +4
    unsigned short unknown8;
    unsigned short valueType;               // +10
    unsigned short componentCount;          // +12
    unsigned short stride;                  // +14
};

// The streams follow the object in memory.
class CVertexStreams {
public:
    SVertexStream* getStreams() { return reinterpret_cast<SVertexStream*>(this + 1); }

private:
    int referenceCounter;                   // +0
    unsigned char unknown4[16];
};

} // namespace video
} // namespace glitch

class ASprite {
public:
    class Renderer {
    public:
        virtual ~Renderer();
        void AppendQuad(const glitch::core::rect<int>& destination,
                        const glitch::core::rect<int>& source,
                        const glitch::video::SColor& color);

    private:
        boost::intrusive_ptr<glitch::video::ITexture> m_texture;        // +4
        boost::intrusive_ptr<glitch::video::CMaterial> m_material;      // +8
        float m_inverseWidth;                                                 // +12
        float m_inverseHeight;                                                 // +16
        boost::intrusive_ptr<glitch::video::CVertexStreams> m_streams;  // +20
        int m_vertexCount;                                              // +24
    };
};

// These two declarations stand for the constructors of Renderer, the other callers of both operators in retail's file:
// GCC then expands the operators late. Beside the constructors, in nonmatching/rendering/ASpriteUnit.cpp, the function
// also matches without them. Retail has shared copies of both operators (0x3f48b0 and 0x3f4b54).
extern template glitch::video::IBuffer* boost::intrusive_ptr<glitch::video::IBuffer>::operator->() const;
extern template glitch::video::CVertexStreams* boost::intrusive_ptr<glitch::video::CVertexStreams>::operator->() const;

// Maps the renderer's vertex buffer for writing and appends two triangles (six 24-byte
// vertices) for a destination rectangle, with texture coordinates scaled from the
// source rectangle. Vertex 3 repeats vertex 2 field by field, reusing the converted
// left edge.
namespace {
struct QuadVertex {
    glitch::core::vector3d<float> Pos;
    glitch::core::vector2d<float> TCoords;
    glitch::video::SColor Color;
};
} // namespace

void ASprite::Renderer::AppendQuad(const glitch::core::rect<int>& destination,
                                   const glitch::core::rect<int>& source,
                                   const glitch::video::SColor& color)
{
    const float u0 = source.UpperLeftCorner.X * m_inverseWidth;
    const float v0 = source.UpperLeftCorner.Y * m_inverseHeight;
    const float u1 = source.LowerRightCorner.X * m_inverseWidth;
    const float v1 = source.LowerRightCorner.Y * m_inverseHeight;

    boost::intrusive_ptr<glitch::video::IBuffer> buffer(m_streams->getStreams()[0].buffer);
    glitch::video::SMapBuffer<glitch::video::E_BUFFER_MAP_ACCESS,
                              glitch::video::EBMA_WRITE> map(buffer);
    QuadVertex* vertices = static_cast<QuadVertex*>(map.get()) + m_vertexCount;
    m_vertexCount += 6;

    vertices[0].Pos.set(destination.LowerRightCorner.X, destination.LowerRightCorner.Y, 0);
    vertices[0].TCoords.set(u1, v1);
    vertices[0].Color = color;
    vertices[1].Pos.set(destination.LowerRightCorner.X, destination.UpperLeftCorner.Y, 0);
    vertices[1].TCoords.set(u1, v0);
    vertices[1].Color = color;
    const float left = destination.UpperLeftCorner.X;
    vertices[2].Pos.set(left, destination.LowerRightCorner.Y, 0);
    vertices[2].TCoords.set(u0, v1);
    vertices[2].Color = color;
    vertices[3].Pos.X = left;
    vertices[3].Pos.Y = vertices[2].Pos.Y;
    vertices[3].Pos.Z = vertices[2].Pos.Z;
    vertices[3].TCoords = vertices[2].TCoords;
    vertices[3].Color = vertices[2].Color;
    vertices[4] = vertices[1];
    vertices[5].Pos.set(destination.UpperLeftCorner.X, destination.UpperLeftCorner.Y, 0);
    vertices[5].TCoords.set(u0, v0);
    vertices[5].Color = color;
}
