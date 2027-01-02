// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// ASprite::Renderer::Renderer (C1 and C2, 2212 bytes each), the two constructors of the sprite batch. They match here
// with three stand-ins for neighbours, which are marked below, and without any beside End() and AppendQuad().
extern "C" void __assert2(const char* file, int line, const char* function, const char* condition);
void* CustomAlloc(unsigned int size, const char* filename, int line, int category);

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

template <class T>
class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
    intrusive_ptr(T *pointer, bool addReference = true) : px(pointer)
    {
        if (px != 0 && addReference)
            intrusive_ptr_add_ref(px);
    }
    template <class U>
    intrusive_ptr(const intrusive_ptr<U> &other) : px(other.get())
    {
        if (px != 0)
            intrusive_ptr_add_ref(px);
    }
    intrusive_ptr(const intrusive_ptr &other) : px(other.px)
    {
        if (px != 0)
            intrusive_ptr_add_ref(px);
    }
    ~intrusive_ptr()
    {
        if (px != 0)
            intrusive_ptr_release(px);
    }
    intrusive_ptr &operator=(const intrusive_ptr &other)
    {
        intrusive_ptr(other).swap(*this);
        return *this;
    }
    intrusive_ptr &operator=(T *pointer)
    {
        intrusive_ptr(pointer).swap(*this);
        return *this;
    }
    T *operator->() const
    {
        if (!(px != 0))
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__, "px != 0");
        return px;
    }
    T *get() const { return px; }
    typedef T *intrusive_ptr::*unspecified_bool_type;
    operator unspecified_bool_type() const { return px == 0 ? 0 : &intrusive_ptr::px; }
    void swap(intrusive_ptr &other)
    {
        T *previous = px;
        px = other.px;
        other.px = previous;
    }

private:
    T *px;
};
}

// ---------------------------------------------------------------------------
// glitch and boost views

namespace glitch {

class IReferenceCountedBase {
public:
    void grab() const { __sync_add_and_fetch(&ReferenceCounter, 1); }
    bool drop() const { return __sync_sub_and_fetch(&ReferenceCounter, 1) == 0; }

    mutable int ReferenceCounter;           // +4
};

class IReferenceCounted : public IReferenceCountedBase {
public:
    virtual ~IReferenceCounted();
    virtual void onRelease();               // slot 2, called before the deletion
};

inline void intrusive_ptr_add_ref(const IReferenceCountedBase* object) { object->grab(); }
// "used" stands for retail's shared copy of this function; see the note at the extern template below.
__attribute__((used)) inline void intrusive_ptr_release(const IReferenceCounted* object)
{
    if (object->drop()) {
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
template<class T> class CMatrix4;
} // namespace core

namespace video {

enum E_MATERIAL_TYPE { EMT_SPRITE = 8 };
enum E_SHADER_PARAMETER_TYPE { ESPT_TEXTURE = 2 };
enum E_TRANSFORMATION_STATE { ETS_WORLD = 0 };

class IBuffer : public IReferenceCounted {
public:
    virtual void reset(unsigned int size, void* data, bool own);
    virtual void slot4();
    virtual void slot5();
    virtual void slot6();
    virtual void unmapImpl();               // slot 7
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
    boost::intrusive_ptr<ITexture> linkedTexture; // +80, meaning inferred
    virtual ~ITexture();
    void removeFromTextureManager() const;
    void drop() const
    {
        if (__sync_sub_and_fetch(&ReferenceCounter, 1) == 0) {
            delete this;
        } else if (ReferenceCounter == 1) {
            // Only the texture manager still refers to this texture.
            boost::intrusive_ptr<ITexture> linked(linkedTexture);
            removeFromTextureManager();
        }
    }
};

inline void intrusive_ptr_release(const ITexture* texture) { texture->drop(); }

class CMaterial;
class CVertexAttributeMap;
class CDriverBinding;
class CVertexStreams;

void intrusive_ptr_add_ref(const CMaterial* material);
void intrusive_ptr_release(const CMaterial* material);
void intrusive_ptr_add_ref(const CVertexStreams* streams);
void intrusive_ptr_release(const CVertexStreams* streams);
void intrusive_ptr_release(CVertexStreams* streams);

} // namespace video
} // namespace glitch

namespace glitch {
namespace video {

typedef boost::intrusive_ptr<ITexture> TextureHandle;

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

    void grab() const { __sync_add_and_fetch(&referenceCount, 1); }
    bool drop() const { return __sync_sub_and_fetch(&referenceCount, 1) == 0; }
    int getReferenceCount() const { return referenceCount; }

    mutable int referenceCount;             // +0

private:
    boost::intrusive_ptr<CMaterialRenderer> renderer;  // +4
};

inline void intrusive_ptr_add_ref(const CMaterial* material) { material->grab(); }
inline void intrusive_ptr_release(const CMaterial* material)
{
    if (material->getReferenceCount() == 2)
        material->removeFromRootSceneNode();
    if (material->drop())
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
    void grab() const { __sync_add_and_fetch(&referenceCounter, 1); }
    bool drop() const { return __sync_sub_and_fetch(&referenceCounter, 1) == 0; }
    ~CVertexStreams();
    void updateHomogeneityInternal(bool force);
    SVertexStream* getStreams() { return reinterpret_cast<SVertexStream*>(this + 1); }
    void setStream(unsigned int index, const SVertexStreamData& data)
    {
        SVertexStream& stream = getStreams()[index];
        stream.buffer = data.buffer;
        stream.offset = data.offset;
        stream.valueType = data.valueType;
        stream.componentCount = data.componentCount;
        stream.stride = data.stride;
        updateHomogeneityInternal(false);
    }
    static boost::intrusive_ptr<CVertexStreams> allocate(unsigned char streamCount,
                                                         unsigned int attributes);

    mutable int referenceCounter;           // +0
    unsigned int unknown4;
    unsigned int vertexCount;               // +8
    unsigned int unknown12;
    unsigned int unknown16;
};

inline void intrusive_ptr_add_ref(const CVertexStreams* streams)
{
    streams->grab();
}

// Shared by the const and the non-const holders. The storage comes from allocate(), so the
// last release destroys the object and frees it itself.
inline void intrusive_ptr_release(const CVertexStreams* streams)
{
    if (streams->drop()) {
        streams->~CVertexStreams();
        ::operator delete(const_cast<CVertexStreams*>(streams));
    }
}

inline void intrusive_ptr_release(CVertexStreams* streams)
{
    if (streams->drop()) {
        streams->~CVertexStreams();
        ::operator delete(streams);
    }
}

struct CPrimitiveStream;
class CTextureManager;

// Slot names are inferred from use; the unnamed ones are placeholders.
class IVideoDriver {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2(); virtual void slot3();
    virtual void slot4(); virtual void slot5(); virtual void slot6(); virtual void slot7();
    virtual void slot8(); virtual void slot9(); virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13();
    virtual void draw(const boost::intrusive_ptr<const CVertexStreams>& streams,
                      const CPrimitiveStream& primitives, CDriverBinding** binding,
                      const boost::intrusive_ptr<const scene::CMeshBuffer>& meshBuffer);   // slot 14
    virtual void slot15(); virtual void slot16(); virtual void slot17(); virtual void slot18();
    virtual void setTransform(E_TRANSFORMATION_STATE state,
                              const core::CMatrix4<float>& transform);              // slot 19
    virtual void slot20(); virtual void slot21();
    virtual boost::intrusive_ptr<IBuffer> createBuffer(int type, int usage, unsigned int size,
                                                       void* data, bool own);   // slot 22
    virtual void slot23(); virtual void slot24(); virtual void slot25(); virtual void slot26();
    virtual void slot27(); virtual void slot28(); virtual void slot29(); virtual void slot30();
    virtual void slot31(); virtual void slot32();
    virtual void setOption(unsigned int option, bool enabled);                  // slot 33
    virtual void slot34(); virtual void slot35(); virtual void slot36();
    virtual void slot37(); virtual void slot38(); virtual void slot39(); virtual void slot40();
    virtual void slot41(); virtual void slot42(); virtual void slot43(); virtual void slot44();
    virtual void slot45(); virtual void slot46(); virtual void slot47(); virtual void slot48();
    virtual void slot49(); virtual void slot50(); virtual void slot51(); virtual void slot52();
    virtual void slot53(); virtual void slot54(); virtual void slot55();
    virtual void setStateA(int value);                                          // slot 56
    virtual void slot57(); virtual void slot58();
    virtual void slot59();
    virtual void setStateB(int value);                                          // slot 60

    bool getOption(unsigned int option) const { return (options & option) != 0; }

    unsigned char unknown4[116];
    unsigned int options;                                   // +120
    unsigned char unknown124[72];
    CMaterialRendererManager* materialRendererManager;      // +196
    CTextureManager* textureManager;                        // +200
};

} // namespace video
} // namespace glitch

glitch::video::IVideoDriver* GetVideoDriver();

// Stand-ins for the rest of ASprite.cpp. Retail calls the shared copies of operator-> (0x3f48b0) and of the
// release function marked "used" above (0x3895dc). The instance of the constructor stands for its second caller,
// inferred: retail has no copy of it. ASprite::Renderer::End() as a real neighbour replaces the mark and the
// instance, and End() with AppendQuad() replaces all three; see nonmatching/rendering/ASpriteUnit.cpp.
extern template glitch::video::IBuffer* boost::intrusive_ptr<glitch::video::IBuffer>::operator->() const;
template boost::intrusive_ptr<glitch::video::IBuffer>::intrusive_ptr(glitch::video::IBuffer*, bool);

class ASprite {
public:
    class Renderer {
    public:
        Renderer(boost::intrusive_ptr<glitch::video::ITexture> texture);
        virtual ~Renderer();
        void setTexture(unsigned short id, const boost::intrusive_ptr<glitch::video::ITexture>& texture);

    private:
        glitch::video::TextureHandle m_texture;                         // +4
        boost::intrusive_ptr<glitch::video::CMaterial> m_material;      // +8
        float m_inverseWidth;                                           // +12
        float m_inverseHeight;                                          // +16
        boost::intrusive_ptr<glitch::video::CVertexStreams> m_streams;  // +20
        int m_vertexCount;                                              // +24
    };

    static Renderer* s_renderer;
};

#define ASPRITE_FILE "../../project_vs2008/../sources/Data/ASprite/ASprite.cpp"

inline void ASprite::Renderer::setTexture(unsigned short id, const boost::intrusive_ptr<glitch::video::ITexture>& texture)
{
    m_material->setParameter(id, 0, texture);
    const glitch::video::ITexture* image = texture.operator->();
    m_inverseWidth = 1.0f / image->getWidth();
    m_inverseHeight = 1.0f / image->getHeight();
}

ASprite::Renderer::Renderer(boost::intrusive_ptr<glitch::video::ITexture> texture)
    : m_texture(texture), m_vertexCount(0)
{
    using namespace glitch::video;
    s_renderer = this;
    IVideoDriver* driver = GetVideoDriver();
    m_material = driver->materialRendererManager->createMaterialInstance(EMT_SPRITE);

    const bool option = driver->getOption(1);
    driver->setOption(1, false);
    boost::intrusive_ptr<ITexture> spriteTexture = m_texture;
    driver->setOption(1, option);

    const unsigned short id = m_material->getMaterialRenderer()->getParameterID(ESPT_TEXTURE, 0);
    if (spriteTexture)
        setTexture(id, spriteTexture);

    m_streams = CVertexStreams::allocate(1, 0x40000);
    boost::intrusive_ptr<IBuffer> buffer = driver->createBuffer(0, 1, 0, 0, true);
    m_streams->setStream(0, SVertexStreamData(buffer, 0, 6, 3, 24));
    m_streams->setStream(1, SVertexStreamData(buffer, 12, 6, 2, 24));
    m_streams->setStream(2, SVertexStreamData(buffer, 20, 1, 4, 24));
    m_streams->vertexCount = 1024;
    buffer->reset(0x6000, CustomAlloc(0x6000, ASPRITE_FILE, 104, 2), true);
}

