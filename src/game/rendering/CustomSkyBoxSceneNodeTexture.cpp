// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-ipa-cp --param large-unit-insns=0 --param inline-unit-growth=50
// UpdateSkyboxLighting, setTex and clone have a file of their own because GCC
// inlines more in them than in the rest of the class.
// The inline limits in FLAGS reproduce which small functions retail inlined, -fno-ipa-cp keeps GCC from specializing
// intrusive_ptr<MyBillboard>::operator= for null, and __builtin_expect gives the block order of normalize().
// Adapted from gangstar-mv-decomp, src/game/rendering/CustomSkyBoxSceneNode.cpp. Only consumed members are declared;
// the order of the virtual functions follows the retail vtables, and most return types are uncertain.

#include <stddef.h>

void *CustomAlloc(size_t size, const char *file, int line, int category);
void CustomFree(void *memory, int unknown);
void operator delete(void *memory) throw();

inline void *operator new(size_t size, const char *file, int line, int category)
{
    return CustomAlloc(size, file, line, category);
}

extern "C" void __assert2(const char *file, int line, const char *function, const char *condition);
extern "C" double sin(double value);
extern "C" double cos(double value);
extern "C" double atan2(double y, double x);

namespace std {

template <typename T>
class allocator {
public:
    allocator() {}
    ~allocator() {}
    static void deallocate(T *memory) { ::operator delete(memory); }
};

template <typename T>
struct char_traits;

template <typename Char, typename Traits, typename Alloc>
class basic_string {
    struct _Rep {
        size_t length;
        size_t capacity;
        int references;

        void _M_dispose(const Alloc &allocator);
    };

public:
    basic_string();
    int compare(const Char *text) const;
    basic_string &operator=(const Char *text);
    ~basic_string() { (reinterpret_cast<_Rep *>(data) - 1)->_M_dispose(Alloc()); }

private:
    Char *data;
};

template <typename T, typename Alloc = allocator<T> >
class vector : private Alloc {
public:
    vector() : start(0), finish(0), endOfStorage(0) {}
    ~vector()
    {
        if (start)
            Alloc::deallocate(start);
    }
    size_t size() const { return finish - start; }
    bool empty() const { return start == finish; }
    T &operator[](size_t index) { return start[index]; }
    const T &operator[](size_t index) const { return start[index]; }

private:
    T *start;
    T *finish;
    T *endOfStorage;
};

}

template <typename T>
class GameAllocator : public std::allocator<T> {
public:
    static void deallocate(T *memory) { CustomFree(memory, 0); }
};

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

namespace glitch {

class IReferenceCounted {
public:
    virtual ~IReferenceCounted() {}
    virtual void onDelete();
    void grab() const { __sync_add_and_fetch(&references, 1); }
    void drop() const
    {
        if (__sync_sub_and_fetch(&references, 1) == 0) {
            const_cast<IReferenceCounted *>(this)->onDelete();
            delete this;
        }
    }

private:
    mutable int references;
};

inline void intrusive_ptr_add_ref(const IReferenceCounted *object)
{
    object->grab();
}

inline void intrusive_ptr_release(const IReferenceCounted *object)
{
    object->drop();
}

namespace video {

class CMaterialRenderer;
class CMaterial;
class CVertexStreams;

void intrusive_ptr_add_ref(const CMaterial *material);
void intrusive_ptr_release(const CMaterial *material);
void intrusive_ptr_add_ref(const CVertexStreams *streams);
void intrusive_ptr_release(const CVertexStreams *streams);

}
}

namespace boost {

template <typename T>
class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
    intrusive_ptr(T *pointer) : px(pointer)
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    template <typename U>
    intrusive_ptr(const intrusive_ptr<U> &other) : px(other.get())
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    intrusive_ptr(const intrusive_ptr &other) : px(other.px)
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    ~intrusive_ptr()
    {
        if (px)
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
    void swap(intrusive_ptr &other)
    {
        T *old = px;
        px = other.px;
        other.px = old;
    }

    T *operator->() const
    {
        if (!px)
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__, "px != 0");
        return px;
    }
    T *get() const { return px; }
    operator bool() const { return px != 0; }

private:
    T *px;
};

template <bool Condition, typename T = void>
struct enable_if_c {
    typedef T type;
};
template <typename Condition, typename T = void>
struct enable_if : enable_if_c<Condition::value, T> {
};

}

namespace glitch {

namespace core {

float reciprocal_squareroot(float value);

template <typename T>
class vector2d {
public:
    T X;
    T Y;
};

template <typename T>
class vector3d {
public:
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d<T> operator-(const vector3d<T> &other) const { return vector3d<T>(X - other.X, Y - other.Y, Z - other.Z); }
    vector3d<T> &normalize()
    {
        T length = X * X + Y * Y + Z * Z;
        if (__builtin_expect(length != 0, true)) {
            length = reciprocal_squareroot(length);
            X *= length;
            Y *= length;
            Z *= length;
        }
        return *this;
    }

    T X;
    T Y;
    T Z;
};

template <typename T>
class vector4d {
public:
    vector4d(T x, T y, T z, T w) : X(x), Y(y), Z(z), W(w) {}

    T X;
    T Y;
    T Z;
    T W;
};

class quaternion {
public:
    // Sets the rotation from Euler angles in radians.
    quaternion(float x, float y, float z)
    {
        double angle = x * 0.5;
        const double sr = sin(angle);
        const double cr = cos(angle);
        angle = y * 0.5;
        const double sp = sin(angle);
        const double cp = cos(angle);
        angle = z * 0.5;
        const double sy = sin(angle);
        const double cy = cos(angle);

        const double cpcy = cp * cy;
        const double spcy = sp * cy;
        const double cpsy = cp * sy;
        const double spsy = sp * sy;

        X = static_cast<float>(sr * cpcy - cr * spsy);
        Y = static_cast<float>(cr * spcy + sr * cpsy);
        Z = static_cast<float>(cr * cpsy - sr * spcy);
        W = static_cast<float>(cr * cpcy + sr * spsy);
        normalize();
    }
    quaternion &normalize()
    {
        float length = X * X + Y * Y + Z * Z + W * W;
        if (__builtin_expect(length != 0.0f, true)) {
            length = reciprocal_squareroot(length);
            X *= length;
            Y *= length;
            Z *= length;
            W *= length;
        }
        return *this;
    }

    float X;
    float Y;
    float Z;
    float W;
};

template <typename T>
class CMatrix4;

template <typename T>
class aabbox3d {
public:
    vector3d<T> MinEdge;
    vector3d<T> MaxEdge;
};

}

namespace io {
class IAttributes;
struct SAttributeReadWriteOptions;

class IAttributeExchangingObject : public virtual IReferenceCounted {
public:
    virtual void serializeAttributes(IAttributes *, SAttributeReadWriteOptions *) const;
    virtual void deserializeAttributes(IAttributes *, SAttributeReadWriteOptions *);
    virtual ~IAttributeExchangingObject() {}
};
}

template <typename T>
class ISharedMemoryBlockHeader;

namespace video {

struct SColor {
    SColor() {}
    SColor(unsigned char red, unsigned char green, unsigned char blue, unsigned char alpha)
        : red(red), green(green), blue(blue), alpha(alpha)
    {
    }

    union {
        struct {
            unsigned char red;
            unsigned char green;
            unsigned char blue;
            unsigned char alpha;
        };
        unsigned int value;
    };
};

}
}

namespace boost {

// Retail calls this destructor out of line in this file.
template <>
intrusive_ptr<glitch::video::CVertexStreams>::~intrusive_ptr();

}

namespace glitch {
namespace video {

enum E_SHADER_PARAMETER_TYPE { ESPT_TEXTURE = 2, ESPT_UNKNOWN_5 = 5, ESPT_UNKNOWN_6 = 6, ESPT_FLOAT = 12 };
enum E_TEXTURE_COORD { ETC_U, ETC_V, ETC_W };
enum E_TEXTURE_CLAMP { ETC_REPEAT = 0 };
enum E_VERTEX_ATTRIBUTE { EVA_POSITION = 0, EVA_UNKNOWN_1 = 1, EVA_COLOR0 = 18 };
enum E_BUFFER_MAP_ACCESS { EBMA_UNKNOWN_5 = 5 };

class CMaterialRenderer : public IReferenceCounted {
public:
    unsigned short getParameterID(E_SHADER_PARAMETER_TYPE type, unsigned short index, bool unknown) const;
};

namespace detail {

template <typename T>
struct SIsValidSetMaterialParamaterOverload {
    static const bool value = true;
};

template <typename Material, typename Header>
class IMaterialParameters {
public:
    template <typename T>
    typename boost::enable_if<SIsValidSetMaterialParamaterOverload<T>, bool>::type
    setParameter(unsigned short id, unsigned int index, const T &value);
};

}

class CMaterial : public detail::IMaterialParameters<CMaterial, ISharedMemoryBlockHeader<CMaterial> > {
public:
    const boost::intrusive_ptr<CMaterialRenderer> &getMaterialRenderer() const { return renderer; }

    mutable int references;

private:
    boost::intrusive_ptr<CMaterialRenderer> renderer;
};

inline void intrusive_ptr_add_ref(const CMaterial *material)
{
    __sync_add_and_fetch(&material->references, 1);
}

class ITexture : public IReferenceCounted {
public:
    void setWrap(E_TEXTURE_COORD coordinate, E_TEXTURE_CLAMP clamp);
    void setWrap(E_TEXTURE_CLAMP clamp)
    {
        setWrap(ETC_U, clamp);
        setWrap(ETC_V, clamp);
        setWrap(ETC_W, clamp);
    }
};

}
}

namespace boost {

// Retail calls this destructor out of line in this file.
template <>
intrusive_ptr<glitch::video::ITexture>::~intrusive_ptr();

}

namespace glitch {
namespace video {

class CTextureManager {
public:
    boost::intrusive_ptr<ITexture> getTexture(const char *name, const char *unknown);
};

class IBuffer : public IReferenceCounted {
public:
    const unsigned char *getData() const { return data; } // Name inferred.
    void *map(E_BUFFER_MAP_ACCESS access, unsigned int offset = 0, unsigned int size = 0xffffffff);
    void unmap() const;

private:
    unsigned char *data;
};

struct SVertexStream {
    boost::intrusive_ptr<IBuffer> buffer;
    unsigned int offset;
    unsigned short attribute;
    unsigned short valueType;
    unsigned short componentCount;
    unsigned short stride;
};

class CVertexStreams {
public:
    ~CVertexStreams();
    unsigned int getVertexCount() const { return vertexCount; }
    SVertexStream *getStream(E_VERTEX_ATTRIBUTE attribute, SVertexStream *begin, SVertexStream *end);
    const SVertexStream *getStreams() const { return reinterpret_cast<const SVertexStream *>(this + 1); }
    SVertexStream *getStream(E_VERTEX_ATTRIBUTE attribute)
    {
        return getStream(attribute, reinterpret_cast<SVertexStream *>(this + 1), streamsEnd);
    }

    mutable int references;

private:
    unsigned int unknown_04;
    unsigned int vertexCount;
    unsigned int unknown_0c;
    SVertexStream *streamsEnd;
};

inline void intrusive_ptr_add_ref(const CVertexStreams *streams)
{
    __sync_add_and_fetch(&streams->references, 1);
}

inline void intrusive_ptr_release(const CVertexStreams *streams)
{
    if (__sync_sub_and_fetch(&streams->references, 1) == 0) {
        streams->~CVertexStreams();
        ::operator delete(const_cast<CVertexStreams *>(streams));
    }
}

class IVideoDriver {
public:
    virtual void slot_00();
    virtual void slot_04();
    virtual void slot_08();
    virtual void slot_0c();
    virtual void slot_10();
    virtual void slot_14();
    virtual void slot_18();
    virtual void slot_1c();
    virtual void slot_20();
    virtual void slot_24();
    virtual void slot_28();
    virtual void slot_2c();
    virtual void slot_30();
    virtual void slot_34();
    virtual void slot_38();
    virtual void slot_3c();
    virtual void slot_40();
    virtual void slot_44();
    virtual void slot_48();
    virtual void slot_4c();
    virtual void slot_50();
    virtual void slot_54();
    virtual void slot_58();
    virtual void slot_5c();
    virtual void slot_60();
    virtual void slot_64();
    virtual void slot_68();
    virtual void slot_6c();
    virtual void slot_70();
    virtual void slot_74();
    virtual void slot_78();
    virtual void slot_7c();
    virtual void slot_80();
    virtual void setOption(unsigned int option, bool enabled);
    virtual void slot_88();
    virtual void slot_8c();
    virtual void slot_90();
    virtual void slot_94();
    virtual void slot_98();
    virtual void slot_9c();
    virtual void slot_a0();
    virtual void slot_a4();
    virtual void slot_a8();
    virtual void slot_ac();
    virtual void slot_b0();
    virtual void slot_b4();
    virtual void slot_b8();
    virtual void slot_bc();
    virtual void slot_c0();
    virtual void slot_c4();
    virtual void slot_c8();
    virtual void slot_cc();
    virtual void slot_d0();
    virtual void slot_d4();
    virtual void slot_d8();
    virtual void slot_dc();
    virtual void slot_e0();
    virtual void slot_e4();
    virtual void slot_e8();
    virtual void slot_ec();
    virtual void slot_f0();
    virtual void slot_f4();
    virtual void slot_f8();
    virtual void slot_fc();
    virtual void setDepthRange(float nearValue, float farValue);

    bool getOption(unsigned int option) const { return (options & option) != 0; }

private:
    unsigned char unknown_04[116];
    unsigned int options;
    unsigned char unknown_7c[76];

public:
    CTextureManager *textureManager;
};

}

namespace scene {

class ISceneNode;
class ISceneNodeAnimator;
class ITriangleSelector;
class SRenderTree;
class CSceneManager;
enum E_CULLING_TYPE { EAC_OFF };

class ICullingDataConsumer {
public:
    virtual void slot_00();
    virtual void slot_04();
    virtual void addNode(ISceneNode *node, int unknown); // Name inferred.
};

class IRenderList { // Name inferred.
public:
    virtual void slot_00();
    virtual void slot_04();
    virtual void registerNode(ISceneNode *node, const void *unknown, const boost::intrusive_ptr<video::CMaterial> &material,
                              int technique, int pass, int unknown_5, int maximumDistance);
};

class CSceneManager {
public:
    void registerNode(ISceneNode *node, const boost::intrusive_ptr<video::CMaterial> &material, int technique, int pass,
                      int unknown_5, int maximumDistance)
    {
        renderList->registerNode(node, 0, material, technique, pass, unknown_5, maximumDistance);
    }

    unsigned char unknown_00[44];
    IRenderList *renderList;
};

class ISceneNode : public virtual io::IAttributeExchangingObject {
public:
    virtual void serializeAttributes(io::IAttributes*, io::SAttributeReadWriteOptions*) const;
    virtual void deserializeAttributes(io::IAttributes*, io::SAttributeReadWriteOptions*);
    virtual ~ISceneNode();
    virtual bool onRegisterSceneNode(void const*);
    virtual void onRegisterSceneNodeCompile(void const*);
    virtual void onAnimate(float);
    virtual void onAnimate(unsigned int);
    virtual void onUpdateTime(float);
    virtual void onUpdateTime(unsigned int);
    virtual void render(void*) = 0;
    virtual void renderCompile(void*);
    virtual void getRenderTree(SRenderTree*);
    virtual void getRenderVertexCount(void*) const;
    virtual const char *getName() const;
    virtual void setName(char const*);
    virtual void setNameString(const void *name); // overload of setName taking a string
    virtual const core::aabbox3d<float> &getBoundingBox() const = 0;
    virtual const core::aabbox3d<float> &getTransformedBoundingBox() const;
    virtual void getTransformedBoundingBox(void const*, core::aabbox3d<float>&) const;
    virtual const core::CMatrix4<float> &getAbsoluteTransformation() const;
    virtual void setVisible(bool);
    virtual bool isVisible(void const*) const;
    virtual void getCullingData(ICullingDataConsumer&);
    virtual int getID() const;
    virtual void setID(int);
    virtual void getUID() const;
    virtual void getScopeID() const;
    virtual void addChild(boost::intrusive_ptr<ISceneNode> const&);
    virtual void removeChild(boost::intrusive_ptr<ISceneNode> const&);
    virtual void removeAll();
    virtual void remove();
    virtual void addAnimator(boost::intrusive_ptr<ISceneNodeAnimator> const&);
    virtual void removeAnimator(boost::intrusive_ptr<ISceneNodeAnimator> const&);
    virtual void removeAnimators();
    virtual boost::intrusive_ptr<video::CMaterial> getMaterial(unsigned int) const;
    virtual unsigned int getMaterialCount() const;
    virtual const core::vector3d<float> &getScale() const;
    virtual void setScale(core::vector3d<float> const&);
    virtual const core::quaternion &getRotation() const;
    virtual void setRotation(core::quaternion const&);
    virtual const core::vector3d<float> &getPosition() const;
    virtual void setPosition(core::vector3d<float> const&);
    virtual void setAutomaticCulling(void const*, E_CULLING_TYPE);
    virtual void getAutomaticCulling(void const*) const;
    virtual void getUserProperty() const;
    virtual void getUserPropertyStr() const;
    virtual void setTriangleSelector(boost::intrusive_ptr<ITriangleSelector> const&);
    virtual void updateAbsolutePositionInternal();
    virtual int getType() const;
    virtual boost::intrusive_ptr<ISceneNode> clone() const;
    virtual void setCameraOffset(float);
    virtual void getCameraOffset() const;
    virtual void setRenderingLayer(int);
    virtual void getRenderingLayer() const;
    virtual void resetTransform(bool);
    virtual void setAsShadowCaster(bool);
    virtual void onDelete();
    virtual void setSceneManager(CSceneManager*);
    virtual void onVisibilityChange(bool);
    virtual void onChangedSceneManager();

    void cloneMembers(const ISceneNode *source);
    void updateAbsolutePosition(bool recursive);
    core::vector3d<float> getAbsolutePosition() const;
    // Meaning inferred: both bits are set while the node and its parents are visible.
    bool isTrulyVisible() const { return (visibility & 24) == 24; }

protected:
    unsigned char unknown_04[236];
    CSceneManager *sceneManager;
    int unknown_f4;
    unsigned int visibility;
    int unknown_fc[3];
};

class SAnimateAndUpdateAbsolutePositionTraversal {
public:
    SAnimateAndUpdateAbsolutePositionTraversal(float time) : time(time) {}
    int traverse(ISceneNode *node); // The return type is uncertain.

private:
    float time;
};

class CMeshBuffer : public IReferenceCounted {
public:
    const boost::intrusive_ptr<video::CVertexStreams> &getVertexStreams() { return vertexStreams; }
    boost::intrusive_ptr<const video::CVertexStreams> getVertexStreams() const { return vertexStreams; }

private:
    boost::intrusive_ptr<video::CVertexStreams> vertexStreams;
};

class IMesh : public IReferenceCounted {
public:
    virtual void slot_0c();
    virtual unsigned int getMeshBufferCount() const;
    virtual boost::intrusive_ptr<CMeshBuffer> getMeshBuffer(unsigned int index) const;
};

class IMeshSceneNode : public ISceneNode {
public:
    virtual void slot_f4();
    virtual boost::intrusive_ptr<IMesh> getMesh();
};

class ICameraSceneNode : public ISceneNode {
public:
    virtual void slot_f4();
    virtual void slot_f8();
    virtual void slot_fc();
    virtual void slot_100();
    virtual const core::vector3d<float> &getTarget() const;
    virtual void slot_108();
    virtual void slot_10c();
    virtual void slot_110();
    virtual void slot_114();
    virtual void slot_118();
    virtual float getAspectRatio() const;
    virtual void slot_120();
    virtual void slot_124();
    virtual void slot_128();
    virtual void setFarValue(float value);
};

// Drives the clips of an animated object; the names of the class and its functions are inferred.
class ITimelineController {
public:
    virtual void slot_00();
    virtual void slot_04();
    virtual void slot_08();
    virtual void slot_0c();
    virtual void setTime(float time);
    virtual void slot_14();
    virtual void slot_18();
    virtual void slot_1c();
    virtual void slot_20();
    virtual void slot_24();
    virtual void slot_28();
    virtual float getLength(int unknown) const;
    virtual void slot_30();
    virtual void slot_34();
    virtual void slot_38();
    virtual void slot_3c();
    virtual void slot_40();
    virtual void slot_44();
    virtual void slot_48();
    virtual void setSpeed(float speed);
};

class IBillboard {
public:
    virtual ~IBillboard() {}
    virtual void slot_08();
    virtual void slot_0c();
    virtual void slot_10();
    virtual void slot_14();
    virtual void slot_18();
    virtual void slot_1c();
    virtual void slot_20();
    virtual void render(void *unknown);
};

}
}

struct GraphicsDevice {
    int unknown_00[2];
    glitch::video::IVideoDriver *driver;
};

class Application {
public:
    glitch::video::IVideoDriver *getVideoDriver() const { return device->driver; }

    static Application *s_application;

private:
    unsigned char unknown_00[96956];
    GraphicsDevice *device;
};

class CameraManager {
public:
    static CameraManager *getInstance();
    glitch::scene::ICameraSceneNode *getCamera() const;
};

class DayTime {
public:
    static int OneDay;
};

// A billboard that follows the camera.
class MyBillboard : public glitch::scene::IBillboard, public glitch::scene::ISceneNode {
public:
    void setPositionHack();
    float getHeight() const { return offset.Z; }

private:
    unsigned char unknown_10c[188];
    float size[2];
    glitch::core::vector3d<float> offset;
};

struct SkyBoxColors {
    int unknown_00;
    glitch::video::SColor colors[8];
};

void lerpColor(glitch::video::SColor &result, const glitch::video::SColor &from, const glitch::video::SColor &to,
               float amount);
glitch::video::IVideoDriver *GetVideoDriver();
float GetHiResFarPlaneDistance();
extern bool gDrawSkybox;
extern float g_midZVal;

class CustomSkyBoxSceneNode : public glitch::scene::ISceneNode {
public:
    virtual ~CustomSkyBoxSceneNode();
    virtual bool onRegisterSceneNode(const void *unknown);
    virtual void render(void *unknown);
    virtual const glitch::core::aabbox3d<float> &getBoundingBox() const;
    virtual void getCullingData(glitch::scene::ICullingDataConsumer &consumer);
    virtual unsigned int getMaterialCount() const;
    virtual int getType() const { return 's' | ('k' << 8) | ('y' << 16) | ('_' << 24); }
    virtual boost::intrusive_ptr<glitch::scene::ISceneNode> clone() const;
    virtual boost::intrusive_ptr<glitch::video::CMaterial> &getMaterial(unsigned int index);

    void setNightState(bool night);
    void setTex(const char *name);
    void setCityColor(glitch::video::SColor *colors);
    void setSunColor(glitch::video::SColor color);
    void setSkyColor(SkyBoxColors &colors, float amount, float first, float second, float third);
    void UpdateSkyboxLighting();
    void updateAnim(long long time);

private:
    typedef std::vector<unsigned int, GameAllocator<unsigned int> > IndexVector;

    boost::intrusive_ptr<MyBillboard> sun;
    boost::intrusive_ptr<MyBillboard> moon;
    IndexVector *cells[8]; // The vertices of the sky at each height.
    std::vector<glitch::core::vector2d<float>, GameAllocator<glitch::core::vector2d<float> > > cityVertexHeights;
    std::vector<int, GameAllocator<int> > unknown_13c;
    glitch::core::aabbox3d<float> box;
    boost::intrusive_ptr<glitch::video::CMaterial> nightMaterial;
    boost::intrusive_ptr<glitch::video::CMaterial> material;
    glitch::scene::IMeshSceneNode *skyNode;
    glitch::scene::IMeshSceneNode *cityNode;
    glitch::scene::IMeshSceneNode *unknown_170;
    std::vector<glitch::scene::IMeshSceneNode *> meshNodes;
    int unknown_180;
    boost::intrusive_ptr<glitch::scene::ISceneNode> animatedNode;
    glitch::scene::ITimelineController *animation;
    int unknown_18c[2];
    bool nightState;
    GameString textureName;
};

void CustomSkyBoxSceneNode::UpdateSkyboxLighting()
{
    using namespace glitch;
    nightMaterial->setParameter(nightMaterial->getMaterialRenderer()->getParameterID(video::ESPT_UNKNOWN_6, 0, false), 0,
                                core::vector4d<float>(0.8f, 0.8f, 0.8f, 1.0f));
    nightMaterial->setParameter(nightMaterial->getMaterialRenderer()->getParameterID(video::ESPT_UNKNOWN_5, 0, false), 0,
                                core::vector4d<float>(0.8f, 0.8f, 0.8f, 1.0f));
    nightMaterial = cityNode->getMaterial(0);
    if (!meshNodes.empty()) {
        boost::intrusive_ptr<video::CMaterial> nodeMaterial = meshNodes[0]->getMaterial(0);
        nodeMaterial->setParameter(nodeMaterial->getMaterialRenderer()->getParameterID(video::ESPT_UNKNOWN_6, 0, false),
                                   0, core::vector4d<float>(0.9f, 0.9f, 0.9f, 1.0f));
        nodeMaterial->setParameter(nodeMaterial->getMaterialRenderer()->getParameterID(video::ESPT_UNKNOWN_5, 0, false),
                                   0, core::vector4d<float>(0.9f, 0.9f, 0.9f, 1.0f));
    }
}

void CustomSkyBoxSceneNode::setTex(const char *name)
{
    using namespace glitch;
    if (textureName.compare(name) == 0)
        return;
    if (!cityNode)
        return;

    textureName = name;
    boost::intrusive_ptr<video::ITexture> texture =
        Application::s_application->getVideoDriver()->textureManager->getTexture(name, 0);
    nightMaterial = cityNode->getMaterial(0);
    nightMaterial->setParameter(nightMaterial->getMaterialRenderer()->getParameterID(video::ESPT_UNKNOWN_6, 0, false), 0,
                                core::vector4d<float>(1.0f, 1.0f, 1.0f, 1.0f));
    nightMaterial->setParameter(nightMaterial->getMaterialRenderer()->getParameterID(video::ESPT_UNKNOWN_5, 0, false), 0,
                                core::vector4d<float>(1.0f, 1.0f, 1.0f, 1.0f));

    unsigned short textureId = nightMaterial->getMaterialRenderer()->getParameterID(video::ESPT_TEXTURE, 0, false);
    unsigned short floatId = nightMaterial->getMaterialRenderer()->getParameterID(video::ESPT_FLOAT, 0, false);
    nightMaterial->setParameter(textureId, 0, texture);
    if (floatId != 0xffff)
        nightMaterial->setParameter(floatId, 0, 0.5f);

    texture->setWrap(video::ETC_REPEAT);
}

// Retail never allocates the clone: the node pointer is a constant null.
boost::intrusive_ptr<glitch::scene::ISceneNode> CustomSkyBoxSceneNode::clone() const
{
    CustomSkyBoxSceneNode *node = 0;
    node->cloneMembers(this);
    node->material = material;
    node->nightMaterial = nightMaterial;
    return node;
}
