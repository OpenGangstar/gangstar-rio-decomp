// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Adapted from gangstar-mv-decomp src/game/rendering/ASprite.cpp, which follows
// gangstar-wch-decomp. The record tables are Miami's. Rio moves members, counts
// references atomically and checks smart pointers with assertions. Names of
// engine members and slots are inferred from use.
// Section offsets of the ASpriteData blob: +32 modules, +36 rectangles,
// +40 frames, +44 frame modules, +48 animations, +52 animation frames.
// Virtual functions carry the names and parameters of retail's vtables. Return types are not part of those names: they
// are inferred, and void may also stand for an unknown one.
// An empty enum stands for one whose values this file does not need.

extern "C" void* memcpy(void* destination, const void* source, unsigned int size);
extern "C" void* memset(void* destination, int value, unsigned int size);
extern "C" int strcmp(const char* left, const char* right);
extern "C" char* strstr(const char* haystack, const char* needle);
extern "C" char* strncpy(char* destination, const char* source, unsigned int size);
extern "C" char* strcat(char* destination, const char* source);
extern "C" void __assert2(const char* file, int line, const char* function, const char* condition);
extern "C" unsigned int strcspn(const char* string, const char* reject);

void* CustomAlloc(unsigned int size, const char* filename, int line, int category);

inline void* operator new(unsigned int size, const char* filename, int line, int category)
{
    return CustomAlloc(size, filename, line, category);
}

void operator delete(void*) throw();

namespace boost {
template<bool B, class T = void>
struct enable_if_c {
    typedef T type;
};
template<class T>
struct enable_if_c<false, T> {};
template<class Cond, class T = void>
struct enable_if : public enable_if_c<Cond::value, T> {};

template<class T> class intrusive_ptr;
} // namespace boost

// ---------------------------------------------------------------------------
// glitch and boost views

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

template<class T>
class ISharedMemoryBlockHeader {};

namespace collada {
class CColladaFactory;
}

namespace scene {
class CMeshBuffer : public IReferenceCounted {
};
} // namespace scene

namespace core {
template<class T> struct position2d {
    position2d(T x, T y) : X(x), Y(y) {}
    T X, Y;
};
template<class T> struct dimension2d {
    dimension2d(T width, T height) : Width(width), Height(height) {}
    T Width, Height;
};
template<class T> struct rect {
    rect(T x, T y, T x2, T y2) : UpperLeftCorner(x, y), LowerRightCorner(x2, y2) {}
    rect(const position2d<T>& pos, const dimension2d<T>& size)
        : UpperLeftCorner(pos.X, pos.Y), LowerRightCorner(pos.X + size.Width, pos.Y + size.Height)
    {
    }
    T getWidth() const { return LowerRightCorner.X - UpperLeftCorner.X; }
    T getHeight() const { return LowerRightCorner.Y - UpperLeftCorner.Y; }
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
// Column-major 4x4 matrix; it is constructed as the identity.
template<class T> class CMatrix4 {
public:
    // The engine's own copies of the constructors (0x48375c, 0x4f86a4) clear the flag first.
    CMatrix4() : definitelyIdentityMatrix(false) { makeIdentity(); }
    void makeIdentity()
    {
        memset(M, 0, sizeof(M));
        M[15] = M[10] = M[5] = M[0] = T(1);
        definitelyIdentityMatrix = true;
    }
    T& operator[](unsigned int index)
    {
        definitelyIdentityMatrix = false;
        return M[index];
    }
    // The two products below have the shape of the engine's own out-of-line copies,
    // CMatrix4Base<float>::setbyproduct_nocheck (0x3e02d4) and multEq (0x3e0760).
    CMatrix4& setbyproduct_nocheck(const CMatrix4& first, const CMatrix4& second);
    CMatrix4& multEq(const CMatrix4& other)
    {
        if (!other.definitelyIdentityMatrix) {
            if (definitelyIdentityMatrix)
                return *this = other;
            CMatrix4 temp(*this);
            setbyproduct_nocheck(temp, other);
        }
        return *this;
    }
    CMatrix4& operator*=(const CMatrix4& other) { return multEq(other); }

private:
    T M[16];
    bool definitelyIdentityMatrix;          // +64
};

template<class T>
inline CMatrix4<T>& CMatrix4<T>::setbyproduct_nocheck(const CMatrix4<T>& first, const CMatrix4<T>& second)
{
    M[0] = first.M[0] * second.M[0] + first.M[4] * second.M[1] + first.M[8] * second.M[2] + first.M[12] * second.M[3];
    M[1] = first.M[1] * second.M[0] + first.M[5] * second.M[1] + first.M[9] * second.M[2] + first.M[13] * second.M[3];
    M[2] = first.M[2] * second.M[0] + first.M[6] * second.M[1] + first.M[10] * second.M[2] + first.M[14] * second.M[3];
    M[3] = first.M[3] * second.M[0] + first.M[7] * second.M[1] + first.M[11] * second.M[2] + first.M[15] * second.M[3];

    M[4] = first.M[0] * second.M[4] + first.M[4] * second.M[5] + first.M[8] * second.M[6] + first.M[12] * second.M[7];
    M[5] = first.M[1] * second.M[4] + first.M[5] * second.M[5] + first.M[9] * second.M[6] + first.M[13] * second.M[7];
    M[6] = first.M[2] * second.M[4] + first.M[6] * second.M[5] + first.M[10] * second.M[6] + first.M[14] * second.M[7];
    M[7] = first.M[3] * second.M[4] + first.M[7] * second.M[5] + first.M[11] * second.M[6] + first.M[15] * second.M[7];

    M[8] = first.M[0] * second.M[8] + first.M[4] * second.M[9] + first.M[8] * second.M[10] + first.M[12] * second.M[11];
    M[9] = first.M[1] * second.M[8] + first.M[5] * second.M[9] + first.M[9] * second.M[10] + first.M[13] * second.M[11];
    M[10] = first.M[2] * second.M[8] + first.M[6] * second.M[9] + first.M[10] * second.M[10] + first.M[14] * second.M[11];
    M[11] = first.M[3] * second.M[8] + first.M[7] * second.M[9] + first.M[11] * second.M[10] + first.M[15] * second.M[11];

    M[12] = first.M[0] * second.M[12] + first.M[4] * second.M[13] + first.M[8] * second.M[14] + first.M[12] * second.M[15];
    M[13] = first.M[1] * second.M[12] + first.M[5] * second.M[13] + first.M[9] * second.M[14] + first.M[13] * second.M[15];
    M[14] = first.M[2] * second.M[12] + first.M[6] * second.M[13] + first.M[10] * second.M[14] + first.M[14] * second.M[15];
    M[15] = first.M[3] * second.M[12] + first.M[7] * second.M[13] + first.M[11] * second.M[14] + first.M[15] * second.M[15];
    definitelyIdentityMatrix = false;
    return *this;
}

// Inferred: another file holds the instantiation, so GCC inlines the product only after the
// estimates of the caller, as retail's stack slots show.
extern template CMatrix4<float>& CMatrix4<float>::setbyproduct_nocheck(
    const CMatrix4<float>& first, const CMatrix4<float>& second);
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
enum E_MATERIAL_TYPE { EMT_SPRITE = 8 };
enum E_SHADER_PARAMETER_TYPE { ESPT_TEXTURE = 2 };
enum E_INDEX_TYPE { EIT_NONE = 0xff };
enum E_TRANSFORMATION_STATE { ETS_WORLD = 0 };
enum E_PRIMITIVE_TYPE { EPT_TRIANGLES = 6 };

class IBuffer : public IReferenceCounted {
public:
    virtual void reset(unsigned int size, void* data, bool own);
    virtual void bindImpl(unsigned int, unsigned int);
    virtual void unbindImpl(unsigned int, unsigned int);
    virtual void mapImpl(unsigned int) const;
    virtual void unmapImpl();               // slot 7
    void* map(E_BUFFER_MAP_ACCESS access, unsigned int offset = 0, unsigned int size = 0xffffffff);

    // Ends one of up to 31 nested mappings; the last one marks the data as changed.
    void unmap()
    {
        if (static_cast<unsigned int>(mapState & 31) <= 1) {
            if (flags & 64) {
                unmapImpl();
            } else if (static_cast<unsigned int>(mapState) >> 5 > 2 && usage != 4) {
                unsigned int changed = flags & 16 ? 0 : 4;
                unsigned int state = flags;
                if (data)
                    state |= 2;
                changed |= state;
                flags = changed;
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

class ITexture : public IReferenceCounted {
public:
    int getWidth() const { return width; }
    int getHeight() const { return height; }

private:
    unsigned char unknown8[24 - 8];
    int width;                              // +24
    int height;                             // +28
    unsigned char unknown32[48];

public:
    ITexture* unknown80;                    // +80, kept alive during the removal below
    void removeFromTextureManager() const;
};

inline void intrusive_ptr_add_ref(const ITexture* texture) { atomicIncrement(&texture->ReferenceCounter); }
void intrusive_ptr_release(const ITexture* texture);

class CMaterial;
class CVertexAttributeMap;
class CDriverBinding;
class CVertexStreams;

void intrusive_ptr_add_ref(CMaterial* material);
void intrusive_ptr_release(CMaterial* material);
void intrusive_ptr_add_ref(const CVertexStreams* streams);
void intrusive_ptr_release(const CVertexStreams* streams);

} // namespace video
} // namespace glitch

namespace boost {

template<class T>
class intrusive_ptr {
    typedef intrusive_ptr this_type;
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
    template<class U>
    intrusive_ptr(const intrusive_ptr<U>& other) : px(other.get())
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    ~intrusive_ptr()
    {
        if (px)
            intrusive_ptr_release(px);
    }

    intrusive_ptr& operator=(T* rhs)
    {
        T* old = px;
        px = rhs;
        if (old != 0)
            intrusive_ptr_release(old);
        return *this;
    }

    intrusive_ptr& operator=(const intrusive_ptr& other)
    {
        this_type(other).swap(*this);
        return *this;
    }
    void swap(intrusive_ptr& other)
    {
        T* temporary = px;
        px = other.px;
        other.px = temporary;
    }

    operator bool() const { return px != 0; }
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

template<class T>
inline bool operator==(const intrusive_ptr<T>& a, const intrusive_ptr<T>& b)
{
    return a.get() == b.get();
}

} // namespace boost

// Out of line here: retail calls this destructor for short-lived texture pointers.
namespace boost {
template<> intrusive_ptr<glitch::video::ITexture>::~intrusive_ptr();
}

namespace glitch {
namespace video {
enum E_ANTIALIASING_SETTING {};
enum E_BLEND_EQUATION {};
enum E_BLEND_FACTOR {};
enum E_COMPARE_FUNC {};
enum E_FACE_SIDE {};
enum E_FACE_WINDING {};
enum E_PIXEL_FORMAT { EPF_12 = 12, EPF_43 = 43 };
enum E_TEXTURE_CUBE_MAP_FACE {};
}
}
namespace glitch {
namespace core {
template <class T> class aabbox3d;
template <class T> class triangle3d;
}
namespace video {
class IRenderBuffer;
class IRenderTarget;
}
}

namespace glitch {
namespace video {

// The texture manager holds one reference, so the last user removes the texture there.
inline void intrusive_ptr_release(const ITexture* texture)
{
    if (atomicDecrement(&texture->ReferenceCounter) == 0) {
        delete texture;
    } else if (texture->ReferenceCounter == 1) {
        boost::intrusive_ptr<ITexture> keep(texture->unknown80);
        texture->removeFromTextureManager();
    }
}

// Uncertain: retail expands the release of a stored texture pointer in place, but calls the
// destructor of the pointer inside that release. This class stands for the expanded form.
class TextureHandle {
public:
    TextureHandle() : px(0) {}
    TextureHandle(ITexture* texture) : px(texture)
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    TextureHandle(const boost::intrusive_ptr<ITexture>& other) : px(other.get())
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    TextureHandle(const TextureHandle& other) : px(other.px)
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    ~TextureHandle()
    {
        if (px)
            intrusive_ptr_release(px);
    }
    TextureHandle& operator=(ITexture* rhs)
    {
        ITexture* old = px;
        px = rhs;
        if (old)
            intrusive_ptr_release(old);
        return *this;
    }
    operator bool() const { return px != 0; }
    ITexture* get() const { return px; }
    ITexture* operator->() const { return pointer().operator->(); }
    boost::intrusive_ptr<ITexture>& pointer() { return reinterpret_cast<boost::intrusive_ptr<ITexture>&>(*this); }
    const boost::intrusive_ptr<ITexture>& pointer() const
    {
        return reinterpret_cast<const boost::intrusive_ptr<ITexture>&>(*this);
    }

private:
    ITexture* px;
};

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

class CTextureManager {
public:
    boost::intrusive_ptr<ITexture> getTexture(const char* name, const char* alias = 0);
    void removeTexture(boost::intrusive_ptr<ITexture>& texture);
};

class CMaterialRenderer {
public:
    unsigned short getParameterID(E_SHADER_PARAMETER_TYPE type, unsigned short index, bool unknown = false) const;
};

namespace detail {
template<class T>
struct SIsValidSetMaterialParamaterOverload {
    static const bool value = true;
};
template<class Material, class Header>
class IMaterialParameters {
public:
    template<class T>
    typename boost::enable_if<SIsValidSetMaterialParamaterOverload<T>, bool>::type
    setParameter(unsigned short id, unsigned int index, const T& value);
};
} // namespace detail

class CMaterial
    : public detail::IMaterialParameters<CMaterial, ISharedMemoryBlockHeader<CMaterial> > {
public:
    ~CMaterial();
    const boost::intrusive_ptr<CMaterialRenderer>& getMaterialRenderer() const { return renderer; }
    void removeFromRootSceneNode() const;
    unsigned char getTechnique() const;

    int referenceCount;                     // +0

private:
    boost::intrusive_ptr<CMaterialRenderer> renderer;  // +4
};

inline void intrusive_ptr_add_ref(CMaterial* material)
{
    atomicIncrement(&material->referenceCount);
}

inline void intrusive_ptr_release(CMaterial* material)
{
    if (material->referenceCount == 2)
        material->removeFromRootSceneNode();
    if (atomicDecrement(&material->referenceCount) == 0)
        delete material;
}

class CMaterialRendererManager {
public:
    boost::intrusive_ptr<CMaterial> createMaterialInstance(E_MATERIAL_TYPE type, collada::CColladaFactory* factory = 0);
};

struct SVertexStream {
    boost::intrusive_ptr<IBuffer> buffer;   // +0
    unsigned int offset;                    // +4
    unsigned short unknown8;
    unsigned short valueType;               // +10
    unsigned short componentCount;          // +12
    unsigned short stride;                  // +14
};

struct SVertexStreamData {
    SVertexStreamData(const boost::intrusive_ptr<IBuffer>& buffer, unsigned int offset,
                      unsigned int valueType, unsigned short componentCount,
                      unsigned short stride)
        : buffer(buffer), offset(offset), valueType(valueType),
          componentCount(componentCount), stride(stride)
    {
    }

    boost::intrusive_ptr<IBuffer> buffer;   // +0
    unsigned int offset;                    // +4
    unsigned int valueType;                 // +8
    unsigned short componentCount;          // +12
    unsigned short stride;                  // +14
};

class CVertexStreams {
public:
    ~CVertexStreams();
    void updateHomogeneityInternal(bool force);
    void setStream(unsigned int index, const SVertexStreamData& data)
    {
        attachStream(streams + index, data);
    }
    void attachStream(SVertexStream* target, const SVertexStreamData& data)
    {
        SVertexStream& stream = *target;
        stream.buffer = data.buffer;
        stream.offset = data.offset;
        stream.valueType = data.valueType;
        stream.componentCount = data.componentCount;
        stream.stride = data.stride;
        updateHomogeneityInternal(false);
    }
    static boost::intrusive_ptr<CVertexStreams> allocate(unsigned char streamCount,
                                                         unsigned int attributes);

    int referenceCounter;                   // +0
    unsigned int unknown4;
    unsigned int vertexCount;               // +8
    unsigned int unknown12;
    unsigned int unknown16;
    SVertexStream streams[3];               // +20
};

inline void intrusive_ptr_add_ref(const CVertexStreams* streams)
{
    atomicIncrement(&const_cast<CVertexStreams*>(streams)->referenceCounter);
}

// Shared by the const and the non-const holders. The storage comes from allocate(), so the
// last release destroys the object and frees it itself.
inline void intrusive_ptr_release(const CVertexStreams* streams)
{
    if (atomicDecrement(&const_cast<CVertexStreams*>(streams)->referenceCounter) == 0) {
        streams->~CVertexStreams();
        ::operator delete(const_cast<CVertexStreams*>(streams));
    }
}

struct CPrimitiveStream {
    CPrimitiveStream(const boost::intrusive_ptr<IBuffer>& indexBuffer, unsigned int indexOffset,
                     unsigned int indexCount, unsigned int vertexStart, unsigned int vertexEnd,
                     E_INDEX_TYPE indexType, E_PRIMITIVE_TYPE primitiveType)
        : IndexBuffer(indexBuffer), IndexOffset(indexOffset), IndexCount(indexCount),
          VertexStart(vertexStart), VertexEnd(vertexEnd), IndexType(indexType),
          PrimitiveType(primitiveType) {}

    boost::intrusive_ptr<IBuffer> IndexBuffer;  // +0
    unsigned int IndexOffset;                   // +4
    unsigned int IndexCount;                    // +8
    unsigned int VertexStart;                   // +12
    unsigned int VertexEnd;                     // +16
    unsigned short IndexType;                   // +20
    unsigned short PrimitiveType;               // +22
};

// Slot names are inferred from use; the unnamed ones are placeholders. The inline
// three-argument draw is the overload whose out-of-line copies retail keeps in other
// units (IVideoDriver::draw(...).clone.1, .2 and .5): it adds the null mesh buffer.
class IVideoDriver {
public:
    virtual ~IVideoDriver();  virtual void onDelete(); virtual bool beginScene();
    virtual bool endScene();
    virtual void beginScene2D();
    virtual void endScene2D();
    virtual void draw3DLine(const core::vector3d<float> &, const core::vector3d<float> &, SColor);
    virtual void draw3DLines(core::vector3d<float> *, unsigned short *, SColor *, unsigned int, unsigned int);
    virtual void draw3DTriangle(const core::triangle3d<float> &, SColor);
    virtual void draw3DBox(const core::aabbox3d<float> &, SColor);
    virtual void draw2DLine(const core::vector2d<int> &, const core::vector2d<int> &, SColor);
    virtual void draw2DLines(core::vector2d<int> *, unsigned short *, SColor *, unsigned int, unsigned int);
    virtual void draw2DRectangle(const core::rect<int> &, const core::rect<int> &, const SColor *,
                                 const core::rect<int> *);
    virtual void draw(const boost::intrusive_ptr<const CVertexStreams>& streams,
                      const CPrimitiveStream& primitives, CDriverBinding** binding,
                      const boost::intrusive_ptr<const scene::CMeshBuffer>& meshBuffer);   // slot 14
    virtual unsigned int getDriverType() const;
    virtual void getMaximalPrimitiveCount() const;
    virtual void checkDriverReset();
    virtual void getColorFormat() const;
    virtual void setTransform(E_TRANSFORMATION_STATE state,
                              const core::CMatrix4<float>& transform);              // slot 19
    virtual void getTransform(E_TRANSFORMATION_STATE) const; virtual void restoreShadowState();
    virtual boost::intrusive_ptr<IBuffer> createBuffer(int type, int usage, unsigned int size,
                                                       void* data, bool own);   // slot 22
    virtual void setMaxTextureSize(const core::dimension2d<int> &);
    virtual void createFrameBuffer(const core::dimension2d<int> &, void *);
    virtual boost::intrusive_ptr<IRenderBuffer> createRenderBuffer(const core::dimension2d<int> &size,
                                                                   E_PIXEL_FORMAT format);
    virtual void createRenderTarget(const boost::intrusive_ptr<ITexture> &, unsigned int, E_ANTIALIASING_SETTING);
    virtual void createMultipleRenderTarget(E_ANTIALIASING_SETTING);
    virtual bool pushRenderTarget(const boost::intrusive_ptr<IRenderTarget> &target);
    virtual boost::intrusive_ptr<IReferenceCounted> popRenderTarget();
    virtual void onResize(const core::dimension2d<int> &);
    virtual void createScreenShot();
    virtual void captureFramebufferImpl(const boost::intrusive_ptr<ITexture> &, const core::vector2d<int> &,
                                        const core::rect<int> &, unsigned char, E_TEXTURE_CUBE_MAP_FACE, bool);
    virtual void setOption(unsigned int option, bool enabled);                  // slot 33
    virtual void swapBuffers(int); virtual void clearBuffers(int buffers); virtual void removeUnused();
    virtual void getBlendEnable() const;
    virtual void setBlendEnable(bool);
    virtual void getBlendColor() const;
    virtual void setBlendColor(SColor);
    virtual void getBlendEquation() const;
    virtual void setBlendEquation(E_BLEND_EQUATION);
    virtual void getBlendFunc(E_BLEND_FACTOR &, E_BLEND_FACTOR &) const;
    virtual void setBlendFunc(E_BLEND_FACTOR, E_BLEND_FACTOR);
    virtual void getColorMask(bool &, bool &, bool &, bool &) const;
    virtual void setColorMask(bool, bool, bool, bool);
    virtual void getClearColor() const;
    virtual unsigned int setClearColor(SColor color);
    virtual void getCullFaceEnable() const;
    virtual void setCullFaceEnable(bool);
    virtual void getCullFace() const;
    virtual void setCullFace(E_FACE_SIDE);
    virtual void getFrontFace() const;
    virtual void setFrontFace(E_FACE_WINDING);
    virtual void getDepthTestEnable() const;
    virtual void setStateA(int value);                                          // slot 56
    virtual void getDepthFunc() const; virtual void setDepthFunc(E_COMPARE_FUNC);
    virtual void getDepthMask() const;
    virtual void setStateB(int value);                                          // slot 60

    bool getOption(unsigned int option) const { return (options & option) != 0; }
    void setMaterial(const boost::intrusive_ptr<CMaterial>& material, unsigned char technique,
                     const boost::intrusive_ptr<CVertexAttributeMap>* attributeMap);
    void setMaterial(const boost::intrusive_ptr<CMaterial>& material)
    {
        setMaterial(material, material ? material->getTechnique() : 0xff, 0);
    }
    void draw(const boost::intrusive_ptr<const CVertexStreams>& streams,
              const CPrimitiveStream& primitives, CDriverBinding** binding = 0)
    {
        draw(streams, primitives, binding, boost::intrusive_ptr<const scene::CMeshBuffer>());
    }

    unsigned char unknown4[116];
    unsigned int options;                                   // +120
    unsigned char unknown124[72];
    CMaterialRendererManager* materialRendererManager;      // +196
};

} // namespace video
} // namespace glitch

namespace glitch {
namespace video {
class C2DDriver {
public:
    void draw2DImage(const boost::intrusive_ptr<ITexture>& texture,
                     const core::rect<int>& destination, const core::rect<int>& source,
                     const core::rect<int>* clip, const SColor* colors, bool useAlphaChannel);
};
} // namespace video
} // namespace glitch

class GlitchDevice {
public:
    unsigned char unknown0[8];
    glitch::video::IVideoDriver* driver;        // +8
    glitch::video::C2DDriver* driver2d;         // +12
};

class Application {
public:
    static Application* s_application;

    void GetScreenScaleFactors(float& x, float& y) const;

    static int GetViewportWidth();
    static int GetViewportHeight();

    unsigned char unknown0[96956];
    GlitchDevice* device;                       // +96956
};

extern bool gUseDraw2dOptim;
extern bool gIsIPad3;
extern float gIPad3Scale;

glitch::video::CTextureManager* GetTextureManager();
glitch::video::IVideoDriver* GetVideoDriver();

// ---------------------------------------------------------------------------
// Serialized sprite data

struct SpriteBounds { int left, right, top, bottom; };

class ASpriteData {
public:
    // 28-byte frame record; firstModule at +20, first rectangle at +22.
    struct __attribute__((packed)) Frame {
        short moduleCount, unknown2;
        SpriteBounds bounds;                // +4
        short firstModule, firstRect;       // +20
        unsigned int nameOffset;            // +24
    };
    // Aligned view of a frame record's head; the bounding rectangle is returned by
    // reference, which a packed field cannot bind.
    struct FrameHead {
        short moduleCount, unknown2;
        SpriteBounds bounds;                // +4
    };
    // 12-byte animation record; firstFrame at +2.
    struct __attribute__((packed)) Anim {
        short count, firstFrame;
        unsigned int unknown4, nameOffset;
    };
    // 10-byte module record; kind at +0.
    struct __attribute__((packed)) Module {
        unsigned char kind, image;          // +0, +1
        short x, y, width, height;          // +2, +4, +6, +8 (source rectangle)
    };
    // Byte-loaded view of the same record.
    struct __attribute__((packed)) PackedModule {
        unsigned char kind, unknown1;
        short x, y, width, height;
    };
    // 8-byte frame-module record; module index at +0.
    struct __attribute__((packed)) FModule {
        unsigned short module;
        short x, y;
        unsigned char unknown6, flags;
    };
    // 20-byte image record: row stride, palette offset and pixel offset.
    struct __attribute__((packed)) Image {
        unsigned int stride;                // +0
        unsigned int unknown4, unknown8;
        unsigned int palette;               // +12
        unsigned int pixels;                // +16
    };
    // 9-byte animation-frame record: frame at +0, time at +2, flags at +8.
    struct __attribute__((packed)) AFrame {
        unsigned short frame, time, unknown4, unknown6;
        unsigned char flags;
    };

    void Swap();

    int imageCount, moduleCount, rectangleCount, frameCount;       // +0..+12
    int frameModuleCount, animationCount, animationFrameCount;     // +16..+24
    unsigned int images, modules, rectangles, frames;              // +28..+40
    unsigned int frameModules, animations, animationFrames;        // +44..+52

    // Record access through a table pointer. The result is a reference: GCC then keeps the
    // table base and steps a byte offset in the name lookups, as retail does.
    const Frame& frame(int index) const
    {
        const Frame* table = reinterpret_cast<const Frame*>(reinterpret_cast<const char*>(this) + frames);
        return table[index];
    }
    const Anim& animation(int index) const
    {
        const Anim* table = reinterpret_cast<const Anim*>(reinterpret_cast<const char*>(this) + animations);
        return table[index];
    }
};

namespace {
// Serialized record address: the element offset is applied to the blob
// base first and the section offset second, as in every Miami record read.
template<class T>
inline const T* sectionRecord(const ASpriteData* blob, unsigned int section, int index)
{
    const char* element = reinterpret_cast<const char*>(blob) + index * static_cast<int>(sizeof(T));
    return reinterpret_cast<const T*>(element + section);
}
} // namespace

// IFileStream slot numbers come from the retail call offsets; the 64-bit size, seek and
// tell match the register pairs in retail. Unused slots are placeholders.
class IFileStream {
public:
    virtual ~IFileStream();
    virtual unsigned long long size();
    virtual bool canRead() const;
    virtual bool canWrite() const;
    virtual int read(void* buffer, unsigned long long count);
    virtual void write(const unsigned char *, unsigned long long);
    virtual void seek(unsigned long long position);
    virtual unsigned long long tell();
};

// ---------------------------------------------------------------------------
// ASprite

class ASprite {
public:
    class Renderer {
    public:
        Renderer(boost::intrusive_ptr<glitch::video::ITexture> texture);
        virtual ~Renderer();
        void Begin();
        void Clear();
        void End();
        boost::intrusive_ptr<glitch::video::ITexture> GetTexture() const { return m_texture.pointer(); }
        void AppendQuad(const glitch::core::rect<int>& destination,
                        const glitch::core::rect<int>& source,
                        const glitch::video::SColor& color);

    private:
        glitch::video::TextureHandle m_texture;        // +4
        boost::intrusive_ptr<glitch::video::CMaterial> m_material;      // +8
        float m_inverseWidth;                                                 // +12
        float m_inverseHeight;                                                 // +16
        boost::intrusive_ptr<glitch::video::CVertexStreams> m_streams;  // +20
        int m_vertexCount;                                              // +24
    };

    ASprite();
    ASprite(const ASprite& other);
    ASprite(unsigned char* bytes);
    ASprite(IFileStream* stream);
    ASprite(const char* name);
    virtual ~ASprite();

    static void DestroyRenderer();
    static void CreateRenderer(boost::intrusive_ptr<glitch::video::ITexture> texture);
    static int GetTransformFromFlags(unsigned int flags);
    bool FixSightFrame(int frameModule, int width, int height);

    void _trace(const char* text) const;
    const ASpriteData::Image* GetImage(int index) const;
    const ASpriteData::Anim* GetAnim(int index) const;
    const unsigned char* GetAFrame(int index) const;
    const ASpriteData::Frame* GetFrame(int index) const;
    const ASpriteData::FModule* GetFModule(int index) const;
    const ASpriteData::Module* GetModule(int index) const;
    const SpriteBounds* GetFrameRect(int frame, int rectangle) const;
    int GetNumberOfFrameMarkers(int frame) const;
    void GetFrameMarkers(int frame, int* output) const;
    int GetModuleFromAFrame(int frame, int module) const;
    int GetFrameFromAFrame(int animation, int frame) const;
    const SpriteBounds& GetFrameBoundingRect(int frame) const;
    const SpriteBounds& GetAnimFrameBoundingRect(int animation, int frame) const;
    int GetAFrameTime(int animation, int frame) const;
    bool GetPixelInfoInFrame(int frame, int x, int y, int& moduleIndex, int& color);
    int GetAnimDuration(int animation);
    int GetAFrame(int animation, int time);
    int GetAnimIdx(const char* name);
    int GetFrameIdx(const char* name);
    int GetModuleIdx(const char* name);
    void PaintModule(int module, int x, int y, int flags) const;
    // Inferred from code generation only. The bool result gives PaintModule's body the estimate
    // that retail's layout needs. The second comparison is always true and leaves no code, but
    // its released SSA name settles the operand order of the matrix product.
    bool hasTexture() const
    {
        if (texture.get() == 0)
            return false;
        return texture.get() != 0;
    }
    void PaintFModule(int frame, int module, int x, int y, int flags) const;
    void PaintFrame(int frame, int x, int y, int flags) const;
    void PaintAFrame(int animation, int frame, int x, int y, int flags) const;
    void MakeImage(int image, unsigned int flags);
    void _setPtr(unsigned char* bytes);
    void _erasePtr();

    static Renderer* s_renderer;
    static glitch::core::CMatrix4<float> s_global_transform;
    static float s_global_scale;
    static glitch::video::SColor* s_global_color;
    static glitch::video::SColor* GetGlobalColor() { return s_global_color; }

private:
    ASpriteData* data;                                          // +4
    int unknown8;
    bool ownsData;                                              // +12
    glitch::video::TextureHandle texture;      // +16
    mutable SpriteBounds bounds;                                // +20
    bool measuring;                                             // +36: only extends the bounds
    bool hasMargin;                                             // +37
    int clipLeft;                                               // +40
    int clipTop;                                                // +44
    int clipWidth;                                              // +48, negative for the module's width
    int clipHeight;                                             // +52, negative for the module's height
};

ASprite::Renderer* ASprite::s_renderer;
float ASprite::s_global_scale = 1.0f;
glitch::video::SColor* ASprite::s_global_color;

void ASprite::DestroyRenderer()
{
    if (s_renderer)
        delete s_renderer;
    s_renderer = 0;
}

void ASprite::Renderer::Begin()
{
    m_vertexCount = 0;
}

void ASprite::Renderer::Clear()
{
    delete this;
}

int ASprite::GetTransformFromFlags(unsigned int flags)
{
    if (flags & 16) {
        if (flags & 32)
            return 2;
        return 1;
    }
    if (flags & 32)
        return 3;
    return 0;
}

// Moves a frame module of the two sight frames by half of the given size. Returns false for a
// module of another frame. Parameter names are inferred.
bool ASprite::FixSightFrame(int frameModule, int width, int height)
{
    const int sightFrames[] = { 152, 151 };
    for (int i = 0; i < 2; ++i) {
        const ASpriteData::Frame* frame = GetFrame(sightFrames[i]);
        if (frameModule >= frame->firstModule && frameModule < frame->firstModule + frame->moduleCount) {
            ASpriteData::FModule* module = const_cast<ASpriteData::FModule*>(GetFModule(frameModule));
            module->x += width / 2;
            module->y += height / 2;
            return true;
        }
    }
    return false;
}

ASprite::ASprite()
    : data(0), ownsData(false), texture(0), measuring(false), hasMargin(true),
      clipLeft(0), clipTop(0), clipWidth(-1), clipHeight(-1)
{
}

ASprite::ASprite(const ASprite& other)
    : data(0), ownsData(false), texture(0), measuring(false), hasMargin(true),
      clipLeft(0), clipTop(0), clipWidth(-1), clipHeight(-1)
{
    data = other.data;
}

void ASprite::_trace(const char*) const {}

const ASpriteData::Image* ASprite::GetImage(int index) const
{
    const ASpriteData::Image* images = reinterpret_cast<const ASpriteData::Image*>(
        reinterpret_cast<const unsigned char*>(data) + data->images);
    return images + index;
}

const ASpriteData::Anim* ASprite::GetAnim(int index) const
{
    const ASpriteData::Anim* animations = reinterpret_cast<const ASpriteData::Anim*>(
        reinterpret_cast<const unsigned char*>(data) + data->animations);
    return animations + index;
}

const unsigned char* ASprite::GetAFrame(int index) const
{
    // Opaque array view records the actual nine-byte serialized stride.
    typedef unsigned char FrameBytes[9];
    const FrameBytes* frames = reinterpret_cast<const FrameBytes*>(
        reinterpret_cast<const unsigned char*>(data) + data->animationFrames);
    return reinterpret_cast<const unsigned char*>(frames + index);
}

const ASpriteData::Frame* ASprite::GetFrame(int index) const
{
    const ASpriteData::Frame* frames = reinterpret_cast<const ASpriteData::Frame*>(
        reinterpret_cast<const char*>(data) + data->frames);
    return frames + index;
}

const ASpriteData::FModule* ASprite::GetFModule(int index) const
{
    const ASpriteData::FModule* modules = reinterpret_cast<const ASpriteData::FModule*>(
        reinterpret_cast<const unsigned char*>(data) + data->frameModules);
    return modules + index;
}

const ASpriteData::Module* ASprite::GetModule(int index) const
{
    const ASpriteData::Module* modules = reinterpret_cast<const ASpriteData::Module*>(
        reinterpret_cast<const unsigned char*>(data) + data->modules);
    return modules + index;
}

const SpriteBounds* ASprite::GetFrameRect(int frameIndex, int rectangle) const
{
    const ASpriteData::Frame* frame = GetFrame(frameIndex);
    int index = frame->firstRect + rectangle;
    const SpriteBounds* rectangles = reinterpret_cast<const SpriteBounds*>(
        reinterpret_cast<const unsigned char*>(data) + data->rectangles);
    return rectangles + index;
}

// A frame module whose flags carry bit 3 references a nested frame; module kind 5
// marks a marker module.
int ASprite::GetNumberOfFrameMarkers(int frame) const
{
    const ASpriteData::Frame* entry = GetFrame(frame);
    int count = 0;
    for (int i = 0; i < entry->moduleCount; ++i) {
        const ASpriteData::FModule* record = GetFModule(entry->firstModule + i);
        if (!(((record->flags & 15) << 4) & 0x80) && GetModule(record->module)->kind == 5)
            ++count;
    }
    return count;
}

void ASprite::GetFrameMarkers(int frame, int* output) const
{
    const ASpriteData::Frame* entry = GetFrame(frame);
    if (entry->moduleCount <= 0)
        return;
    int* cursor = output;
    for (int i = 0; i < entry->moduleCount; ++i) {
        const ASpriteData::FModule* record = GetFModule(entry->firstModule + i);
        if (!(((record->flags & 15) << 4) & 0x80) && GetModule(record->module)->kind == 5) {
            *cursor++ = record->x;
            *cursor++ = record->y;
        }
    }
}

int ASprite::GetModuleFromAFrame(int frame, int module) const
{
    const ASpriteData::Frame* entry = sectionRecord<ASpriteData::Frame>(data, data->frames, frame);
    int index = entry->firstModule + module;
    return sectionRecord<ASpriteData::FModule>(data, data->frameModules, index)->module;
}

int ASprite::GetFrameFromAFrame(int animation, int frame) const
{
    const ASpriteData::Anim* entry = sectionRecord<ASpriteData::Anim>(data, data->animations, animation);
    int index = entry->firstFrame + frame;
    return sectionRecord<ASpriteData::AFrame>(data, data->animationFrames, index)->frame;
}

const SpriteBounds& ASprite::GetFrameBoundingRect(int frame) const
{
    return reinterpret_cast<const ASpriteData::FrameHead*>(GetFrame(frame))->bounds;
}

const SpriteBounds& ASprite::GetAnimFrameBoundingRect(int animation, int frame) const
{
    return GetFrameBoundingRect(GetFrameFromAFrame(animation, frame));
}

int ASprite::GetAFrameTime(int animation, int frame) const
{
    const ASpriteData::Anim* entry = sectionRecord<ASpriteData::Anim>(data, data->animations, animation);
    int index = entry->firstFrame + frame;
    return sectionRecord<ASpriteData::AFrame>(data, data->animationFrames, index)->time;
}

int ASprite::GetModuleIdx(const char*) { return -1; }

void ASprite::MakeImage(int, unsigned int) {}

typedef ASpriteData SpriteData;

// Serialized 9-byte animation frame record.
struct __attribute__((packed)) SpriteAnimationFrame {
    unsigned short frame;
    unsigned short time;
    unsigned char unknown4[4];
    unsigned char flags;
};

// Aligned record views whose halfword fields are read through unaligned overlays.
struct UnalignedShort { short value; } __attribute__((packed));
struct UnalignedUShort { unsigned short value; } __attribute__((packed));

struct AnimRecord {
    short count;
    short firstFrame;
    unsigned int unknown4, nameOffset;
};

static inline short readShort(const short& field)
{
    return reinterpret_cast<const UnalignedShort*>(&field)->value;
}

// The table pointer stays in its own variable and the record is returned by reference: GCC 4.4 does not
// treat a reference as an induction variable, so it hoists the table and steps the byte offset.
static inline const SpriteAnimationFrame& animationFrame(const SpriteData* blob, int index)
{
    const SpriteAnimationFrame* table = reinterpret_cast<const SpriteAnimationFrame*>(
        reinterpret_cast<const char*>(blob) + blob->animationFrames);
    return table[index];
}

int ASprite::GetAnimDuration(int animation)
{
    const SpriteData* blob = data;
    const AnimRecord* animations = reinterpret_cast<const AnimRecord*>(
        reinterpret_cast<const char*>(blob) + blob->animations);
    const AnimRecord* entry = animations + animation;
    int total = 0;
    for (int i = 0; i < readShort(entry->count); ++i)
        total += animationFrame(data, readShort(entry->firstFrame) + i).time;
    return total;
}

// Returns the frame shown at the given time, the last one when past the end.
int ASprite::GetAFrame(int animation, int time)
{
    const SpriteData* blob = data;
    const AnimRecord* animations = reinterpret_cast<const AnimRecord*>(
        reinterpret_cast<const char*>(blob) + blob->animations);
    const AnimRecord* entry = animations + animation;
    int count = readShort(entry->count);
    int total = 0;
    for (int i = 0; i < count; ++i) {
        total += animationFrame(data, readShort(entry->firstFrame) + i).time;
        if (time < total)
            return i;
    }
    return count - 1;
}

int ASprite::GetAnimIdx(const char* name)
{
    for (int i = 0; i < data->animationCount; ++i) {
        const ASpriteData::Anim& entry = data->animation(i);
        if (strcmp(name, reinterpret_cast<const char*>(data) + entry.nameOffset) == 0)
            return i;
    }
    return -1;
}

int ASprite::GetFrameIdx(const char* name)
{
    for (int i = 0; i < data->frameCount; ++i) {
        const ASpriteData::Frame& entry = data->frame(i);
        if (strcmp(name, reinterpret_cast<const char*>(data) + entry.nameOffset) == 0)
            return i;
    }
    return -1;
}

// Miami additionally byte-swaps the attached data in place.
void ASprite::_setPtr(unsigned char* bytes)
{
    data = reinterpret_cast<ASpriteData*>(bytes);
    if (data)
        data->Swap();
}

ASprite::ASprite(unsigned char* bytes)
    : data(0), ownsData(false), texture(0), measuring(false), hasMargin(true),
      clipLeft(0), clipTop(0), clipWidth(-1), clipHeight(-1)
{
    _setPtr(bytes);
}

void ASprite::_erasePtr()
{
    if (ownsData) {
        delete[] reinterpret_cast<unsigned char*>(data);
        data = 0;
        ownsData = false;
    }
    data = 0;
}

// The constructor saves the stream position, rewinds, reads the whole stream into a
// CustomAlloc buffer, restores the position and attaches the buffer.
ASprite::ASprite(IFileStream* stream)
    : data(0), ownsData(true), texture(0), measuring(false), hasMargin(true),
      clipLeft(0), clipTop(0), clipWidth(-1), clipHeight(-1)
{
    unsigned long long savedPosition = stream->tell();
    stream->seek(0);
    unsigned char* bytes = static_cast<unsigned char*>(CustomAlloc(
        static_cast<unsigned int>(stream->size()),
        "../../project_vs2008/../sources/Data/ASprite/ASprite.cpp", 444, 2));
    stream->read(bytes, stream->size());
    stream->seek(savedPosition);
    _setPtr(bytes);
}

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

ASprite::~ASprite()
{
    if (texture) {
        GetTextureManager()->removeTexture(texture.pointer());
        texture = 0;
    }
    _erasePtr();
}

// Draws one module, or only extends the measured bounds. Modules of the batch texture
// go to the sprite renderer; others are drawn through the 2D driver under the sprite
// transform.
namespace {
template<class T> inline const T& smaller(const T& a, const T& b) { return b < a ? b : a; }
template<class T> inline const T& larger(const T& a, const T& b) { return a < b ? b : a; }
inline int magnitude(int value) { return value < 0 ? -value : value; }
} // namespace

// Paints one module of a frame. Bit 3 of the record's flags marks a nested frame.
void ASprite::PaintFModule(int frame, int module, int x, int y, int flags) const
{
    const ASpriteData* blob = data;
    const ASpriteData::Frame* entry = sectionRecord<ASpriteData::Frame>(blob, blob->frames, frame);
    int index = entry->firstModule + module;
    const ASpriteData::FModule* frameModules = reinterpret_cast<const ASpriteData::FModule*>(
        reinterpret_cast<const unsigned char*>(blob) + blob->frameModules);
    const ASpriteData::FModule* record = frameModules + index;
    int moduleIndex = record->module;
    int transform = record->flags << 4;
    if (transform & 0x80) {
        PaintFrame(moduleIndex, x + record->x, y + record->y, flags ^ (transform & 0xff));
    } else {
        int flipX = flags & 16;
        int px = flipX ? x - record->x : x + record->x;
        int flipY = flags & 32;
        int py = flipY ? y - record->y : y + record->y;
        if (flipX)
            px -= sectionRecord<ASpriteData::Module>(blob, blob->modules, moduleIndex)->width;
        if (flipY)
            py -= sectionRecord<ASpriteData::Module>(blob, blob->modules, moduleIndex)->height;
        PaintModule(moduleIndex, px, py, flags ^ (transform & 0xff));
    }
}

ASprite::Renderer::~Renderer()
{
    s_renderer = 0;
}

// Binds the batch material (its own technique, or 0xff without a material) and resets two
// driver states, then draws the batched vertices as one non-indexed triangle list.
void ASprite::Renderer::End()
{
    glitch::video::IVideoDriver* driver = GetVideoDriver();
    driver->setMaterial(m_material);
    driver->setStateA(0);
    driver->setStateB(0);
    driver->draw(m_streams, glitch::video::CPrimitiveStream(
        boost::intrusive_ptr<glitch::video::IBuffer>(), 0, m_vertexCount, 0, m_vertexCount,
        glitch::video::EIT_NONE, glitch::video::EPT_TRIANGLES));
}

#define ASPRITE_FILE "../../project_vs2008/../sources/Data/ASprite/ASprite.cpp"

glitch::core::CMatrix4<float> ASprite::s_global_transform;
