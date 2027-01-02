// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "Character.h"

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

class NPC : public Character {
public:
    virtual ~NPC();
    virtual void Update(int elapsed);
    void setTransparent(bool transparent, float level);

private:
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

// Tells whether a dead character may fade out: its death is over and nobody looks at it through the scope.
// Name inferred. As a function of its own it gives the fade the block order of retail.
static bool isDeathOver(const NPC *npc)
{
    return npc->hasState(Character::STATE_DEAD) && !npc->hasState(Character::STATE_DYING)
        && !npc->isInSnipingHUD();
}

void NPC::Update(int elapsed)
{
    if (isDeathOver(this) && (objectFlags & 0x80) && !isActor()) {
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
        if (!isActor()) {
            unknown_6e4 -= elapsed;
            if (unknown_6e4 <= 0) {
                unknown_6e8 = false;
                setTransparent(false, 1.0f);
            } else {
                setTransparent(true, unknown_6e4 / -1000.0f + 1.0f);
            }
        } else {
            unknown_6e8 = false;
            setTransparent(false, 1.0f);
        }
    }
}
