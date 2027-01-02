// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Adapted from the Miami Vindication reconstruction and from Vehicle::_handleDestruction.
#define VEHICLE_CALLS_SOUND_MANAGER
#include "../../src/game/vehicles/Vehicle.h"

// Retail has these copies out of line, which decides the order of the assertion blocks.
template glitch::video::CMaterial *boost::intrusive_ptr<glitch::video::CMaterial>::operator->() const;
template glitch::scene::ISceneNodeAnimator *boost::intrusive_ptr<glitch::scene::ISceneNodeAnimator>::operator->() const;
// A member of SoundManager that is unnamed in retail and that Vehicle.h does not declare.
vox::EmitterHandle startSound(SoundManager *sounds, const char *name, const vector3df &position, bool loop, bool unknown,
                              float fadeTime);

class Boat : public Vehicle {
public:
    virtual void _handleDestruction(int elapsed);

private:
    ISceneNode *hullNode;
    ISceneNode *waterNode;
};

// The scene node as far as its material count, whose slot has no result type in Vehicle.h.
class MaterialNode {
public:
    virtual void slot_000();
    virtual void slot_004();
    virtual void slot_008();
    virtual void slot_00c();
    virtual void slot_010();
    virtual void slot_014();
    virtual void slot_018();
    virtual void slot_01c();
    virtual void slot_020();
    virtual void slot_024();
    virtual void slot_028();
    virtual void slot_02c();
    virtual void slot_030();
    virtual void slot_034();
    virtual void slot_038();
    virtual void slot_03c();
    virtual void slot_040();
    virtual void slot_044();
    virtual void slot_048();
    virtual void slot_04c();
    virtual void slot_050();
    virtual void slot_054();
    virtual void slot_058();
    virtual void slot_05c();
    virtual void slot_060();
    virtual void slot_064();
    virtual void slot_068();
    virtual void slot_06c();
    virtual void slot_070();
    virtual void slot_074();
    virtual void slot_078();
    virtual void slot_07c();
    virtual void slot_080();
    virtual void slot_084();
    virtual void slot_088();
    virtual void slot_08c();
    virtual unsigned int getMaterialCount() const;
};

static inline unsigned int getMaterialCount(const ISceneNode *node)
{
    return reinterpret_cast<const MaterialNode *>(node)->getMaterialCount();
}

// Runs a looping effect.
static inline void startEffect(ISceneNode *node)
{
    glitch::scene::ITimelineController *timeline = node->getAnimators().front()->getTimelineController().get();
    if (timeline) {
        timeline->setCurrentTime((timeline->startTime + timeline->endTime) * 0.5f);
        timeline->setSpeed(1.0f);
    }
}

// Holds an effect at its start, where it shows nothing.
static inline void stopEffect(ISceneNode *node)
{
    glitch::scene::ITimelineController *timeline = node->getAnimators().front()->getTimelineController().get();
    if (timeline) {
        timeline->setCurrentTime(timeline->startTime);
        timeline->setSpeed(0.0f);
    }
}

// Replaces a material pointer; retail expands the assignment here and calls operator= for the other one.
static inline void assignMaterial(boost::intrusive_ptr<glitch::video::CMaterial> &material,
                                  const boost::intrusive_ptr<glitch::video::CMaterial> &source)
{
    boost::intrusive_ptr<glitch::video::CMaterial>(source).swap(material);
}

// Not matching: size equal, 4 of 496 words differ. The two failed-assertion blocks of the stopEffect calls (smoke node
// and fire node) stand in the opposite order in retail, which changes the four branches to and from them. Attempts in
// round 8: 2 (28 forms of the two ratio tests, of the effect helpers and of "used" on them); none changes the order
// without other differences. Round 9, 4 attempts (6 in all, the limit): part of the ratio test or all of it in an inline
// helper (order still wrong), the second ratio test in a helper (8 words), and isWrecked(destroyed, exploding) in the
// test before the fire sound. The last one gives retail's order of the two blocks, but the function is 1,980 bytes
// long: one of two loads of skidPlaying is missing. The burning-boat effects: a destroyed boat burns for six seconds before it explodes, with
// the fire and smoke effects and the looping fire sound; a damaged boat below 30% health smokes; otherwise the effects
// and the sound stop. Retail tests the ratio again for the second part. Below 30% health the hull material switches
// once to the damaged texture.
void Boat::_handleDestruction(int elapsed)
{
    if (effectsParent && isDead()) {
        if (!skidPlaying && !destroyed && !exploding && !unknown_5ec) {
            skidHandle = startSound(SoundManager::getInstance(), "car_fire", GetPosition(), true, true, 0.0f);
            if (SoundManager::getInstance()->isSoundPlaying(skidHandle))
                skidPlaying = true;
        } else if (skidPlaying) {
            SoundManager::getInstance()->setSourcePos(skidHandle, GetPosition());
        }
        unknown_5ec += elapsed;
        if (unknown_5ec >= 6000) {
            unknown_5ec = 0;
            if (this == Lock::getInstance()->target)
                Lock::getInstance()->setTarget(0, true);
            if (!isActor()) {
                const int count = static_cast<int>(getMaterialCount(unknown_0dc));
                for (int i = 0; i < count; ++i) {
                    boost::intrusive_ptr<glitch::video::CMaterial> material = unknown_0dc->getMaterial(i);
                    if (material.get()) {
                        unsigned char id = material->renderer->getTechniqueID("BodyFade");
                        if (id != 255) {
                            if (!gPhonePerf->unknown_109)
                                id += 6;
                            material->technique = id;
                        }
                    }
                }
            }
            waterNode->setVisible(false);
            explode(true, true);
        }
        getFireNode(true)->setVisible(true);
        startEffect(getFireNode(false));
        getSmokeNode(true)->setVisible(true);
        startEffect(getSmokeNode(false));
    } else if (effectsParent) {
        const float ratio = static_cast<float>(health) / static_cast<float>(maxHealth);
        const bool damaged = ratio < 0.3 && ratio > 0.0f;
        if (damaged) {
            getSmokeNode(true)->setVisible(true);
            startEffect(getSmokeNode(false));
        }
        if (!(ratio < 0.3 && ratio > 0.0f)) {
            stopEffect(getSmokeNode(true));
            stopEffect(getFireNode(true));
            if (skidPlaying) {
                SoundManager *sounds = SoundManager::getInstance();
                sounds->stop(skidHandle, 0.0f);
                sounds->resetEmitterHandle(skidHandle);
                skidPlaying = false;
            }
        }
    }

    if (!unknown_56c && static_cast<float>(health) / static_cast<float>(maxHealth) < 0.3) {
        boost::intrusive_ptr<glitch::video::CMaterial> material;
        if (unknown_568) {
            assignMaterial(material, unknown_568->getMaterial(0));
        } else {
            material = unknown_0dc->getMaterial(0);
        }
        GS3DStuff::ChangeMaterialTexture(material, unknown_564);
        unknown_56c = true;
    }
}
