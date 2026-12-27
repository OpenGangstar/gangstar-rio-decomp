// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// GS3DStuff::ChangeMaterialType, after gangstar-mv-decomp, src/game/rendering/GS3DStuff.cpp. The class views are
// partial; unknown slots follow the retail vtables.
// NONMATCHING: the size is right (1464 bytes) and 21 of 366 words differ. Two registers are exchanged (fp and r9, for
// the old parameter id and the address of the database), and retail places the assertion of the renderer that is asked
// for the texture parameter first in the last group of assertions instead of last. Tried: other assertion forms, accessors and
// helpers for the renderer, a nested body, exchanged branches, other types of the ids, a counter base class, and
// explicit copies of the pointer members. Those of the copy constructor and the attribute map brought the count from 48
// to 21 words and made a __builtin_expect unnecessary.
extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);
void operator delete(void *memory);

namespace boost {
template <class T>
class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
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
    intrusive_ptr &operator=(const intrusive_ptr &other);
    T *operator->() const
    {
        if (!px)
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__, "px != 0");
        return px;
    }
    operator bool() const { return px != 0; }

private:
    T *px;
};

template <bool Condition, class T = void>
struct enable_if_c {
    typedef T type;
};
template <class T>
struct enable_if_c<false, T> {
};
template <class Condition, class T = void>
struct enable_if : public enable_if_c<Condition::value, T> {
};
}

namespace glitch {
namespace video {
class CMaterial;
class CMaterialRenderer;
class ITexture;
}

namespace collada {
class CRootSceneNode;
}
}

namespace boost {
// The library functions that retail calls instead of expanding them.
template <>
intrusive_ptr<glitch::video::CMaterial>::~intrusive_ptr();
template <>
intrusive_ptr<glitch::video::ITexture>::~intrusive_ptr();
template <>
intrusive_ptr<glitch::video::CMaterialRenderer>::~intrusive_ptr();
template <>
intrusive_ptr<glitch::video::CMaterial>::intrusive_ptr(const intrusive_ptr &other);
// Not exported by retail.
template <>
__attribute__((visibility("hidden"))) intrusive_ptr<glitch::collada::CRootSceneNode>::intrusive_ptr();
}

namespace glitch {
class IReferenceCountedBase {
public:
    int references;
};

class IReferenceCounted : public IReferenceCountedBase {
public:
    virtual ~IReferenceCounted();
};

void intrusive_ptr_release(const IReferenceCounted *object);
int raiseReferences(const int *references, int amount);
int lowerReferences(const int *references, int amount);

template <class T>
class ISharedMemoryBlockHeader {
};

namespace video {
enum E_SHADER_PARAMETER_TYPE { ESPT_TEXTURE = 2, ESPT_COLOR = 6 };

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
template <class T>
struct SIsValidSetMaterialParamaterOverload {
    static const bool value = true;
};

namespace materialrenderermanager {
struct SProperties;
}

template <class Material, class Header>
class IMaterialParameters {
public:
    template <class T>
    typename boost::enable_if<SIsValidSetMaterialParamaterOverload<T>, bool>::type
    getParameter(unsigned short id, unsigned int index, T &value) const;
    template <class T>
    typename boost::enable_if<SIsValidSetMaterialParamaterOverload<T>, bool>::type
    setParameter(unsigned short id, unsigned int index, const T &value);
};
}

class ITexture;

class CMaterialRenderer {
public:
    unsigned short getParameterID(E_SHADER_PARAMETER_TYPE type, unsigned short index, bool unknown) const;
    unsigned char getTechniqueID(const char *name) const;

    int references;
};

inline void intrusive_ptr_add_ref(const CMaterialRenderer *renderer) { raiseReferences(&renderer->references, 1); }

class CMaterial : public detail::IMaterialParameters<CMaterial, ISharedMemoryBlockHeader<CMaterial> > {
public:
    static boost::intrusive_ptr<CMaterial> allocate(const boost::intrusive_ptr<CMaterialRenderer> &renderer,
                                                    const char *name, unsigned char technique);
    void setTechnique(unsigned char id) { technique = id; }

    int references;
    boost::intrusive_ptr<CMaterialRenderer> renderer;
    unsigned char technique;
};

class CMaterialVertexAttributeMap {
public:
    ~CMaterialVertexAttributeMap();

    int references;
};

inline void intrusive_ptr_release(const CMaterialVertexAttributeMap *map)
{
    if (!lowerReferences(&map->references, 1))
        delete map;
}
}

namespace core {
namespace detail {
namespace sidedcollection {
struct SValueTraits;
}

template <class T, class Id, bool Flag, class Properties, class Traits>
class SIDedCollection {
public:
    const T &get(Id id) const
    {
        if (id >= size())
            return Invalid;
        return entries[id].value;
    }

private:
    struct SEntry {
        T value;
        void *name;
    };

    unsigned int size() const { return entriesEnd - entries; }

    static const T Invalid;

    unsigned char unknown_00[24];
    SEntry *entries;
    SEntry *entriesEnd;
};
}
}

namespace video {
class CMaterialRendererManager
    : public core::detail::SIDedCollection<boost::intrusive_ptr<CMaterialRenderer>, unsigned short, false,
                                           detail::materialrenderermanager::SProperties,
                                           core::detail::sidedcollection::SValueTraits> {
public:
    boost::intrusive_ptr<CMaterialRenderer> getMaterialRenderer(unsigned short id) const { return get(id); }
};

class IVideoDriver {
public:
    unsigned char unknown_00[196];
    CMaterialRendererManager *materials;
};
}

namespace collada {
class CRootSceneNode;
}
}

namespace glitch {
namespace scene {
class IMesh : public IReferenceCounted {
public:
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void unknown_10();
    virtual void unknown_14();
    virtual void unknown_18();
    virtual void unknown_1c();
    virtual void setMaterial(unsigned int index, const boost::intrusive_ptr<video::CMaterial> &material,
                             const boost::intrusive_ptr<video::CMaterialVertexAttributeMap> &attributes);
};
}

namespace collada {
class CColladaFactory;

class CRootSceneNode : public virtual IReferenceCounted {
};

class CColladaDatabase {
public:
    CColladaDatabase(const char *file, CColladaFactory *factory);
    ~CColladaDatabase();
    boost::intrusive_ptr<video::CMaterialRenderer>
    constructEffect(video::IVideoDriver *driver, const char *name,
                    const boost::intrusive_ptr<CRootSceneNode> &root = boost::intrusive_ptr<CRootSceneNode>()) const;

private:
    void *unknown_00[5];
};

class CMeshSceneNode {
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
    virtual void unknown_6c();
    virtual void unknown_70();
    virtual void unknown_74();
    virtual void unknown_78();
    virtual void unknown_7c();
    virtual void unknown_80();
    virtual void unknown_84();
    virtual void unknown_88();
    virtual boost::intrusive_ptr<video::CMaterial> getMaterial(unsigned int index);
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
    virtual void unknown_c4();
    virtual void unknown_c8();
    virtual void unknown_cc();
    virtual void unknown_d0();
    virtual void unknown_d4();
    virtual void unknown_d8();
    virtual void unknown_dc();
    virtual void unknown_e0();
    virtual void unknown_e4();
    virtual void unknown_e8();
    virtual void unknown_ec();
    virtual void unknown_f0();
    virtual void unknown_f4();
    virtual boost::intrusive_ptr<scene::IMesh> getMesh() const;
};
}
}

template boost::intrusive_ptr<glitch::video::CMaterialVertexAttributeMap >::intrusive_ptr();
template boost::intrusive_ptr<glitch::video::CMaterialVertexAttributeMap >::~intrusive_ptr();
template boost::intrusive_ptr<glitch::video::CMaterialRenderer >::intrusive_ptr(const boost::intrusive_ptr<glitch::video::CMaterialRenderer > &);
glitch::video::IVideoDriver *GetVideoDriver();

class GS3DStuff {
public:
    static void ChangeMaterialType(glitch::collada::CMeshSceneNode *node, int index, unsigned int type);
};

// Gives one part of a mesh a new material with the given renderer and moves the texture over. Type 0 selects the
// renderer without a texture from its own file.
void GS3DStuff::ChangeMaterialType(glitch::collada::CMeshSceneNode *node, int index, unsigned int type)
{
    using namespace glitch;
    const video::CMaterialRendererManager *manager = GetVideoDriver()->materials;
    boost::intrusive_ptr<video::ITexture> texture;
    boost::intrusive_ptr<video::CMaterial> oldMaterial = node->getMaterial(index);
    if (!oldMaterial)
        return;
    const unsigned short oldId = oldMaterial->renderer->getParameterID(video::ESPT_TEXTURE, 0, false);
    boost::intrusive_ptr<video::CMaterial> material;
    if (type == 0) {
        collada::CColladaDatabase database("./CustomNonTextured.bdae", 0);
        boost::intrusive_ptr<video::CMaterialRenderer> renderer =
            database.constructEffect(GetVideoDriver(), "Custom Unlit Non Textured");
        material = video::CMaterial::allocate(renderer, 0, 0);
        material->setTechnique(renderer->getTechniqueID("default"));
    } else {
        material = video::CMaterial::allocate(manager->getMaterialRenderer(type), 0, 0);
    }
    if (oldId != 0xffff) {
        node->getMaterial(index)->getParameter(oldId, 0, texture);
        const unsigned short id = material->renderer->getParameterID(video::ESPT_TEXTURE, 0, false);
        material->setParameter(id, 0, texture);
    }
    material->setParameter(material->renderer->getParameterID(video::ESPT_COLOR, 0, false), 0,
                           video::SColor(255, 255, 255, 255));
    node->getMesh()->setMaterial(index, material, boost::intrusive_ptr<video::CMaterialVertexAttributeMap>());
}
