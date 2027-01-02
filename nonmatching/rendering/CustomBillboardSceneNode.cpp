// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Unfinished: CustomBillboardSceneNode::onAnimate, 2 of 318 words differ. In the product
// forward x right, retail multiplies forward.X * right.Z and forward.X * right.Y with the
// forward operand first. Round 7: 6 attempts, searches of 17 to 46 forms, limit reached. GCC orders the factors by SSA
// number, and the sra pass takes the numbers of its PHI results from the released names. Retail needs forward.X below
// right.Y and right.Z, and these below forward.Y and forward.Z. Here right takes the last three released names (43, 195,
// 268) and forward gets new ones, 378 to 380. One more low number released before those three would give retail's order.
// Tried without effect on that: the forms of both vectors, crossProduct, normalize, the assignments, the quaternion
// and the animation code. Round 8: 1 attempt, 36 combinations of chained normalize calls with the order of the
// declarations. None is better.
// Round 10: 4 searches and the usual flags, none better: "used" on the vector, matrix and quaternion helpers, an explicit
// instance of normalize, target by value with operator-, forms of the matrix and of the turn, and two-step forms of the
// vectors.
// Round 12: 3 attempts, searches of 45, 45 and 48 forms, none better: vectors filled field by field, a direction vector
// of its own, the order of the declarations, getTarget() with a pointer as its result, setRotation() with bool or int as
// its result, forms of the cross product, and forms of the code after the turn.
// The destructors match in src/game/rendering/CustomBillboardDestructor.cpp.
// Other matching functions: src/game/rendering/CustomBillboardSceneNode.cpp.
//
// Adapted from gangstar-mv-decomp src/game/rendering/CustomBillboardSceneNode.cpp.
// Rio has other virtual functions and member offsets, passes the time as float and
// expands the quaternion arithmetic. Offsets are those of the retail loads and stores.
//
// Adapted from WCH CustomBillboardSceneNode.cpp at 69988911f45f44aa0abe5305ed57be7161e1d984.
// WCH MIT notice retained at gangstar-mv-decomp/src/game/world/WCH-LICENSE.txt.
// Copyright (C) 2002-2008 Nikolaus Gebhardt
// Altered excerpts of Irrlicht 1.4.2 vector3d, matrix4, quaternion and color interfaces.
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

extern "C" float sqrtf(float value);
extern "C" void* memset(void* destination, int value, unsigned int size);
extern "C" void* memcpy(void* destination, const void* source, unsigned int size);

namespace std {
template<class C> struct char_traits;
template<class C, class T, class A> class basic_string;
}

namespace boost {
template<class T> class intrusive_ptr;
}

namespace glitch {
namespace memory {
enum E_MEMORY_HINT { EMH_DEFAULT = 0 };
}

namespace core {
template<class T, memory::E_MEMORY_HINT Hint> class SAllocator;

template<class T> class vector3d {
public:
    T X, Y, Z;

    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}

    vector3d& operator=(const vector3d& other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }

    vector3d crossProduct(const vector3d& other) const
    {
        vector3d result(*this);
        result.X = Y * other.Z - Z * other.Y;
        result.Y = Z * other.X - X * other.Z;
        result.Z = X * other.Y - Y * other.X;
        return result;
    }

    vector3d& normalize();
};

float reciprocal_squareroot(float value);

template<class T>
inline vector3d<T>& vector3d<T>::normalize()
{
    const T length = X * X + Y * Y + Z * Z;
    if (length != T(0)) {
        const T scale = reciprocal_squareroot(length);
        X *= scale;
        Y *= scale;
        Z *= scale;
    }
    return *this;
}

typedef vector3d<float> SceneVector;

template<class T> class CMatrix4 {
public:
    CMatrix4() : definitelyIdentityMatrix(false) { makeIdentity(); }
    CMatrix4& makeIdentity();

    CMatrix4(const CMatrix4& source) : definitelyIdentityMatrix(false)
    {
        memcpy(this, &source, sizeof(elements) + sizeof(definitelyIdentityMatrix));
    }

    T& mutableElement(unsigned int index)
    {
        definitelyIdentityMatrix = false;
        return elements[index];
    }

    const T& operator[](unsigned int index) const { return elements[index]; }

    void setAxes(const vector3d<T>& right, const vector3d<T>& forward, const vector3d<T>& up)
    {
        definitelyIdentityMatrix = false;
        elements[0] = right.X;
        elements[1] = right.Y;
        elements[2] = right.Z;
        elements[3] = T(0);
        elements[4] = forward.X;
        elements[5] = forward.Y;
        elements[6] = forward.Z;
        elements[7] = T(0);
        elements[8] = up.X;
        elements[9] = up.Y;
        elements[10] = up.Z;
        elements[11] = T(0);
        elements[12] = T(0);
        elements[13] = T(0);
        elements[14] = T(0);
        elements[15] = T(1);
    }

private:
    T elements[16];
    bool definitelyIdentityMatrix;
};

class quaternion {
public:
    explicit quaternion(const CMatrix4<float>& matrix) { *this = matrix; }
    // Retail has a shared copy of this function, so GCC expands it late, after the branch estimates.
    __attribute__((used)) quaternion& operator=(const CMatrix4<float>& m);
    quaternion& normalize();

private:
    float X, Y, Z, W;
};

inline quaternion& quaternion::normalize()
{
    const float length = X * X + Y * Y + Z * Z + W * W;
    if (length != 0.0f) {
        const float scale = reciprocal_squareroot(length);
        X *= scale;
        Y *= scale;
        Z *= scale;
        W *= scale;
    }
    return *this;
}

inline quaternion& quaternion::operator=(const CMatrix4<float>& m)
{
    const float trace = m[0] + m[5] + m[10];
    if (trace > 0.0f) {
        const float root = sqrtf(trace + 1.0f);
        const float scale = 0.5f / root;
        W = root * 0.5f;
        X = (m[9] - m[6]) * scale;
        Y = (m[2] - m[8]) * scale;
        Z = (m[4] - m[1]) * scale;
    } else if (m[0] > m[5] && m[0] > m[10]) {
        const float root = sqrtf(m[0] + 1.0f - m[5] - m[10]);
        const float scale = 0.5f / root;
        X = root * 0.5f;
        Y = (m[1] + m[4]) * scale;
        Z = (m[8] + m[2]) * scale;
        W = (m[9] - m[6]) * scale;
    } else if (m[5] > m[10]) {
        const float root = sqrtf(m[5] + 1.0f - m[0] - m[10]);
        const float scale = 0.5f / root;
        X = (m[1] + m[4]) * scale;
        Y = root * 0.5f;
        Z = (m[6] + m[9]) * scale;
        W = (m[2] - m[8]) * scale;
    } else {
        const float root = sqrtf(m[10] + 1.0f - m[0] - m[5]);
        const float scale = 0.5f / root;
        X = (m[2] + m[8]) * scale;
        Y = (m[6] + m[9]) * scale;
        Z = root * 0.5f;
        W = (m[4] - m[1]) * scale;
    }
    X = -X;
    Y = -Y;
    Z = -Z;
    normalize();
    return *this;
}

typedef std::basic_string<char, std::char_traits<char>, SAllocator<char, memory::EMH_DEFAULT> > SceneName;
template<class T> class aabbox3d;
}

namespace video {
class IVideoDriver;
class SColor {
public:
    SColor(unsigned int alpha, unsigned int red, unsigned int green, unsigned int blue)
        : b(blue), g(green), r(red), a(alpha) {}

    unsigned char b, g, r, a;
} __attribute__((aligned(4)));
}

struct SReferenceCount {
    SReferenceCount() : referenceCount(0) {}
    int referenceCount;
};

// Retail's IReferenceCounted members are header inlines (weak copies attributed to
// Application.cpp). onDelete is declared out of line here only so that this file
// does not emit those copies: per-TU units may not carry the operator delete binding
// that only IReferenceCounted's D0 would use.
class IReferenceCounted : public SReferenceCount {
public:
    virtual ~IReferenceCounted() {}
    virtual void onDelete();
};

struct SEvent;

namespace io {
class IAttributes;
struct SAttributeReadWriteOptions;
class IAttributeExchangingObject : public virtual IReferenceCounted {
public:
    virtual void serializeAttributes(IAttributes* out, SAttributeReadWriteOptions* options) const;
    virtual void deserializeAttributes(IAttributes* in, SAttributeReadWriteOptions* options);
    virtual ~IAttributeExchangingObject();
};

// Inline in the engine header. Its retail copies are attributed to
// CCustomBatchGridSceneNode.cpp, so this file only inlines it and emits no copy.
extern inline __attribute__((gnu_inline)) IAttributeExchangingObject::~IAttributeExchangingObject()
{
}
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
    virtual void serializeAttributes(io::IAttributes* out, io::SAttributeReadWriteOptions* options) const;
    virtual void deserializeAttributes(io::IAttributes* in, io::SAttributeReadWriteOptions* options);
    virtual ~ISceneNode();
    virtual bool onRegisterSceneNode(const void* data);
    virtual void onRegisterSceneNodeCompile(const void* data);
    virtual void onAnimate(float time);
    virtual void onAnimate(unsigned int time);
    virtual void onUpdateTime(float time);
    virtual void onUpdateTime(unsigned int time);
    virtual void render(void* data) = 0;
    virtual void renderCompile(void* data);
    virtual void getRenderTree(SRenderTree* tree);
    virtual unsigned int getRenderVertexCount(void* data) const;
    virtual const char* getName() const;
    virtual void setName(const char* name);
    virtual void setName(const core::SceneName& name);
    virtual const core::aabbox3d<float>& getBoundingBox() const = 0;
    virtual core::aabbox3d<float> getTransformedBoundingBox() const;
    virtual void getTransformedBoundingBox(const void* data, core::aabbox3d<float>& box) const;
    virtual const core::CMatrix4<float>& getAbsoluteTransformation() const;
    virtual void setVisible(bool visible);
    virtual bool isVisible(const void* data) const;
    virtual void getCullingData(ICullingDataConsumer& consumer);
    virtual int getID() const;
    virtual void setID(int id);
    virtual const char* getUID() const;
    virtual unsigned int getScopeID() const;
    virtual void addChild(const boost::intrusive_ptr<ISceneNode>& child);
    virtual bool removeChild(const boost::intrusive_ptr<ISceneNode>& child);
    virtual void removeAll();
    virtual void remove();
    virtual void addAnimator(const boost::intrusive_ptr<ISceneNodeAnimator>& animator);
    virtual void removeAnimator(const boost::intrusive_ptr<ISceneNodeAnimator>& animator);
    virtual void removeAnimators();
    virtual void* getMaterial(unsigned int index) const;
    virtual unsigned int getMaterialCount() const;
    virtual const core::SceneVector& getScale() const;
    virtual void setScale(const core::SceneVector& scale);
    virtual const core::quaternion& getRotation() const;
    virtual void setRotation(const core::quaternion& rotation);
    virtual const core::SceneVector& getPosition() const;
    virtual void setPosition(const core::SceneVector& position);
    virtual void setAutomaticCulling(const void* data, E_CULLING_TYPE type);
    virtual E_CULLING_TYPE getAutomaticCulling(const void* data) const;
    virtual void* getUserProperty() const;
    virtual const char* getUserPropertyStr() const;
    virtual void setTriangleSelector(const boost::intrusive_ptr<ITriangleSelector>& selector);
    virtual void updateAbsolutePositionInternal();
    virtual int getType() const;
    virtual ISceneNode* clone() const;
    virtual void setCameraOffset(float offset);
    virtual float getCameraOffset() const;
    virtual void setRenderingLayer(int layer);
    virtual int getRenderingLayer() const;
    virtual void resetTransform(bool recursive);
    virtual void setAsShadowCaster(bool caster);
    virtual void onDelete();
    virtual void setSceneManager(CSceneManager* manager);
    virtual void onVisibilityChange(bool visible);
    virtual void onChangedSceneManager();

    core::SceneVector getAbsolutePosition() const;

    unsigned char unknown4[284];
};

class ICameraSceneNode : public ISceneNode {
public:
    virtual void setProjectionMatrix(const core::CMatrix4<float>& projection, bool orthogonal);
    virtual const core::CMatrix4<float>& getProjectionMatrix() const;
    virtual const core::CMatrix4<float>& getViewMatrix() const;
    virtual void setTarget(const core::SceneVector& target);
    virtual const core::SceneVector& getTarget() const;
};

class CEmptySceneNode : public ISceneNode {
public:
    virtual ~CEmptySceneNode();
    virtual void render(void* driver);
    virtual const core::aabbox3d<float>& getBoundingBox() const;
    virtual int getType() const;
    virtual ISceneNode* clone() const;
};
}

namespace collada {
class CColladaDatabase;
struct SNode;

class CSceneNode : public scene::CEmptySceneNode {
public:
    virtual ~CSceneNode();
    virtual const char* getUID() const;
    virtual unsigned int getScopeID() const;
    virtual void* getUserProperty() const;
    virtual const char* getUserPropertyStr() const;
    virtual int getType() const;
    virtual void resetTransform(bool recursive);

    virtual void computeBoundingBox();

    unsigned char unknown288[24];
    SNode* node;                                           // +312
    unsigned char unknown316[112];
    scene::ISceneNode* billboardParent;                    // +428
};

class CRootSceneNode : public CSceneNode {
public:
    CRootSceneNode(const CColladaDatabase& database);
    virtual void serializeAttributes(io::IAttributes* out, io::SAttributeReadWriteOptions* options) const;
    virtual void deserializeAttributes(io::IAttributes* in, io::SAttributeReadWriteOptions* options);
    virtual ~CRootSceneNode();
    virtual bool onRegisterSceneNode(const void* data);
    virtual void onAnimate(float time);
    using scene::ISceneNode::onAnimate;
    virtual void getCullingData(scene::ICullingDataConsumer& consumer);
    virtual const char* getUID() const;
    virtual void* getMaterial(unsigned int index) const;
    virtual void setAutomaticCulling(const void* data, scene::E_CULLING_TYPE type);
    virtual scene::E_CULLING_TYPE getAutomaticCulling(const void* data) const;
    virtual int getType() const;
};
}
}

class GS3DStuff {
public:
    static void draw3DLineBuffered(const glitch::core::vector3d<float>& origin,
                                   const glitch::core::vector3d<float>& endpoint,
                                   glitch::video::SColor color);
};

class CameraManager {
public:
    static CameraManager* getInstance();
    glitch::scene::ICameraSceneNode* getCamera() const;
};

class CustomBillboardSceneNode : public glitch::collada::CRootSceneNode {
public:
    CustomBillboardSceneNode(const glitch::collada::CColladaDatabase& database, glitch::collada::SNode* node);
    virtual ~CustomBillboardSceneNode() {}

    void setParent(glitch::scene::ISceneNode* parent);
    virtual void onAnimate(float time);
    using glitch::scene::ISceneNode::onAnimate;
    void debug(glitch::video::IVideoDriver* driver);

private:
    void activateAnimation() { animationActive = true; }

    bool animationActive;                                  // +432
    bool animationLoops;                                   // +433
    unsigned int animationElapsed;                         // +436
    unsigned int animationLength;                          // +440
    unsigned int lastUpdate;                               // +444
    int parentOffsetZ;                                     // +448
};

// Faces the camera on the ground plane, follows the parent (raised by parentOffsetZ)
// and steps the collada animation while it runs.
void CustomBillboardSceneNode::onAnimate(float time)
{
    using glitch::core::CMatrix4;
    using glitch::core::quaternion;
    using glitch::core::SceneVector;

    const SceneVector billboardPosition = getAbsolutePosition();
    SceneVector cameraPosition = CameraManager::getInstance()->getCamera()->getAbsolutePosition();
    const SceneVector& target = CameraManager::getInstance()->getCamera()->getTarget();

    SceneVector up(0.0f, 0.0f, 1.0f);
    SceneVector forward(cameraPosition.X - target.X, cameraPosition.Y - target.Y, 0.0f);
    cameraPosition.Z = 0.0f;
    forward.normalize();
    SceneVector right = up.crossProduct(forward);
    right.normalize();
    up = forward.crossProduct(right);
    up.normalize();

    CMatrix4<float> rotation;
    rotation.setAxes(right, forward, up);
    setRotation(quaternion(rotation));

    if (billboardParent) {
        SceneVector position = billboardParent->getAbsolutePosition();
        position.Z += static_cast<float>(parentOffsetZ);
        setPosition(position);

        if (animationActive) {
            CRootSceneNode::onAnimate(time);
            animationElapsed = static_cast<unsigned int>(animationElapsed + time);
            if (animationElapsed > animationLength) {
                animationElapsed = 0;
                if (!animationLoops)
                    animationActive = false;
            }
        } else {
            CRootSceneNode::onAnimate(0.0f);
        }
    } else {
        CRootSceneNode::onAnimate(time);
    }
}
