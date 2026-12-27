// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Adapted from gangstar-mv-decomp, src/game/world/Trail.cpp. Rio adds a separate alpha
// texture and draws through an index buffer of its own engine version.
extern "C" {
void *memset(void *memory, int value, unsigned int size);
void __assert2(const char *file, int line, const char *function, const char *expression);
}

void operator delete(void *memory);
void *CustomAlloc(unsigned int size, const char *file, int line, int pool);

inline void *operator new(unsigned int size, const char *file, int line, int pool)
{
    return CustomAlloc(size, file, line, pool);
}

inline void *operator new[](unsigned int size, const char *file, int line, int pool)
{
    return CustomAlloc(size, file, line, pool);
}

// Unnamed in the retail symbol table: the first adds to a counter, the second
// takes one from it and returns the rest.
extern int atomicAdd(volatile int *value, int amount);
extern int atomicSubtract(volatile int *value, int amount);

namespace glitch {
// Set up before the virtual table pointer, so it is a base class.
class ReferenceCounter {
public:
    ReferenceCounter() : references(0) {}

private:
    mutable int references;
};

class IReferenceCounted : public ReferenceCounter {
public:
    virtual ~IReferenceCounted() {}
    virtual void onDelete();
};

void intrusive_ptr_release(const IReferenceCounted *object);

int raiseReferences(const ReferenceCounter *counter, int amount);

// The implicit conversion to the counter base matters: its null test shapes the block order.
inline void intrusive_ptr_add_ref(const ReferenceCounter *counter)
{
    raiseReferences(counter, 1);
}

namespace video {
class IBuffer : public IReferenceCounted {
public:
    // The name and the parameter meanings are inferred from the caller.
    virtual void setData(unsigned int size, void *data, bool ownsData);

    // Retail has no name for this function; it is at 0x49e9a0.
    void discardLocalCopy();
};

// Partial storage. The counter comes first.
class CVertexStreams;
void intrusive_ptr_add_ref(const CVertexStreams *streams);
void intrusive_ptr_release(const CVertexStreams *streams);
}
}

namespace glitch {
namespace video {
class CVertexStreams;
class IBuffer;
class ITexture;
}
}

namespace boost {
template <class T> class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
    intrusive_ptr(const intrusive_ptr &other) : px(other.px)
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    template <class U> intrusive_ptr(const intrusive_ptr<U> &other) : px(other.get())
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    intrusive_ptr(T *object) : px(object)
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    ~intrusive_ptr()
    {
        if (px)
            intrusive_ptr_release(px);
    }
    intrusive_ptr &operator=(const intrusive_ptr &other);
    intrusive_ptr &operator=(T *object)
    {
        intrusive_ptr(object).swap(*this);
        return *this;
    }
    typedef T *intrusive_ptr::*unspecified_bool_type;
    operator unspecified_bool_type() const { return px == 0 ? 0 : &intrusive_ptr::px; }
    void swap(intrusive_ptr &other)
    {
        T *pointer = other.px;
        other.px = px;
        px = pointer;
    }
    T *get() const { return px; }
    T *operator->() const
    {
        px != 0 ? (void)0
                : __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__, "px != 0");
        return px;
    }

private:
    T *px;
};

template <class T> inline intrusive_ptr<T> &intrusive_ptr<T>::operator=(const intrusive_ptr &other)
{
    intrusive_ptr(other).swap(*this);
    return *this;
}

template <bool Condition, class T> struct enable_if_c {
    typedef T type;
};
template <class T> struct enable_if_c<false, T> {};
template <class Condition, class T> struct enable_if : enable_if_c<Condition::value, T> {};

// Retail keeps these functions out of line.
template <> intrusive_ptr<glitch::video::CVertexStreams>::~intrusive_ptr();
template <> intrusive_ptr<glitch::video::ITexture>::~intrusive_ptr();
template <> intrusive_ptr<glitch::video::IBuffer> &
intrusive_ptr<glitch::video::IBuffer>::operator=(const intrusive_ptr &other);
}

namespace glitch {
namespace core {
template <class T> class vector3d {
public:
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d<T> &other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d &operator=(const vector3d &other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }

    T X;
    T Y;
    T Z;
};
typedef vector3d<float> vector3df;

class quaternion {
public:
    quaternion() : X(0.0f), Y(0.0f), Z(0.0f), W(1.0f) {}

    float X;
    float Y;
    float Z;
    float W;
};
}

namespace collada {
class CColladaFactory;
}

namespace video {
class CMaterial;

enum E_SHADER_PARAMETER_TYPE { ESPT_TEXTURE = 2 };

class CMaterialRenderer : public IReferenceCounted {
public:
    unsigned short getParameterID(E_SHADER_PARAMETER_TYPE type, unsigned short index, bool unknown) const;
};

class ITexture : public IReferenceCounted {
public:
    int setAlphaTexture(const boost::intrusive_ptr<ITexture> &texture, int unknown);
};
}

template <class T> class ISharedMemoryBlockHeader {};

namespace video {
namespace detail {
template <class T> struct SIsValidSetMaterialParamaterOverload {
    static const bool value = true;
};

template <class Material, class Header> class IMaterialParameters {
public:
    template <class T>
    typename boost::enable_if<SIsValidSetMaterialParamaterOverload<T>, bool>::type
    setParameter(unsigned short id, unsigned int index, const T &value);
};
}

class CMaterial : public detail::IMaterialParameters<CMaterial, ISharedMemoryBlockHeader<CMaterial> > {
public:
    const boost::intrusive_ptr<CMaterialRenderer> &getMaterialRenderer() const { return renderer; }

    int references;
    boost::intrusive_ptr<CMaterialRenderer> renderer;
};

inline void intrusive_ptr_add_ref(CMaterial *material)
{
    atomicAdd(&material->references, 1);
}
void intrusive_ptr_release(const CMaterial *material);

class CMaterialVertexAttributeMap {
public:
    ~CMaterialVertexAttributeMap();

    mutable int references;
};

inline void intrusive_ptr_add_ref(const CMaterialVertexAttributeMap *map)
{
    atomicAdd(&map->references, 1);
}

inline void intrusive_ptr_release(const CMaterialVertexAttributeMap *map)
{
    if (!atomicSubtract(&map->references, 1))
        delete map;
}

struct SVertexStream {
    SVertexStream(const boost::intrusive_ptr<IBuffer> &buffer, unsigned int offset, int type, unsigned short count,
                  unsigned short stride)
        : buffer(buffer), offset(offset), type(type), count(count), stride(stride)
    {
    }

    boost::intrusive_ptr<IBuffer> buffer;
    unsigned int offset;
    int type;
    unsigned short count;
    unsigned short stride;
};

class CVertexStreams {
public:
    ~CVertexStreams();

    mutable int references;
    static boost::intrusive_ptr<CVertexStreams> allocate(unsigned int attributes);
    void setStream(unsigned int index, const SVertexStream &stream)
    {
        getStreams()[index] = stream;
        updateHomogeneityInternal(false);
    }
    void setVertexCount(unsigned int count) { vertexCount = count; }

public:
    void updateHomogeneityInternal(bool force);

    struct Stream;
    Stream *getStreams() { return reinterpret_cast<Stream *>(this + 1); }

    struct Stream {
        Stream &operator=(const SVertexStream &stream)
        {
            buffer = stream.buffer;
            offset = stream.offset;
            type = stream.type;
            count = stream.count;
            stride = stream.stride;
            return *this;
        }

        boost::intrusive_ptr<IBuffer> buffer;
        unsigned int offset;
        unsigned short unknown_08;
        unsigned short type;
        unsigned short count;
        unsigned short stride;
    };

    unsigned int unknown_04;
    unsigned int vertexCount;
    unsigned int unknown_0c[2];
};

inline void intrusive_ptr_add_ref(const CVertexStreams *streams)
{
    atomicAdd(&streams->references, 1);
}

void intrusive_ptr_release(const CVertexStreams *streams);

enum E_BUFFER_MAP_ACCESS { EBMA_WRITE = 4 };

// Keeps a buffer mapped during the life of the object.
class SMapBufferWrite {
public:
    SMapBufferWrite(const boost::intrusive_ptr<IBuffer> &buffer, E_BUFFER_MAP_ACCESS access);
    ~SMapBufferWrite();
    void *get() const { return data; }
    // Retail has no name for this function; it is at 0x49fd0c.
    void reset(const boost::intrusive_ptr<IBuffer> &buffer);

private:
    boost::intrusive_ptr<IBuffer> buffer;
    void *data;
};

enum E_MATERIAL_TYPE { EMT_TRAIL = 7 };

class CMaterialRendererManager {
public:
    boost::intrusive_ptr<CMaterial> createMaterialInstance(E_MATERIAL_TYPE type, collada::CColladaFactory *factory);
};

class CTextureManager {
public:
    boost::intrusive_ptr<ITexture> getTexture(const char *name, const char *path);
};

// The index range that a mesh buffer draws.
struct SPrimitiveStream {
    SPrimitiveStream() : offset(0), first(0), minimum(0), count(0), indexType(255), primitiveType(6) {}

    boost::intrusive_ptr<IBuffer> indices;
    unsigned int offset;
    unsigned int first;
    unsigned int minimum;
    unsigned int count;
    unsigned short indexType;
    unsigned short primitiveType;
};

class IVideoDriver {
public:
    virtual void slot_000();
    virtual void slot_004();
    virtual void slot_008();
    virtual void slot_00c();
    virtual void slot_010();
    virtual void slot_014();
    virtual void slot_018();
    virtual void slot_01c();
    virtual void slot_020();
    virtual void slot_024();
    virtual void slot_028();
    virtual void slot_02c();
    virtual void slot_030();
    virtual void slot_034();
    virtual void slot_038();
    virtual void slot_03c();
    virtual void slot_040();
    virtual void slot_044();
    virtual void slot_048();
    virtual void slot_04c();
    virtual void slot_050();
    virtual void slot_054();
    // The name and the parameter meanings are inferred from the caller.
    virtual boost::intrusive_ptr<IBuffer> createBuffer(int type, int usage, unsigned int size, void *data, bool ownsData);

    unsigned int unknown_04[48];
    CMaterialRendererManager *materials;
    CTextureManager *textures;
};
}

namespace io {
class IAttributes;
struct SAttributeReadWriteOptions;

class IAttributeExchangingObject : public virtual IReferenceCounted {
public:
    virtual void serializeAttributes(IAttributes *output, SAttributeReadWriteOptions *options) const;
    virtual void deserializeAttributes(IAttributes *input, SAttributeReadWriteOptions *options);
};
}

namespace scene {
class CMeshBuffer : public IReferenceCounted {
public:
    CMeshBuffer(const boost::intrusive_ptr<video::CVertexStreams> &streams, const video::SPrimitiveStream &primitives)
        : streams(streams), primitives(primitives), unknown_24(0), unknown_29(true)
    {
    }
    virtual ~CMeshBuffer();

private:
    boost::intrusive_ptr<video::CVertexStreams> streams;
    video::SPrimitiveStream primitives;
    int unknown_24;
    unsigned char unknown_28;
    bool unknown_29;
};

class IMesh : public IReferenceCounted {};

class CMesh : public IMesh {
public:
    CMesh();
    void addMeshBuffer(const boost::intrusive_ptr<CMeshBuffer> &buffer,
                       const boost::intrusive_ptr<video::CMaterial> &material,
                       const boost::intrusive_ptr<video::CMaterialVertexAttributeMap> &attributes);

private:
    unsigned char unknown_08[36];
};

class ITriangleSelector;
class ISceneNodeAnimator;
class ICullingDataConsumer;
struct SRenderTree;
enum E_CULLING_TYPE { EAC_OFF };

// The virtual functions follow the retail vtable of ISceneNode up to the last one used here;
// the result types of those that this file does not use are inferred.
class ISceneNode : public virtual io::IAttributeExchangingObject {
public:
    void setAutomaticCulling(E_CULLING_TYPE type);

    virtual void serializeAttributes(io::IAttributes *output, io::SAttributeReadWriteOptions *options) const;
    virtual void deserializeAttributes(io::IAttributes *input, io::SAttributeReadWriteOptions *options);
    virtual ~ISceneNode();
    virtual bool onRegisterSceneNode(const void *data);
    virtual bool onRegisterSceneNodeCompile(const void *data);
    virtual void onAnimate(float time);
    virtual void onAnimate(unsigned int time);
    virtual void onUpdateTime(float time);
    virtual void onUpdateTime(unsigned int time);
    virtual void render(void *data);
    virtual void renderCompile(void *data);
    virtual void getRenderTree(SRenderTree *tree);
    virtual int getRenderVertexCount(void *data) const;
    virtual const char *getName() const;
    virtual void setName(const char *name);
    virtual void setNameString(const void *name); // takes an engine string in retail
    virtual const void *getBoundingBox() const;
    virtual const void *getTransformedBoundingBox() const;
    virtual void getTransformedBoundingBox(const void *data, void *box) const;
    virtual const void *getAbsoluteTransformation() const;
    virtual void setVisible(bool visible);
    virtual bool isVisible(const void *data) const;
    virtual void getCullingData(ICullingDataConsumer &consumer);
    virtual int getID() const;
    virtual void setID(int id);
    virtual const char *getUID() const;
    virtual const char *getScopeID() const;
    virtual void addChild(const boost::intrusive_ptr<ISceneNode> &child);
};

class IMeshSceneNode : public ISceneNode {};

class CMeshSceneNode : public IMeshSceneNode {
public:
    CMeshSceneNode(const boost::intrusive_ptr<IMesh> &mesh, int id, const core::vector3d<float> &position,
                   const core::quaternion &rotation, const core::vector3d<float> &scale);

private:
    unsigned char unknown_004[272];
};
}
}

// Explicit instances like these exist in retail. They also give retail's order of the assertion blocks.
template glitch::video::CVertexStreams *boost::intrusive_ptr<glitch::video::CVertexStreams>::operator->() const;
template glitch::video::IBuffer *boost::intrusive_ptr<glitch::video::IBuffer>::operator->() const;
template glitch::video::CMaterial *boost::intrusive_ptr<glitch::video::CMaterial>::operator->() const;
template glitch::video::CMaterialRenderer *boost::intrusive_ptr<glitch::video::CMaterialRenderer>::operator->() const;
template glitch::video::ITexture *boost::intrusive_ptr<glitch::video::ITexture>::operator->() const;
template glitch::scene::IMeshSceneNode *boost::intrusive_ptr<glitch::scene::IMeshSceneNode>::operator->() const;
template glitch::scene::CMesh *boost::intrusive_ptr<glitch::scene::CMesh>::operator->() const;
glitch::video::IVideoDriver *GetVideoDriver();

class World {
public:
    glitch::scene::ISceneNode *GetObjectRoot();

    static World sWorld;
};

class CStreamTextureManager {
public:
    static CStreamTextureManager *Get();
    int getTextureFormat() const { return textureFormat; }

private:
    unsigned char unknown_00[208];
    int textureFormat; // the name is inferred
};

typedef glitch::core::vector3d<float> Vector3;

struct TrailPoint {
    TrailPoint() : remainingLife(0) {}

    Vector3 left;
    Vector3 right;
    int remainingLife;
};

struct TrailColor {
    void setPacked(unsigned int value) { *reinterpret_cast<unsigned int *>(this) = value; }

    unsigned char r;
    unsigned char g;
    unsigned char b;
    unsigned char a;
};

struct TrailVertex {
    Vector3 position;
    Vector3 normal;
    TrailColor color;
    float u;
    float v;
};

class Trail {
public:
    Trail();
    virtual ~Trail();
    bool Init(int pointCount, int mode, int lifetime, float width, float minimumStep);
    void SetSegmentWidth(float width);
    void CreateMeshSceneNode();
    void CleanUp();
    void SetLastAddedPoint(Vector3 point);
    bool Update(Vector3 &left, Vector3 &right, bool force);
    void Update();
    void Render();
    void ModifyLife(float scale);
    void AddPoint(Vector3 &left, Vector3 &right, bool transparent);
    void BuildPoint(int index, bool transparent);

private:
    int trailLifetime;       // +0x04
    float segmentWidth;      // +0x08
    int trailMode;           // +0x0c
    int trailPointCount;     // +0x10
    int segmentCount;        // +0x14
    int triangleCount;       // +0x18
    int vertexCount;         // +0x1c
    int indexCount;          // +0x20
    TrailPoint *points;      // +0x24
    int unknown_28;
    int activePointCount;    // +0x2c
    Vector3 lastAddedPoint;  // +0x30
    float trailScaleSquared; // +0x3c
    TrailColor color;        // +0x40
    bool unknown_44;
    boost::intrusive_ptr<glitch::video::CMaterial> material;           // +0x48
    boost::intrusive_ptr<glitch::video::IBuffer> vertexBuffer;         // +0x4c
    boost::intrusive_ptr<glitch::scene::CMeshBuffer> mesh;             // +0x50
    boost::intrusive_ptr<glitch::scene::IMeshSceneNode> meshSceneNode; // +0x54
};

// Builds the vertex and index buffers of the strip and its hidden scene node.
void Trail::CreateMeshSceneNode()
{
    using namespace glitch;
    boost::intrusive_ptr<video::CVertexStreams> streams = video::CVertexStreams::allocate(0x40003);
    vertexBuffer = GetVideoDriver()->createBuffer(0, 1, 0, 0, true);
    streams->setStream(0, video::SVertexStream(vertexBuffer, 0, 6, 3, sizeof(TrailVertex)));
    streams->setStream(1, video::SVertexStream(vertexBuffer, 28, 6, 2, sizeof(TrailVertex)));
    streams->setStream(2, video::SVertexStream(vertexBuffer, 24, 1, 4, sizeof(TrailVertex)));
    streams->setVertexCount(vertexCount);

    char *const vertexData = new ("e:\\HRP\\GangstarRio\\project_vs2008/../sources_spec/Game/Trail/Trail.cpp", 111, 2)
        char[vertexCount * sizeof(TrailVertex)];
    vertexBuffer->setData(vertexCount * sizeof(TrailVertex), vertexData, true);
    {
        video::SMapBufferWrite mapped(vertexBuffer, video::EBMA_WRITE);
        memset(mapped.get(), 0, vertexCount * sizeof(TrailVertex));
    }
    vertexBuffer->discardLocalCopy();

    video::SPrimitiveStream primitives;
    {
        boost::intrusive_ptr<video::IBuffer> indexBuffer = GetVideoDriver()->createBuffer(1, 1, 0, 0, true);
        const unsigned int size = indexCount * sizeof(unsigned short);
        char *const indexData = new ("e:\\HRP\\GangstarRio\\project_vs2008/../sources_spec/Game/Trail/Trail.cpp", 129, 2) char[size];
        indexBuffer->setData(size, indexData, true);

        video::SMapBufferWrite indices(indexBuffer, video::EBMA_WRITE);
        unsigned short *out = static_cast<unsigned short *>(indices.get());
        for (unsigned int i = 1; i < static_cast<unsigned int>(trailPointCount); ++i) {
            const unsigned short vertex = (i - 1) * 2;
            const unsigned short following = i * 2;
            const unsigned short right = vertex + 1;
            out[0] = vertex;
            out[1] = right;
            out[2] = following;
            out[3] = vertex + 3;
            out[4] = following;
            out[5] = right;
            out += 6;
        }
        indices.reset(boost::intrusive_ptr<video::IBuffer>());
        indexBuffer->discardLocalCopy();
        primitives.primitiveType = 6;
        primitives.indices = indexBuffer;
        primitives.first = 0;
        primitives.minimum = 0;
        primitives.count = vertexCount;
        primitives.indexType = 1;
    }

    material = GetVideoDriver()->materials->createMaterialInstance(video::EMT_TRAIL, 0);
    mesh = new ("e:\\HRP\\GangstarRio\\project_vs2008/../sources_spec/Game/Trail/Trail.cpp", 155, 1) scene::CMeshBuffer(streams, primitives);

    boost::intrusive_ptr<video::ITexture> texture = GetVideoDriver()->textures->getTexture("./trail.tga", 0);
    if (CStreamTextureManager::Get()->getTextureFormat() == 3)
        texture->setAlphaTexture(GetVideoDriver()->textures->getTexture("./trail_alpha.tga", 0), 0);
    const unsigned short id = material->getMaterialRenderer()->getParameterID(video::ESPT_TEXTURE, 0, false);
    if (id != 0xffff)
        material->setParameter(id, 0, texture);

    boost::intrusive_ptr<scene::CMesh> trailMesh(new ("e:\\HRP\\GangstarRio\\project_vs2008/../sources_spec/Game/Trail/Trail.cpp", 174, 1) scene::CMesh());
    trailMesh->addMeshBuffer(mesh, material, boost::intrusive_ptr<video::CMaterialVertexAttributeMap>());
    meshSceneNode = new ("e:\\HRP\\GangstarRio\\project_vs2008/../sources_spec/Game/Trail/Trail.cpp", 176, 1)
        scene::CMeshSceneNode(trailMesh, 0, Vector3(), core::quaternion(), Vector3(1.0f, 1.0f, 1.0f));
    if (meshSceneNode) {
        World::sWorld.GetObjectRoot()->addChild(meshSceneNode);
        meshSceneNode->setName("TrailMesh");
        meshSceneNode->setAutomaticCulling(scene::EAC_OFF);
        meshSceneNode->setVisible(false);
    }
}
