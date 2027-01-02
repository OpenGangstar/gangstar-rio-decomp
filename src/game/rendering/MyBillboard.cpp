// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Adapted from gangstar-mv-decomp src/game/rendering/CustomSkyBoxSceneNode.cpp, with the scene node of
// src/game/rendering/CustomBillboardSceneNode.cpp. Rio reaches the active camera through checked pointers.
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
extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);

namespace std {
template <class T> struct char_traits;
template <class T, class Traits, class Allocator> class basic_string;
}

namespace boost {
template <class T> class intrusive_ptr {
public:
    ~intrusive_ptr()
    {
        if (px)
            intrusive_ptr_release(px);
    }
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
    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d &other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d operator+(const vector3d &other) const
    {
        vector3d result(*this);
        result.X += other.X;
        result.Y += other.Y;
        result.Z += other.Z;
        return result;
    }

    T X, Y, Z;
};

template <class T> struct dimension2d {
    T Width, Height;
};

typedef vector3d<float> SceneVector;
typedef std::basic_string<char, std::char_traits<char>, SAllocator<char, memory::EMH_DEFAULT> > SceneName;
}

namespace video {
class CMaterial;
class CVertexStreams;
class SColor;

void intrusive_ptr_release(const CMaterial *material);
}
}

namespace boost {
template <> intrusive_ptr<glitch::video::CVertexStreams>::~intrusive_ptr();
}

namespace glitch {
class IReferenceCounted {
public:
    virtual ~IReferenceCounted() {}
    virtual void onDelete();

    int referenceCount;
};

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
class ICameraSceneNode;
class SRenderTree;
enum E_CULLING_TYPE { EAC_OFF = 0 };

struct CSceneManager {
    unsigned char unknown_000[216];
    const boost::intrusive_ptr<ICameraSceneNode> &getActiveCamera() const { return activeCamera; }
    boost::intrusive_ptr<ICameraSceneNode> activeCamera;
};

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

    void updateAbsolutePosition(bool recursive);
    core::SceneVector getAbsolutePosition() const;

    unsigned char unknown_004[236];
    CSceneManager *sceneManager;
    unsigned char unknown_0f4[44];
};

class ICameraSceneNode : public ISceneNode {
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
    virtual ~CBillboardSceneNode() {}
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

    unsigned char unknown_124[8];
    boost::intrusive_ptr<video::CMaterial> material;
    unsigned char unknown_130[148];
    boost::intrusive_ptr<video::CVertexStreams> vertexStreams;
};
}
}

// Other files instantiate operator-> as well. The compiler has to know, because it expands functions
// with few callers before it orders the blocks.
extern template glitch::scene::ICameraSceneNode *boost::intrusive_ptr<glitch::scene::ICameraSceneNode>::operator->() const;

class MyBillboard : public glitch::scene::CBillboardSceneNode {
public:
    // Stand-in for users elsewhere in the retail file: without used GCC does not emit this function.
    __attribute__((used, noinline)) virtual ~MyBillboard() {}
    void setPositionHack();

    glitch::core::dimension2d<float> billboardSize;
    glitch::core::vector3d<float> offset;
};

// Moves the billboard to the stored offset from the active camera.
void MyBillboard::setPositionHack()
{
    sceneManager->getActiveCamera()->updateAbsolutePosition(true);
    const glitch::core::vector3d<float> absolute = sceneManager->getActiveCamera()->getAbsolutePosition();
    const glitch::core::vector3d<float> position = absolute + offset;
    setPosition(position);
    updateAbsolutePosition(true);
}
