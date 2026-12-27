// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param large-unit-insns=0 --param inline-unit-growth=110
//
// Character::attachWeaponToHand: replaces the node that a hand holds. The unit
// parameters are fitted; they leave the pointer release partly out of line.
#define RELEASE_INLINED
#include "CharacterInternal.h"

template class boost::intrusive_ptr<glitch::video::CMaterialRenderer>;
template boost::intrusive_ptr<glitch::scene::ISceneNode>::intrusive_ptr(glitch::scene::ISceneNode *);
template boost::intrusive_ptr<glitch::scene::ISceneNode>::~intrusive_ptr();

void Character::attachWeaponToHand(glitch::scene::ISceneNode *hand, glitch::scene::ISceneNode *weapon)
{
    if (!hand)
        return;
    hand->removeAll();
    if (!weapon)
        return;
    const glitch::core::CMatrix4<float> transformation(weapon->getRelativeTransformation());
    const glitch::core::CMatrix4<float> identity(glitch::core::CMatrix4<float>::EM4CONST_IDENTITY);
    weapon->setRelativeTransformation(identity);
    if (weapon->parent) {
        hand->addChild(weapon->parent);
        weapon->parent->setVisible(true);
    } else {
        hand->addChild(weapon);
        weapon->setVisible(true);
    }
    hand->setVisible(true);
}
