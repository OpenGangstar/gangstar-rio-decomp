// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Partial layouts; members named unknown_ and most other member names are inferred.
#include "LevelObject.h"

namespace boost {
template <bool Condition, typename T>
struct enable_if_c {
    typedef T type;
};
template <typename Condition, typename T>
struct enable_if : enable_if_c<Condition::value, T> {
};
}

namespace glitch {

template <typename T>
struct ISharedMemoryBlockHeader;

namespace video {

class CMaterialRenderer : public IReferenceCounted {
public:
    unsigned short getParameterID(const char *name, unsigned short start) const;
};

namespace detail {

template <typename T>
struct SIsValidSetMaterialParamaterOverload {
    enum { value = 1 };
};

template <typename Owner, typename Header>
class IMaterialParameters {
public:
    template <typename T>
    typename boost::enable_if<SIsValidSetMaterialParamaterOverload<T>, bool>::type
    setParameter(unsigned short id, unsigned int index, const T &value);

    int references;
};

}

// The first word counts the references.
class CMaterial : public detail::IMaterialParameters<CMaterial, ISharedMemoryBlockHeader<CMaterial> > {
public:
    ~CMaterial();
    void grab() const;
    void removeFromRootSceneNode() const;
    int getReferences() const { return references; }
    const boost::intrusive_ptr<CMaterialRenderer> &getRenderer() const { return renderer; }

private:
    boost::intrusive_ptr<CMaterialRenderer> renderer;
};

// Lowers a counter and returns its new value. Unnamed in retail.
int lowerReferences(const CMaterial *material, int amount);

inline void intrusive_ptr_release(const CMaterial *material)
{
    if (material->getReferences() == 2)
        material->removeFromRootSceneNode();
    if (lowerReferences(material, 1) == 0)
        delete material;
}

}

}

namespace boost {
// Retail calls this destructor where it is used once.
template <>
__attribute__((noinline)) intrusive_ptr<glitch::video::CMaterial>::~intrusive_ptr()
{
    if (px)
        intrusive_ptr_release(px);
}
}

void LevelObject::AttachedParticleSystem::fade(float alpha)
{
    boost::intrusive_ptr<glitch::video::CMaterial> material = node->getMaterial(0);
    if (material.get()) {
        const unsigned short parameter = material->getRenderer()->getParameterID("Object_Alpha", 0);
        if (parameter != 65535)
            material->setParameter(parameter, 0, alpha);
    }
    if (alpha == 0.0f)
        drop();
}
