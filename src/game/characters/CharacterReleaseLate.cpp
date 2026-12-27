// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-early-inlining
//
// Character functions in which the retail compiler inlined the release of a
// reference-counted object, which it calls out of line in Character.cpp.
#define RELEASE_INLINED
#define DESTROY_TESTS_LAST_FIRST
#include "CharacterInternal.h"

void Character::reparentToWorld(bool update)
{
    glitch::scene::ISceneNode *parent = sceneNode.get()->parent;
    if (parent && update)
        parent->updateAbsolutePosition(true);
    sceneNode.get()->setRelativeTransformation(sceneNode.get()->getAbsoluteTransformation());
    glitch::scene::ISceneNode *node = sceneNode.get();
    World::sWorld.GetObjectRoot()->addChild(node);
    Vector3 euler;
    sceneNode.get()->getRotation().toEuler(euler);
    sceneNode.get()->setRotation(glitch::core::ZRotation(euler.Z));
    if (update)
        sceneNode.get()->updateAbsolutePosition(true);
    if (physicAttributes) {
        PhysicAttributes::Ground *ground = physicAttributes->ground;
        ground->unknown_40 = 999999.0f;
        ground->unknown_38 = 0.0f;
        ground->unknown_3c = 0.0f;
    }
    const Vector3 position = GetPosition();
    setBodyElevation(getBody(), position.Z / 100.0f, sceneNode->getAbsoluteTransformation());
    getBody()->SetTransform(makeVec2(position.X / 100.0f, position.Y / 100.0f), 0.0f);
}

void Character::setVehicle(Vehicle *newVehicle)
{
    vehicle = newVehicle;
    if (sceneNode.get()) {
        std::vector<boost::intrusive_ptr<glitch::scene::ISceneNode>,
            glitch::core::SAllocator<boost::intrusive_ptr<glitch::scene::ISceneNode>, glitch::memory::EMH_DEFAULT> > nodes;
        sceneNode->getSceneNodesFromType(glitch::scene::ESNT_COLLADA_SKINNED, nodes);
        const bool inBoat = vehicle && GameObjectManager::isBoat(vehicle->metatype);
        for (int i = 0; i < nodes.expandedSize(); ++i)
            nodes[i]->setRenderingLayer(inBoat ? 150 : 0);
        sceneNode->getSceneNodesFromType(glitch::scene::ESNT_COLLADA_MODULAR, nodes);
        for (int i = 0; i < nodes.expandedSize(); ++i)
            nodes[i]->setRenderingLayer(inBoat ? 150 : 0);
    }
}
