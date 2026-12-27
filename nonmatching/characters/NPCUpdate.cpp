// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Functions of NPC that fade the materials of its model.
// Update has 1312 of 1316 bytes. Sections (retail address: state):
//   4a81cc-4a83d8, 4a83e0-4a8604  tests, states, sound, loop over the materials  exact
//   4a83dc, 4a85f4-4a8604         clamp of the level     retail moves the lower bound out of line, this draft the upper one
//   4a8608-4a8694                 failed assertions      exact
//   4a85bc-4a85d8, 4a8698-4a86ec  cold ends of the fade and of the cover test    exact blocks in another order
// setTransparent has the size of retail; all 65 blocks are exact except that r4 and r5 (the index and the material)
// are exchanged. Three of the failed assertions stand in another order: retail has the two of the change of the
// technique in the transparent loop first.
// Tried for Update: 24 forms of clamp() and 7 of its use, 4 of the cover test, 5 of the end of the fade.
// Tried for setTransparent: 12 forms of the helper, 5 of the loop body, unsigned and shared index, sets of explicit
// instances of the pointer members, the plain release of the material, wider technique types, -fno-early-inlining.
// Cause in Update: the order of the blocks. In retail the block after the five-part condition, with the clamp, has at least
// 5% of the frequency of the entry; here it has 13 of 1268. Also tried: 16 nestings of the condition, helpers for the
// condition, the fade and the end of the fade, each with one and with two callers, and 32 forms of the end.
// Cause in setTransparent: GCC merges the loads of the material pointer into one value, which then gets its register before
// the index. With -fno-tree-copyrename the registers agree with retail, but the size is 1668 of 1672, because the clamp
// is shorter; eight forms of the clamp do not change that. The flag is not used here.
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

class SoundManager {
public:
    static SoundManager *getInstance();
    bool isSoundPlaying(vox::EmitterHandle &emitter);
    void setSourcePos(vox::EmitterHandle &emitter, const Vector3 &position);
};

// The flag that follows the filter in b2Fixture.
struct FixtureView {
    unsigned char unknown_00[58];
    bool isSensor;
};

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
    // Name inferred.
    bool canTakeCover() { return unknown_8f8 && unknown_6b0 && hasGun() && (isActor() || unknown_6de); }
    // Returns the character to the state without cover; name inferred.
    void resetCover()
    {
        if (unknown_554 && coverFixture && !reinterpret_cast<const FixtureView *>(coverFixture)->isSensor)
            coverFixture->body->cover->user = 0;
        unknown_554 = false;
        unknown_557 = true;
        coverMovingLeft = false;
        unknown_559 = false;
        coverCameraState = 4;
        coverEdge = -1;
        unknown_564 = 0.0f;
        coverFixture = 0;
        unknown_5b0 = false;
    }

    unsigned char unknown_b10[8];
    int unknown_b18;
    unsigned char unknown_b1c[4];
    vox::EmitterHandle speech; // Name inferred.
};

void NPC::Update(int elapsed)
{
    if (hasState(STATE_DEAD) && !hasState(STATE_DYING) && !isInSnipingHUD() && (objectFlags & 0x80) && !isActor()) {
        unknown_6e0 += elapsed;
        const float level = glitch::core::clamp(unknown_6e0 / -3000.0f + 1.0f, 0.0f, 1.0f);
        glitch::collada::CRootSceneNode *root = static_cast<glitch::collada::CRootSceneNode *>(sceneNode.get());
        for (int i = 0; i < root->getMaterialTotal(); ++i) {
            glitch::video::MaterialPointer material = root->getMaterial(i);
            if (material.get()) {
                const unsigned short alpha = material->renderer->getParameterID("Object_Alpha", 0);
                if (alpha != 0xffff)
                    material->setParameter(alpha, 0, level);
            }
        }
        if (bloodPuddleParticles.system)
            bloodPuddleParticles.fade(level);
        if (bloodExplosionParticles.system)
            bloodExplosionParticles.fade(level);
        if (miniBloodExplosionParticles.system)
            miniBloodExplosionParticles.fade(level);
        if (level == 0.0f) {
            objectFlags |= 0x1000;
            return;
        }
    }
    if (!isDead()) {
        if (unknown_8f8 && unknown_6b0 && hasGun() && (isActor() || unknown_6de)) {
            if (!unknown_554)
                pollForCover();
        } else {
            resetCover();
        }
        updateState();
    }
    Character::Update(elapsed);
    if (unknown_b18 >= 0) {
        if (SoundManager::getInstance()->isSoundPlaying(speech))
            SoundManager::getInstance()->setSourcePos(speech, GetPosition());
        else
            unknown_b18 = -1;
    }
    if (unknown_6e8) {
        if (isActor()) {
            unknown_6e8 = false;
            setTransparent(false, 1.0f);
        } else {
            unknown_6e4 -= elapsed;
            if (unknown_6e4 <= 0) {
                unknown_6e8 = false;
                setTransparent(false, 1.0f);
            } else {
                setTransparent(true, unknown_6e4 / -1000.0f + 1.0f);
            }
        }
    }
}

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
