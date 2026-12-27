// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// The class views follow src/game/rendering/MyBillboard.cpp and nonmatching/rendering/SunMoonSetup.cpp.
//
// Irrlicht 1.4.2: altered excerpts of the vector3d and scene node interfaces.
// Copyright (C) 2002-2008 Nikolaus Gebhardt
// This software is provided 'as-is', without any express or implied
// warranty. In no event will the authors be held liable for any damages
// arising from the use of this software.
// Permission is granted to anyone to use this software for any purpose,
// including commercial applications, and to alter it and redistribute it
// freely, subject to the following restrictions:
// 1. The origin of this software must not be misrepresented; you must not
// claim that you wrote the original software. If you use this software
// in a product, an acknowledgement in the product documentation would be
// appreciated but is not required.
// 2. Altered source versions must be clearly marked as such, and must not be
// misrepresented as being the original software.
// 3. This notice may not be removed or altered from any source distribution.
extern "C" {
void __assert2(const char *file, int line, const char *function, const char *expression);
}
void *CustomAlloc(unsigned int size, const char *file, int line, int hint);
void operator delete(void *memory);

inline void *operator new(__SIZE_TYPE__ size, const char *file, int line, int hint)
{
    return CustomAlloc(size, file, line, hint);
}

namespace std {
template <class T> struct char_traits;
template <class T, class Traits, class Allocator> class basic_string;
}

namespace boost {
template <class T> class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
    intrusive_ptr(T *pointer) : px(pointer)
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    template <class U> intrusive_ptr(const intrusive_ptr<U> &other) : px(other.get())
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
    void swap(intrusive_ptr &other)
    {
        T *const pointer = px;
        px = other.px;
        other.px = pointer;
    }
    T *operator->() const
    {
        if (!(px != 0))
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__, "px != 0");
        return px;
    }
    T *get() const { return px; }

private:
    T *px;
};

template <bool Condition, class T = void> struct enable_if_c {
    typedef T type;
};
template <class T> struct enable_if_c<false, T> {
};
template <class Condition, class T = void> struct enable_if : public enable_if_c<Condition::value, T> {
};
}

namespace glitch {
namespace memory {
enum E_MEMORY_HINT { EMH_DEFAULT = 0 };
}

namespace core {
template <class T, memory::E_MEMORY_HINT Hint> class SAllocator;
template <class T> class CMatrix4;
template <class T> class aabbox3d;
class quaternion;

template <class T> class vector3d {
public:
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(const vector3d &other) : X(other.X), Y(other.Y), Z(other.Z) {}

    T X, Y, Z;
};

template <class T> struct dimension2d {
    dimension2d(T width, T height) : Width(width), Height(height) {}

    T Width, Height;
};

typedef vector3d<float> SceneVector;
typedef std::basic_string<char, std::char_traits<char>, SAllocator<char, memory::EMH_DEFAULT> > SceneName;
}

class ReferenceCounter {
public:
    ReferenceCounter() : references(0) {}
    void grab() const { __sync_add_and_fetch(&references, 1); }

protected:
    mutable int references;
};

class IReferenceCounted : public ReferenceCounter {
public:
    IReferenceCounted() : ReferenceCounter() {}
    virtual ~IReferenceCounted();
    virtual void onDelete();
};

inline void intrusive_ptr_add_ref(const ReferenceCounter *object) { object->grab(); }
void intrusive_ptr_release(const IReferenceCounted *object);

template <class T> class ISharedMemoryBlockHeader {
};

namespace video {
class CTextureManager;

class SColor {
public:
    SColor(unsigned int alpha, unsigned int red, unsigned int green, unsigned int blue)
    {
        r = red;
        g = green;
        b = blue;
        a = alpha;
    }

    union {
        struct {
            unsigned char r, g, b, a;
        };
        unsigned int value;
    };
};

// Only the members that this file uses.
class IVideoDriver {
public:
    CTextureManager *getTextureManager() const { return textures; }

private:
    unsigned char unknown_00[200];
    CTextureManager *textures;
};

class ITexture;
}
}

namespace boost {
template <> intrusive_ptr<glitch::video::ITexture>::~intrusive_ptr();
}

namespace glitch {
namespace video {
namespace detail {
template <class T> struct SIsValidSetMaterialParamaterOverload {
    static const bool value = true;
};

template <class Material, class Header> class IMaterialParameters {
public:
    template <class T>
    typename boost::enable_if<SIsValidSetMaterialParamaterOverload<T>, bool>::type
    setParameterCvt(unsigned short id, unsigned int index, const T &value);
};
}

class CTextureManager {
public:
    boost::intrusive_ptr<ITexture> getTexture(const char *path, const char *unknown);
};

class CMaterialRenderer {
public:
    ~CMaterialRenderer();
    unsigned char getTechniqueID(const char *name) const;
    unsigned short getParameterID(const char *name, unsigned short index) const;

    int references;
};

inline void intrusive_ptr_release(CMaterialRenderer *renderer)
{
    if (__sync_sub_and_fetch(&renderer->references, 1) == 0)
        delete renderer;
}

class CMaterial : public detail::IMaterialParameters<CMaterial, ISharedMemoryBlockHeader<CMaterial> > {
public:
    static boost::intrusive_ptr<CMaterial> allocate(const boost::intrusive_ptr<CMaterialRenderer> &renderer,
                                                    const char *name, unsigned char unknown);
    const boost::intrusive_ptr<CMaterialRenderer> &getMaterialRenderer() const { return renderer; }
    void setTechnique(unsigned char id) { technique = id; }

    mutable int references;

private:
    boost::intrusive_ptr<CMaterialRenderer> renderer;
    unsigned char technique;
};

inline void intrusive_ptr_add_ref(const CMaterial *material) { __sync_add_and_fetch(&material->references, 1); }
void intrusive_ptr_release(const CMaterial *material);
void intrusive_ptr_add_ref(const ITexture *texture);
void intrusive_ptr_add_ref(const CMaterialRenderer *renderer);
}

namespace io {
class IAttributes;
struct SAttributeReadWriteOptions;

class IAttributeExchangingObject : public virtual IReferenceCounted {
public:
    virtual void serializeAttributes(IAttributes *out, SAttributeReadWriteOptions *options) const;
    virtual void deserializeAttributes(IAttributes *in, SAttributeReadWriteOptions *options);
    virtual ~IAttributeExchangingObject() {}
};
}

namespace scene {
class ISceneNodeAnimator;
class ITriangleSelector;
class ICullingDataConsumer;
class CSceneManager;
class SRenderTree;
enum E_CULLING_TYPE { EAC_OFF = 0 };

class ISceneNode : public virtual io::IAttributeExchangingObject {
public:
    virtual void serializeAttributes(io::IAttributes *out, io::SAttributeReadWriteOptions *options) const;
    virtual void deserializeAttributes(io::IAttributes *in, io::SAttributeReadWriteOptions *options);
    virtual ~ISceneNode();
    virtual bool onRegisterSceneNode(const void *data);
    virtual void onRegisterSceneNodeCompile(const void *data);
    virtual void onAnimate(float time);
    virtual void onAnimate(unsigned int time);
    virtual void onUpdateTime(float time);
    virtual void onUpdateTime(unsigned int time);
    virtual void render(void *data) = 0;
    virtual void renderCompile(void *data);
    virtual void getRenderTree(SRenderTree *tree);
    virtual unsigned int getRenderVertexCount(void *data) const;
    virtual const char *getName() const;
    virtual void setName(const char *name);
    virtual void setName(const core::SceneName &name);
    virtual const core::aabbox3d<float>& getBoundingBox() const = 0;
    virtual core::aabbox3d<float> getTransformedBoundingBox() const;
    virtual void getTransformedBoundingBox(const void *data, core::aabbox3d<float>& box) const;
    virtual const core::CMatrix4<float>& getAbsoluteTransformation() const;
    virtual void setVisible(bool visible);
    virtual bool isVisible(const void *data) const;
    virtual void getCullingData(ICullingDataConsumer &consumer);
    virtual int getID() const;
    virtual void setID(int id);
    virtual const char *getUID() const;
    virtual unsigned int getScopeID() const;
    virtual void addChild(const boost::intrusive_ptr<ISceneNode>& child);
    virtual bool removeChild(const boost::intrusive_ptr<ISceneNode>& child);
    virtual void removeAll();
    virtual void remove();
    virtual void addAnimator(const boost::intrusive_ptr<ISceneNodeAnimator>& animator);
    virtual void removeAnimator(const boost::intrusive_ptr<ISceneNodeAnimator>& animator);
    virtual void removeAnimators();
    virtual void *getMaterial(unsigned int index) const;
    virtual unsigned int getMaterialCount() const;
    virtual const core::SceneVector &getScale() const;
    virtual void setScale(const core::SceneVector &scale);
    virtual const core::quaternion &getRotation() const;
    virtual void setRotation(const core::quaternion &rotation);
    virtual const core::SceneVector &getPosition() const;
    virtual void setPosition(const core::SceneVector &position);
    virtual void setAutomaticCulling(const void *data, E_CULLING_TYPE type);
    virtual E_CULLING_TYPE getAutomaticCulling(const void *data) const;
    virtual void *getUserProperty() const;
    virtual const char *getUserPropertyStr() const;
    virtual void setTriangleSelector(const boost::intrusive_ptr<ITriangleSelector>& selector);
    virtual void updateAbsolutePositionInternal();
    virtual int getType() const;
    virtual ISceneNode *clone() const;
    virtual void setCameraOffset(float offset);
    virtual float getCameraOffset() const;
    virtual void setRenderingLayer(int layer);
    virtual int getRenderingLayer() const;
    virtual void resetTransform(bool recursive);
    virtual void setAsShadowCaster(bool caster);
    virtual void onDelete();
    virtual void setSceneManager(CSceneManager *manager);
    virtual void onVisibilityChange(bool visible);
    virtual void onChangedSceneManager();
};

class IBillboard {
public:
    virtual ~IBillboard() {}
    virtual void setSize(const core::dimension2d<float> &size) = 0;
    virtual const core::dimension2d<float> &getSize() const = 0;
    virtual void setColor(const video::SColor &color) = 0;
    virtual void setColor(const video::SColor &topColor, const video::SColor &bottomColor) = 0;
    virtual void getColor(video::SColor &topColor, video::SColor &bottomColor) const = 0;
};

class IBillboardSceneNode : public IBillboard, public ISceneNode {
};

class CBillboardSceneNode : public IBillboardSceneNode {
public:
    CBillboardSceneNode(video::IVideoDriver *driver, int id, const core::vector3d<float> &position,
                        const core::dimension2d<float> &size, video::SColor topColor, video::SColor bottomColor);
    virtual ~CBillboardSceneNode();
    virtual void setSize(const core::dimension2d<float> &size);
    virtual const core::dimension2d<float> &getSize() const;
    virtual void setColor(const video::SColor &color);
    virtual void setColor(const video::SColor &topColor, const video::SColor &bottomColor);
    virtual void getColor(video::SColor &topColor, video::SColor &bottomColor) const;
    virtual void getCullingData(ICullingDataConsumer &consumer);
    virtual bool onRegisterSceneNode(const void *data);
    virtual void render(void *data);
    virtual const core::aabbox3d<float> &getBoundingBox() const;
    virtual void *getMaterial(unsigned int index) const;
    virtual unsigned int getMaterialCount() const;
    virtual void serializeAttributes(io::IAttributes *out, io::SAttributeReadWriteOptions *options) const;
    virtual void deserializeAttributes(io::IAttributes *in, io::SAttributeReadWriteOptions *options);
    virtual int getType() const;
    virtual ISceneNode *clone() const;
    virtual void setAutomaticCulling(const void *data, E_CULLING_TYPE type);
    virtual E_CULLING_TYPE getAutomaticCulling(const void *data) const;
    void setMaterial(const boost::intrusive_ptr<video::CMaterial> &material);

private:
    unsigned char unknown_008[448];
};
}

namespace collada {
class CColladaFactory;

class CRootSceneNode : public scene::ISceneNode {
};

class CColladaDatabase {
public:
    CColladaDatabase(const char *path, CColladaFactory *factory);
    ~CColladaDatabase();
    boost::intrusive_ptr<video::CMaterialRenderer>
    constructEffect(video::IVideoDriver *driver, const char *name,
                    const boost::intrusive_ptr<CRootSceneNode> &root) const;

private:
    unsigned char unknown_00[20];
};
}
}

// Other files instantiate these functions as well. The compiler has to know, because it expands functions with few
// callers before it orders the blocks.
extern template glitch::video::CMaterial *boost::intrusive_ptr<glitch::video::CMaterial>::operator->() const;
extern template glitch::video::CMaterialRenderer *boost::intrusive_ptr<glitch::video::CMaterialRenderer>::operator->() const;

glitch::video::IVideoDriver *GetVideoDriver();

class CustomSkyBoxSceneNode;

class World {
public:
    glitch::scene::ISceneNode *GetObjectRoot();

    static World sWorld;
};

class MyBillboard : public glitch::scene::CBillboardSceneNode {
public:
    MyBillboard(glitch::video::IVideoDriver *driver, const glitch::core::vector3d<float> &position,
                const glitch::core::dimension2d<float> &size)
        : glitch::scene::CBillboardSceneNode(driver, 0, position, size,
                                             glitch::video::SColor(255, 255, 255, 255),
                                             glitch::video::SColor(255, 255, 255, 255)),
          billboardSize(size)
    {
    }
    virtual ~MyBillboard();

    glitch::core::dimension2d<float> billboardSize;
    glitch::core::vector3d<float> offset;
};

#define SKY_BOX_FILE "e:\\HRP\\GangstarRio\\project_vs2008/../sources/Game/GLitchExtensions/CustomSkyBoxSceneNode.cpp"

// Creates the hidden billboard of the sun or the moon. The names of the last two parameters are inferred.
MyBillboard *SunMoonBillboardSetup(glitch::video::IVideoDriver *driver, CustomSkyBoxSceneNode *, const char *texture_name,
                                   bool is_additive)
{
    const float SIZE = 256.0f;

    MyBillboard *billboard = new (SKY_BOX_FILE, 56, 1)
        MyBillboard(driver, glitch::core::vector3d<float>(), glitch::core::dimension2d<float>(SIZE, SIZE));
    boost::intrusive_ptr<glitch::video::CMaterial> material;
    glitch::collada::CColladaDatabase effects("./CustomEffects.bdae", 0);
    boost::intrusive_ptr<glitch::video::CMaterialRenderer> renderer =
        effects.constructEffect(GetVideoDriver(), "Multilight-fx", boost::intrusive_ptr<glitch::collada::CRootSceneNode>());
    material = glitch::video::CMaterial::allocate(renderer, 0, 0);
    boost::intrusive_ptr<glitch::video::ITexture> texture = driver->getTextureManager()->getTexture(texture_name, 0);
    if (is_additive)
        material->setTechnique(renderer->getTechniqueID("L0_----_Al_----_----_----_----"));
    else
        material->setTechnique(renderer->getTechniqueID("L0_----_Ad_----_----_----_----"));
    const unsigned short diffuse = material->getMaterialRenderer()->getParameterID("Diffuse", 0);
    material->setParameterCvt(diffuse, 0, texture);
    billboard->setMaterial(material);
    billboard->setVisible(false);
    billboard->setRenderingLayer(100);
    World::sWorld.GetObjectRoot()->addChild(billboard);
    return billboard;
}
