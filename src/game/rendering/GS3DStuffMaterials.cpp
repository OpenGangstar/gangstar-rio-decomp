// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-early-inlining
// -fno-early-inlining is fitted and stands for other callers or larger helpers in retail's file, which are not known:
// without it GS3DStuff::ChangeMaterialTexture() has 256 bytes in place of 264.
// The material functions of GS3DStuff; the rest is in GS3DStuff.cpp, which is
// built without -fno-early-inlining. Only the material parts of the class are declared.
// Most bodies follow gangstar-mv-decomp and gangstar-wch-decomp,
// src/game/rendering/GS3DStuff.cpp; the Rio-only ones are new.
// Class views are partial; unknown slots follow the retail vtables.
//
// GS3DStuff::TestSegment is an altered copy of the Box2D polygon segment test,
// and the b2 types are altered partial declarations.
// Copyright (c) 2006-2009 Erin Catto http://www.gphysics.com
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
// 2. Altered source versions must be plainly marked as such, and must not be
// misrepresented as being the original software.
// 3. This notice may not be removed or altered from any source distribution.
extern "C" {
char *strstr(const char *text, const char *part);
char *strchr(const char *text, int character);
unsigned int strlen(const char *text);
void *memcpy(void *destination, const void *source, unsigned int size);
float sinf(float angle);
float cosf(float angle);
void __assert2(const char *file, int line, const char *function, const char *expression);
}

void operator delete(void *memory);
void CustomFree(void *memory, int flags);

template <class T> class GameAllocator {
public:
    static void deallocate(void *memory) { CustomFree(memory, 0); }
};

namespace std {
template <class T> struct char_traits;

template <class T, class Traits, class Allocator> class basic_string {
public:
    basic_string(const basic_string &other);
    ~basic_string();
    const T *c_str() const { return text; }
    __attribute__((always_inline)) unsigned int size() const { return reinterpret_cast<const unsigned int *>(text)[-3]; }

private:
    T *text;
};

template <class T, class Allocator> class vector {
public:
    vector() : first(0), last(0), limit(0) {}
    ~vector()
    {
        if (first)
            Allocator::deallocate(first);
    }
    __attribute__((always_inline)) unsigned int size() const { return last - first; }
    T &operator[](unsigned int index) { return first[index]; }
    const T &operator[](unsigned int index) const { return first[index]; }
    void push_back(const T &value);

private:
    T *first;
    T *last;
    T *limit;
};
}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > String;

namespace boost {
template <class T> class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
    intrusive_ptr(T *pointer) : px(pointer)
    {
        if (px != 0)
            intrusive_ptr_add_ref(px);
    }
    ~intrusive_ptr();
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

namespace glf {
class Console {
public:
    static void Println(const char *format, ...);
};
}

namespace glitch {
class IReferenceCountedBase {
public:
    int references;
};

class IReferenceCounted {
public:
    virtual ~IReferenceCounted();
};

void intrusive_ptr_add_ref(const IReferenceCountedBase *object);
void intrusive_ptr_release(const IReferenceCounted *object);

template <class T> class ISharedMemoryBlockHeader {
};

namespace core {
template <class T> class vector3d {
public:
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d &other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d &operator=(const vector3d &other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }
    vector3d operator+(const vector3d &other) const { return vector3d(X + other.X, Y + other.Y, Z + other.Z); }
    vector3d operator-(const vector3d &other) const { return vector3d(X - other.X, Y - other.Y, Z - other.Z); }
    vector3d operator*(T scale) const { return vector3d(X * scale, Y * scale, Z * scale); }
    T getLengthSQ() const { return X * X + Y * Y + Z * Z; }
    T getDistanceFromSQ(const vector3d &other) const;
    void set(T x, T y, T z)
    {
        X = x;
        Y = y;
        Z = z;
    }

    T X, Y, Z;
};

template <class T> class aabbox3d {
public:
    aabbox3d(const vector3d<T> &low, const vector3d<T> &high) : MinEdge(low), MaxEdge(high) {}
    vector3d<T> getCenter() const { return (MaxEdge + MinEdge) * 0.5f; }
    void getEdges(vector3d<T> *edges) const
    {
        const vector3d<T> middle((MaxEdge.X + MinEdge.X) * 0.5f, (MaxEdge.Y + MinEdge.Y) * 0.5f,
                                 (MaxEdge.Z + MinEdge.Z) * 0.5f);
        const vector3d<T> diagonal = middle - MaxEdge;
        edges[0].set(middle.X + diagonal.X, middle.Y + diagonal.Y, middle.Z + diagonal.Z);
        edges[1].set(middle.X + diagonal.X, middle.Y - diagonal.Y, middle.Z + diagonal.Z);
        edges[2].set(middle.X + diagonal.X, middle.Y + diagonal.Y, middle.Z - diagonal.Z);
        edges[3].set(middle.X + diagonal.X, middle.Y - diagonal.Y, middle.Z - diagonal.Z);
        edges[4].set(middle.X - diagonal.X, middle.Y + diagonal.Y, middle.Z + diagonal.Z);
        edges[5].set(middle.X - diagonal.X, middle.Y - diagonal.Y, middle.Z + diagonal.Z);
        edges[6].set(middle.X - diagonal.X, middle.Y + diagonal.Y, middle.Z - diagonal.Z);
        edges[7].set(middle.X - diagonal.X, middle.Y - diagonal.Y, middle.Z - diagonal.Z);
    }

    vector3d<T> MinEdge;
    vector3d<T> MaxEdge;
};

template <class T> class rect {
public:
    rect(T x, T y, T x2, T y2) : left(x), top(y), right(x2), bottom(y2) {}

    T left, top, right, bottom;
};

namespace detail {
template <class T, class Id, bool Flag, class Properties, class Traits> class SIDedCollection {
public:
    Id getId(const char *name) const;
};
}
}

namespace video {
enum E_ORIENTATION { EOO_0 = 0, EOO_2 = 2, EOO_3 = 3 };
enum E_MATERIAL_TYPE { EMT_SOLID = 0 };
enum E_SHADER_PARAMETER_TYPE { ESPT_TEXTURE = 2 };
struct SShaderParameterDef;
class IVideoDriver;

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

namespace detail {
template <class T> struct SIsValidSetMaterialParamaterOverload {
    static const bool value = true;
};

namespace globalmaterialparametermanager {
struct SPropeties;
struct SValueTraits;
class SEmptyBase {
};
}

template <class Material, class Header> class IMaterialParameters {
public:
    template <class T>
    typename boost::enable_if<SIsValidSetMaterialParamaterOverload<T>, bool>::type
    setParameter(unsigned short id, unsigned int index, const T &value);
    template <class T>
    typename boost::enable_if<SIsValidSetMaterialParamaterOverload<T>, bool>::type
    setParameterCvt(unsigned short id, unsigned int index, const T &value);
};
}

class CGlobalMaterialParameterManager
    : public core::detail::SIDedCollection<SShaderParameterDef, unsigned short, false,
                                           detail::globalmaterialparametermanager::SPropeties,
                                           detail::globalmaterialparametermanager::SValueTraits>,
      public detail::IMaterialParameters<CGlobalMaterialParameterManager,
                                         detail::globalmaterialparametermanager::SEmptyBase> {
};

class ITextureBase {
public:
    virtual ~ITextureBase();
};

class ITexture : public ITextureBase, public IReferenceCountedBase {
};

class CMaterialRenderer {
public:
    unsigned short getParameterID(E_SHADER_PARAMETER_TYPE type, unsigned short index, bool unknown) const;
    unsigned short getParameterID(const char *name, unsigned short index) const;
};

class CMaterial : public detail::IMaterialParameters<CMaterial, ISharedMemoryBlockHeader<CMaterial> > {
public:
    unsigned char getTechnique() const;

    int references;
    boost::intrusive_ptr<CMaterialRenderer> renderer;
};

class CVertexAttributeMap;
}

namespace collada {
class CColladaFactory;
}

namespace video {
class CMaterialRendererManager {
public:
    boost::intrusive_ptr<CMaterial> createMaterialInstance(E_MATERIAL_TYPE type, collada::CColladaFactory *factory);
    unsigned short createMaterialRenderer(E_MATERIAL_TYPE type, collada::CColladaFactory *factory);
    boost::intrusive_ptr<CMaterial> getMaterialInstance(unsigned short renderer, bool unknown);
    unsigned short getSolidRenderer()
    {
        if (solidRenderer == 0xffff)
            return createMaterialRenderer(EMT_SOLID, 0);
        return solidRenderer;
    }

    unsigned char unknown_00[96];
    unsigned short solidRenderer;
};

class CTextureManager {
public:
    boost::intrusive_ptr<ITexture> getTexture(const char *path, const char *unknown);
};

class C2DDriver {
public:
    void draw2DRectangle(SColor color, const core::rect<int> &area, const core::rect<int> *clip);
};

class IVideoDriver {
public:
    void setOrientation(E_ORIENTATION orientation);
    void setMaterial(const boost::intrusive_ptr<CMaterial> &material, unsigned char technique,
                     const boost::intrusive_ptr<CVertexAttributeMap> *attributes);

    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void unknown_10();
    virtual void unknown_14();
    virtual void unknown_18();
    virtual void unknown_1c();
    virtual void drawLines(const core::vector3d<float> *positions, const unsigned short *indexes,
                           const SColor *colors, unsigned int indexCount, unsigned int lineCount);

    unsigned char unknownData_04[192];
    CMaterialRendererManager *materials;
    CTextureManager *textures;
    int unknownData_cc;
    CGlobalMaterialParameterManager *globalParameters;
};
}

namespace scene {
class SViewFrustum;

enum E_SCENE_NODE_TYPE {
    ESNT_ANY = 0x5f796e61,
    ESNT_COLLADA_MESH = 0x6d656164,
    ESNT_COLLADA_MODULAR = 0x4d656164,
    ESNT_COLLADA_SKINNED = 0x73656164,
    ESNT_COLLADA_ROOT = 0x72656164
};

struct SListHook {
    SListHook *next;
    SListHook *previous;
};

class ISceneNodeBase {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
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
    virtual const char *getDebugName() const;
    virtual void unknown_3c();
    virtual void unknown_40();
    virtual void unknown_44();
    virtual void unknown_48();
    virtual void unknown_4c();
    virtual void unknown_50();
    virtual void setVisible(bool visible);
    virtual void unknown_58();
    virtual void unknown_5c();
    virtual void unknown_60();
    virtual void unknown_64();
    virtual const char *getName() const;
    virtual void unknown_6c();
    virtual void unknown_70();
    virtual void unknown_74();
    virtual void unknown_78();
    virtual void remove();
    virtual void unknown_80();
    virtual void unknown_84();
    virtual void unknown_88();
    virtual void unknown_8c();
    virtual void unknown_90();
    virtual void unknown_94();
    virtual void unknown_98();
    virtual void unknown_9c();
    virtual void unknown_a0();
    virtual void unknown_a4();
    virtual void unknown_a8();
    virtual void unknown_ac();
    virtual void unknown_b0();
    virtual void unknown_b4();
    virtual void unknown_b8();
    virtual void unknown_bc();
    virtual void unknown_c0();
    virtual E_SCENE_NODE_TYPE getType() const;
};

class ISceneNode : public ISceneNodeBase, public SListHook {
public:
    struct ChildIterator {
        explicit ChildIterator(SListHook *hook) : hook(hook) {}
        ISceneNode *operator*() const { return static_cast<ISceneNode *>(hook); }
        ChildIterator &operator++()
        {
            hook = hook->next;
            return *this;
        }
        bool operator!=(const ChildIterator &other) const { return hook != other.hook; }
        bool operator==(const ChildIterator &other) const { return hook == other.hook; }

        SListHook *hook;
    };

    struct ChildList : public SListHook {
        ChildIterator begin() { return ChildIterator(next); }
        ChildIterator end() { return ChildIterator(this); }
    };

    void updateAbsolutePosition(bool recursive);
    core::vector3d<float> getAbsolutePosition() const;
    ChildList &getChildren() const;
    boost::intrusive_ptr<ISceneNode> getSceneNodeFromUID(const char *name);

    unsigned char unknownData_0c[204];
    ISceneNode *parent;
    ChildList children;
};

}

namespace collada {
class CRootSceneNode : public scene::ISceneNode {
public:
    boost::intrusive_ptr<video::CMaterial> getMaterial(const char *name, video::IVideoDriver *driver);
};
}
}

glitch::video::IVideoDriver *GetVideoDriver();

class GS3DStuff {
public:
    static boost::intrusive_ptr<glitch::video::CMaterial> CreateMaterial(const char *textureName,
                                                                         glitch::video::E_MATERIAL_TYPE type);
    static void ChangeMaterialTexture(boost::intrusive_ptr<glitch::video::CMaterial> &material,
                                      glitch::video::ITexture *texture);
    static void ChangeMaterialTexture(boost::intrusive_ptr<glitch::video::CMaterial> &material,
                                      boost::intrusive_ptr<glitch::video::ITexture> &texture);
};

boost::intrusive_ptr<glitch::video::CMaterial> GS3DStuff::CreateMaterial(const char *textureName,
                                                                         glitch::video::E_MATERIAL_TYPE type)
{
    glitch::video::IVideoDriver *driver = GetVideoDriver();
    boost::intrusive_ptr<glitch::video::CMaterial> material = driver->materials->createMaterialInstance(type, 0);
    boost::intrusive_ptr<glitch::video::ITexture> texture = driver->textures->getTexture(textureName, 0);
    if (texture.get()) {
        const unsigned short id = material->renderer->getParameterID(glitch::video::ESPT_TEXTURE, 0, false);
        material->setParameter(id, 0, texture);
    }
    return material;
}

void GS3DStuff::ChangeMaterialTexture(boost::intrusive_ptr<glitch::video::CMaterial> &material,
                                      boost::intrusive_ptr<glitch::video::ITexture> &texture)
{
    const unsigned short id = material->renderer->getParameterID(glitch::video::ESPT_TEXTURE, 0, false);
    if (id != 0xffff)
        material->setParameter(id, 0, texture);
}
