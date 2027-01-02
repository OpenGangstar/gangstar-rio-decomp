// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-early-inlining
// -fno-early-inlining is fitted and stands for other callers or larger helpers in retail's file, which are not known:
// without it Character::attachProp() has 464 bytes in place of 472.
//
// Character functions that work on scene nodes and materials. Retail addresses
// each of the assertion texts in them on its own, without section anchors.
// -fno-early-inlining: see CharacterLateInline.cpp.
#include "CharacterInternal.h"

// Destroys and frees the material in two steps, unlike the release in the
// Character destructor.
inline bool dropMaterial(const glitch::video::CMaterial *material)
{
    if (glitch::video::lowerReferences(material, 1) == 0) {
        material->~CMaterial();
        operator delete(const_cast<glitch::video::CMaterial *>(material));
        return true;
    }
    return false;
}

namespace glitch {

inline void intrusive_ptr_release(const IReferenceCounted *object)
{
    if (__sync_sub_and_fetch(&object->value, 1) == 0) {
        object->onLastRelease();
        delete object;
    }
}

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

void Character::jetpackLean(float horizontal, float vertical, float ratio)
{
    if (isCurrentMainAnimation(178))
        return;
    setAnimation(90, 1.0f, 125, onAnimationEnd, false);
    const int up = AnimationManager::getInstance()->getAnimationID(animations, 90);
    const int down = AnimationManager::getInstance()->getAnimationID(animations, 97);
    setMainAnimationClips(up, down);
    setMainAnimationScale(0.0f, 0.0f);
    static float previousRatio;
    if (down == -1) {
        setMainAnimationWeights(1.0f, 0.0f);
    } else {
        if (g_smooth_ratio)
            smooth(ratio, previousRatio, g_max_dratio_rate);
        if (!g_update_h)
            ratio = 0.0f;
        if (!g_update_v)
            ratio = 1.0f;
        previousRatio = ratio;
        setMainAnimationWeights(ratio, 1.0f - ratio);
    }
    float h = (1.0f - horizontal) * 0.5f; float v = (1.0f - vertical) * 0.5f;
    if (isCurrentPlayer()) {
        static float previousH;
        static float previousV;
        if (g_smooth_h)
            smooth(h, previousH, g_max_dh_rate);
        previousH = h;
        if (g_smooth_v)
            smooth(v, previousV, g_max_dv_rate);
        previousV = v;
    }
    if (!g_update_h)
        h = 0.5f;
    if (!g_update_v)
        v = 0.5f;
    if (g_debug_jetpackLean) {
        static float printedH = -9999.0f;
        static float printedV = -9999.0f;
        static float printedRatio = -9999.0f;
        if (printedH != h || v != printedV || ratio != printedRatio) {
            glf::Console::Println("[h: % f]", h);
            glf::Console::Println("[v: % f]", v);
            glf::Console::Println("[ratio: % f / % f]", ratio, 1.0f - ratio);
            glf::Console::Println("\n");
            printedH = h;
            printedV = v;
            printedRatio = ratio;
        }
    }
    setMainAnimationFrame(h, v);
}

void Character::attachProp(const Prop *newProp)
{
    if (prop == newProp)
        detachProp();
    glitch::scene::ISceneNode *hand = getSceneNode()->getSceneNodeFromUID(newProp->handUid).get();
    boost::intrusive_ptr<glitch::scene::ISceneNode> node = newProp->node->getSceneNodeFromUID(newProp->nodeUid);
    if (node.get() && hand) {
        const glitch::core::CMatrix4<float> identity(glitch::core::CMatrix4<float>::EM4CONST_IDENTITY);
        node->setRelativeTransformation(identity);
        hand->addChild(node);
        prop = newProp;
    }
}

float Character::updateSunOcclusion()
{
    const float occlusion = LevelObject::updateSunOcclusion();
    Weapon *weapon = getWeapon();
    if (weapon && weapon->getSceneNode()) {
        glitch::video::MaterialPointer material = weapon->getSceneNode()->getMaterial(0);
        material->setParameter(material->renderer->getParameterID("SunOcclusionFactor", 0), 0, occlusion);
    }
    return occlusion;
}
