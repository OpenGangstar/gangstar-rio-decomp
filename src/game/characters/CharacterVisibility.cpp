// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Placement and visibility of the model and its shadow. The explicit
// instantiation keeps the null check of the node pointer as in the retail code.
#include "CharacterInternal.h"

// Stand-in for uses elsewhere in the retail file: without it Character::updateVisibility has 480 bytes in place of 484.
template glitch::scene::ISceneNode *boost::intrusive_ptr<glitch::scene::ISceneNode>::operator->() const;

void Character::updateVisibility()
{
    if (!hasState(STATE_HIDDEN)) {
        glitch::scene::ISceneNode *node = sceneNode.operator->();
        if (!node->isTrulyVisible())
            node->setVisible(true);
        if (shadowNode) {
            if (!isInWater() && !isInAVehicle() && !isDead()) {
                if (!shadowNode->isTrulyVisible())
                    shadowNode->setVisible(true);
            } else {
                shadowNode->setVisible(false);
            }
        }
    } else {
        if (sceneNode->isTrulyVisible())
            sceneNode->setVisible(false);
        if (shadowNode && shadowNode->isTrulyVisible())
            shadowNode->setVisible(false);
    }
}

void Character::updateSceneNode()
{
    if (!isInAVehicle() && !enterVehicleInstantly && body)
        LevelObject::SetPosition(Vector3(body->transform.position.x * 100.0f, body->transform.position.y * 100.0f, GetPosition().Z));
    sceneNode->setRotation(GetRotation());
    Vector3 position;
    if (mainAnimation.clip.priority == 8)
        position = attachNode->getAbsolutePosition();
    else
        position = sceneNode->getAbsolutePosition();
    position.Z = unknown_87c + 6.0f;
    if (shadowNode) {
        shadowNode->setPosition(position);
        glitch::core::quaternion rotation;
        Vector3 euler;
        GetRotation().toEuler(euler);
        const float angle = euler.Z;
        rotation.rotationFromTo(Vector3(0.0f, 0.0f, 1.0f), physicAttributes->ground->normal);
        const glitch::core::quaternion turn(angle, Vector3(0.0f, 0.0f, 1.0f));
        shadowNode->setRotation(rotation * turn);
    }
    PhysicAttributes::Ground *ground = physicAttributes->ground;
    if (ground->unknown_34) {
        glitch::core::quaternion rotation;
        rotation.rotationFromTo(Vector3(0.0f, 0.0f, 1.0f), ground->normal);
        if (shadowNode)
            shadowNode->setRotation(rotation);
    }
}
