// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// NPC::setTransparent fades the materials of the model of an NPC.
// Leaving the loop body with "continue" for a shadow, and testing the pointer again behind it, gives the material two registers
// and keeps the null test before its release, as in retail. Member names are inferred; unknown_ members are padding.

#include "Character.h"

extern "C" int strcmp(const char *left, const char *right);

namespace glitch {
namespace collada {

struct CResFile : public IReferenceCounted {
    struct Library {
        unsigned char unknown_00[100];
        int materialCount;
    };
    struct Resource {
        unsigned char unknown_00[32];
        Library *library;
    };

    unsigned char unknown_08[8];
    Resource *resource;
};

class CRootSceneNode : public scene::ISceneNode {
public:
    int getMaterialTotal() const { return file->resource->library->materialCount; }

private:
    unsigned char unknown_n[0x124 - 0x100];
    boost::intrusive_ptr<CResFile> file;
};

}

namespace core {

template <typename T>
inline T clamp(const T value, const T low, const T high)
{
    return value > high ? high : (value < low ? low : value);
}

}
}

class EnvZone;

class EnvZoneMgr {
public:
    struct Lighting {
        unsigned char unknown_00[8];
        bool unknown_08;
    };
    struct Zone {
        unsigned char unknown_00[228];
        Lighting *lighting;
    };

    static EnvZoneMgr *Get();

    EnvZone *previousZone; // Name inferred.
    Zone *zone;
};

// Destroys and frees the material in two steps.
inline bool dropMaterial(const glitch::video::CMaterial *material)
{
    if (glitch::video::lowerReferences(material, 1) == 0) {
        material->~CMaterial();
        operator delete(const_cast<glitch::video::CMaterial *>(material));
        return true;
    }
    return false;
}

// Tells whether only the root scene node still shares the material; name inferred. The null test folds away. It changes how
// often GCC expects the removal, and with that the place of one cold block; its form in the original is not known.
static inline bool isLastShare(const glitch::video::CMaterial *material)
{
    return material && material->references == 2;
}

// Releases one reference; name inferred. The attribute stands for the other callers in the unit: it delays the
// inlining, which decides the estimates of the loops and the order of the cold blocks.
static __attribute__((used)) inline void releaseMaterial(const glitch::video::CMaterial *material)
{
    if (isLastShare(material))
        material->removeFromRootSceneNode();
    dropMaterial(material);
}

namespace boost {

template <>
inline intrusive_ptr<glitch::video::CMaterial>::~intrusive_ptr()
{
    if (px)
        releaseMaterial(px);
}

}

// Selects the blended technique unless the material has it already; name inferred.
static inline void setTransparentTechnique(glitch::video::MaterialPointer &material, bool isSet)
{
    if (isSet)
        return;
    const unsigned char technique = material->renderer->getTechniqueID("L1_----_Al_----_----_----_Dm");
    if (technique != 0xff)
        material->technique = technique;
}

class NPC : public Character {
public:
    virtual ~NPC();
    virtual void Update(int elapsed);
    void setTransparent(bool transparent, float level);

private:
    unsigned char unknown_b10[8];
    int sound; // Name inferred.
    unsigned char unknown_b1c[4];
    vox::EmitterHandle speech; // Name inferred.
};

void NPC::setTransparent(bool transparent, float level)
{
    if (!transparent) {
        glitch::collada::CRootSceneNode *root = static_cast<glitch::collada::CRootSceneNode *>(sceneNode.get());
        if (root) {
            for (int i = 0; i < root->getMaterialTotal(); ++i) {
                glitch::video::MaterialPointer material = root->getMaterial(i);
                if (material.get() && strcmp(material->getName(), "shadow") == 0)
                    continue;
                if (material.get()) {
                    const unsigned short alpha = material->renderer->getParameterID("Object_Alpha", 0);
                    if (alpha != 0xffff)
                        material->setParameter(alpha, 0, 1.0f);
                    if (unknown_6e9) {
                        const unsigned char technique = material->renderer->getTechniqueID("L1_----_Al_----_----_----_Dm");
                        if (technique != 0xff && material->technique == technique) {
                            material->technique = material->renderer->getTechniqueID("L1_----_----_----_----_----_----");
                            updateShaderTechnique(EnvZoneMgr::Get()->zone->lighting->unknown_08);
                        }
                    }
                }
            }
        }
        unknown_6e9 = false;
    } else {
        level = glitch::core::clamp(level, 0.0f, 1.0f);
        glitch::collada::CRootSceneNode *root = static_cast<glitch::collada::CRootSceneNode *>(sceneNode.get());
        for (int i = 0; i < root->getMaterialTotal(); ++i) {
            glitch::video::MaterialPointer material = root->getMaterial(i);
            if (material.get() && strcmp(material->getName(), "shadow") == 0)
                continue;
            if (material.get()) {
                const unsigned short alpha = material->renderer->getParameterID("Object_Alpha", 0);
                if (alpha != 0xffff)
                    material->setParameter(alpha, 0, level);
                setTransparentTechnique(material, unknown_6e9);
            }
        }
        unknown_6e9 = true;
    }
}
