// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// NPC::setTransparent fades the materials of the model of an NPC.
// Has the size of retail (1672 bytes); all 65 blocks are exact except that r4 and r5 (the index and the material) are
// exchanged. Three of the failed assertions stand in another order: retail has the two of the change of the technique in
// the transparent loop first.
// Cause of the registers: GCC merges the loads of the material pointer into one value. It weighs 65,760 against 38,200
// for the index and gets its register first. With -fno-tree-copyrename the registers agree with retail, but the size is
// 1668, because the clamp is shorter; eight forms of the clamp do not change that. The flag is not used here.
// Likely cause of the order: the body of the technique helper has frequency 1029. Between 900 and 1001 its two tests
// would end their traces, and the assertions behind the end of a trace come first.
// Tried earlier: 12 forms of the helper, 5 of the loop body, unsigned and shared index, sets of explicit instances of the
// pointer members, the plain release of the material, wider technique types, -fno-early-inlining.
// Round 11, three attempts: 6 forms of the technique helper with 4 sets of instances; 5 forms of the test for the shadow
// with 8 of the technique; 4 destructors of the pointer with 5 forms of the null test. None is closer.
// Round 14, two attempts: extern template on operator-> and get() of the pointers, which changes nothing here, also with
// -finline-limit=300 -fno-unit-at-a-time; 17 forms with helpers for the alpha value, the shadow test and the technique.
// Round 17, three attempts: the release through a pointer to the block header that CMaterial derives from (GCC drops the
// casts before it joins the values); 48 sets of helpers that are expanded late for the shadow test, the alpha value and the
// release; 12 more forms of the clamp, each also with -fno-tree-copyrename. The joined value comes from PRE: the first load
// of the pointer and the later ones reach the release through one PHI.
#include "../../src/game/characters/Character.h"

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

    int unknown_00;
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

namespace boost {

template <>
inline intrusive_ptr<glitch::video::CMaterial>::~intrusive_ptr()
{
    if (px) {
        const glitch::video::CMaterial *material = px;
        if (material->references == 2)
            material->removeFromRootSceneNode();
        dropMaterial(material);
    }
}

}

// Selects the blended technique unless the material has it already; name inferred. The attribute stands for other
// callers in the unit: it delays the inlining, which gives the early return the frequency of retail.
static __attribute__((used)) inline void setTransparentTechnique(glitch::video::MaterialPointer &material, bool isSet)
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
    void updateShaderTechnique(bool unknown); // A member of LevelObject.

private:
    unsigned char unknown_b10[8];
    int unknown_b18;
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
                if (material.get() && strcmp(material->getName(), "shadow") != 0) {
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
            if (material.get() && strcmp(material->getName(), "shadow") != 0) {
                const unsigned short alpha = material->renderer->getParameterID("Object_Alpha", 0);
                if (alpha != 0xffff)
                    material->setParameter(alpha, 0, level);
                setTransparentTechnique(material, unknown_6e9);
            }
        }
        unknown_6e9 = true;
    }
}
