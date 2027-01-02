// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Character::attachWeaponToHand: replaces the node that a hand holds.
#define RELEASE_INLINED
#include "CharacterInternal.h"

// Stand-ins for uses elsewhere in the retail file, here and below: without the first Character::attachWeaponToHand has 400
// bytes in place of 384.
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
