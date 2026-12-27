// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// The game's scene manager with its low-resolution city. Adapted from gangstar-mv-decomp
// src/game/rendering/CCustomSceneManager.cpp.
//
// Irrlicht 1.4.2: altered excerpts of the vector3d, scene node and scene manager interfaces.
// Copyright (C) 2002-2008 Nikolaus Gebhardt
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
extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);

void *CustomAlloc(unsigned int size, const char *file, int line, int type);
void GlitchFree(void *memory);

inline void *operator new(unsigned int size, const char *file, int line, int type)
{
    return CustomAlloc(size, file, line, type);
}

// The compiler library's atomic helper; retail keeps it unnamed.
namespace __gnu_cxx {
void __atomic_add(volatile int *value, int amount);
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
    ~intrusive_ptr()
    {
        if (px)
            intrusive_ptr_release(px);
    }
    intrusive_ptr &operator=(T *pointer)
    {
        intrusive_ptr(pointer).swap(*this);
        return *this;
    }
    void swap(intrusive_ptr &other)
    {
        T *pointer = px;
        px = other.px;
        other.px = pointer;
    }
    T *get() const { return px; }
    T *operator->() const
    {
        if (!px)
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__,
                      "px != 0");
        return px;
    }

private:
    T *px;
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

    T X, Y, Z;
};

typedef vector3d<float> SceneVector;
typedef std::basic_string<char, std::char_traits<char>, SAllocator<char, memory::EMH_DEFAULT> > SceneName;
}

// The count sits in a base so that it is set before the virtual table pointer, as in retail.
class ReferenceCount {
public:
    void grab() const { __gnu_cxx::__atomic_add(&references, 1); }

protected:
    ReferenceCount() : references(0) {}

    mutable int references;
};

class IReferenceCounted : public ReferenceCount {
public:
    virtual ~IReferenceCounted() {}
    virtual void onDelete();
};

template <class T> inline void intrusive_ptr_add_ref(const T *object)
{
    object->grab();
}
void intrusive_ptr_release(const IReferenceCounted *object);

namespace video {
class IVideoDriver : public IReferenceCounted {
};

class CMaterial;
void intrusive_ptr_release(const CMaterial *material);
}

namespace gui {
class ICursorControl;
class IGUIEnvironment;
}

namespace io {
class IFileSystem;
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
class SRenderTree;
enum E_CULLING_TYPE { EAC_OFF = 0 };

class CSceneManager;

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
    virtual boost::intrusive_ptr<video::CMaterial> getMaterial(unsigned int index) const;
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

    void updateAbsolutePosition(bool recursive);
    core::SceneVector getAbsolutePosition() const;

    unsigned char unknown_004[236];
    CSceneManager *sceneManager;
    unsigned char unknown_0f4[44];
};

class IMeshCache;

class ICuller : public IReferenceCounted {
};

// Retail keeps a non-virtual polymorphic base first; its name is unknown.
class SceneManagerRoot {
public:
    virtual void unknown_00();
};

// Only the fields that this file uses.
class CSceneManager : public SceneManagerRoot, public virtual io::IAttributeExchangingObject {
public:
    CSceneManager(const boost::intrusive_ptr<video::IVideoDriver> &driver,
                  const boost::intrusive_ptr<io::IFileSystem> &fileSystem,
                  const boost::intrusive_ptr<ICuller> &culler,
                  const boost::intrusive_ptr<gui::ICursorControl> &cursorControl,
                  const boost::intrusive_ptr<IMeshCache> &meshCache,
                  const boost::intrusive_ptr<gui::IGUIEnvironment> &gui);
    virtual ~CSceneManager();
    virtual void unknown_0c();
    virtual void unknown_10();
    virtual void unknown_14();
    virtual void unknown_18();
    virtual void unknown_1c();
    virtual void unknown_20();
    virtual void unknown_24();
    virtual void unknown_28();
    virtual void unknown_2c();
    virtual void unknown_30();
    virtual void unknown_34();
    virtual void unknown_38();
    virtual void unknown_3c();
    virtual void unknown_40();
    virtual void unknown_44();
    virtual void unknown_48();
    virtual void unknown_4c();
    virtual void unknown_50();
    virtual void unknown_54();
    virtual void unknown_58();
    virtual void unknown_5c();
    virtual void unknown_60();
    virtual void unknown_64();
    virtual void unknown_68();
    virtual void update(float time, bool force);

    ISceneNode *getRootSceneNode() { return root.operator->(); }

    boost::intrusive_ptr<ISceneNode> root;
    unsigned char unknown_008[8];
    video::IVideoDriver *driver;
    unsigned char unknown_014[4];
    char fileSystem[4];    // An intrusive_ptr<io::IFileSystem>.
    char gui[4];           // An intrusive_ptr<gui::IGUIEnvironment>.
    char cursorControl[4]; // An intrusive_ptr<gui::ICursorControl>.
    unsigned char unknown_024[228];
    char meshCache[4]; // An intrusive_ptr<IMeshCache>.
    unsigned char unknown_10c[52];
};
}
}

// Other files instantiate operator-> as well. The compiler has to know, because it expands functions
// with few callers before it orders the blocks.
extern template glitch::scene::ISceneNode *boost::intrusive_ptr<glitch::scene::ISceneNode>::operator->() const;

class CCustomCuller : public glitch::scene::ICuller {
public:
    CCustomCuller();

private:
    unsigned char unknown_08[92];
};

class CStreamTextureManager {
public:
    static CStreamTextureManager *Get();
    void UpdateStreamTexture(const boost::intrusive_ptr<glitch::video::CMaterial> &material, int unknown);
};

class CLowResCitySceneManager;

class CCustomSceneManager : public glitch::scene::CSceneManager {
public:
    CCustomSceneManager(const boost::intrusive_ptr<glitch::video::IVideoDriver> &driver,
                        const boost::intrusive_ptr<glitch::io::IFileSystem> &fileSystem,
                        const boost::intrusive_ptr<glitch::gui::ICursorControl> &cursorControl,
                        const boost::intrusive_ptr<glitch::scene::IMeshCache> &meshCache,
                        const boost::intrusive_ptr<glitch::gui::IGUIEnvironment> &gui);
    virtual void drawAll(const boost::intrusive_ptr<glitch::scene::ISceneNode> &root, bool unknown, bool unknown2);
    __attribute__((used)) virtual void update(float time, bool force) { glitch::scene::CSceneManager::update(time, force); }
    virtual ~CCustomSceneManager();

    CLowResCitySceneManager *getLowResCitySceneManager();
    void setLowResCity(const boost::intrusive_ptr<glitch::scene::ISceneNode> &city);

private:
    class NodeList {
    public:
        NodeList() : first(0), last(0), limit(0) {}
        ~NodeList()
        {
            if (first)
                GlitchFree(first);
        }

    private:
        void *first;
        void *last;
        void *limit;
    };

    boost::intrusive_ptr<CLowResCitySceneManager> lowResCity;
    NodeList nodes; // The name is a guess.
    unsigned char unknown_150[4];
    int registrationDelay;
    glitch::core::vector3d<float> lastCameraPosition;
    short parameterIds[3]; // The name is a guess; -1 means not set.
};

class CLowResCitySceneManager : public CCustomSceneManager {
public:
    CLowResCitySceneManager(const boost::intrusive_ptr<glitch::video::IVideoDriver> &driver,
                            const boost::intrusive_ptr<glitch::io::IFileSystem> &fileSystem,
                            const boost::intrusive_ptr<glitch::gui::ICursorControl> &cursorControl,
                            const boost::intrusive_ptr<glitch::scene::IMeshCache> &meshCache,
                            const boost::intrusive_ptr<glitch::gui::IGUIEnvironment> &gui);
    virtual ~CLowResCitySceneManager();

private:
    unsigned char unknown_16c[16];
    float farPlane;
};

extern template class boost::intrusive_ptr<glitch::video::IVideoDriver>;
extern template CLowResCitySceneManager *boost::intrusive_ptr<CLowResCitySceneManager>::operator->() const;

#define SCENE_MANAGER_FILE \
    "e:\\HRP\\GangstarRio\\project_vs2008/../sources_spec/Game/GLitchExtensions/CCustomSceneManager.cpp"

CCustomSceneManager::CCustomSceneManager(
    const boost::intrusive_ptr<glitch::video::IVideoDriver> &driver,
    const boost::intrusive_ptr<glitch::io::IFileSystem> &fileSystem,
    const boost::intrusive_ptr<glitch::gui::ICursorControl> &cursorControl,
    const boost::intrusive_ptr<glitch::scene::IMeshCache> &meshCache,
    const boost::intrusive_ptr<glitch::gui::IGUIEnvironment> &gui)
    : glitch::scene::CSceneManager(driver, fileSystem,
                                   boost::intrusive_ptr<glitch::scene::ICuller>(
                                       new (SCENE_MANAGER_FILE, 277, 1) CCustomCuller),
                                   cursorControl, meshCache, gui)
{
    parameterIds[0] = -1;
    parameterIds[1] = -1;
    parameterIds[2] = -1;
    registrationDelay = 0;
}

// The root node goes first, then the manager.
CCustomSceneManager::~CCustomSceneManager()
{
    if (lowResCity.get()) {
        lowResCity.get()->root->removeAll();
        lowResCity = 0;
    }
}

CLowResCitySceneManager *CCustomSceneManager::getLowResCitySceneManager()
{
    return lowResCity.get();
}

// Creates the low-resolution city's manager on the first call and puts the city in it.
void CCustomSceneManager::setLowResCity(const boost::intrusive_ptr<glitch::scene::ISceneNode> &city)
{
    if (lowResCity.get())
        return;
    lowResCity = new (SCENE_MANAGER_FILE, 257, 1) CLowResCitySceneManager(
        driver, reinterpret_cast<boost::intrusive_ptr<glitch::io::IFileSystem> &>(fileSystem),
        reinterpret_cast<boost::intrusive_ptr<glitch::gui::ICursorControl> &>(cursorControl),
        reinterpret_cast<boost::intrusive_ptr<glitch::scene::IMeshCache> &>(meshCache),
        reinterpret_cast<boost::intrusive_ptr<glitch::gui::IGUIEnvironment> &>(gui));
    lowResCity->root->addChild(city);
    CStreamTextureManager::Get()->UpdateStreamTexture(city->getMaterial(0), 0);
}
