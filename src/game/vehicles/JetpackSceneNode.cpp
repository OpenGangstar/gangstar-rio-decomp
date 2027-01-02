// FLAGS: -O3 -fno-early-inlining -fno-strict-aliasing -fsigned-char
// -fno-early-inlining is fitted and stands for other callers or larger helpers in retail's file, which are not known:
// without it Jetpack::grabSceneNode() has 2864 bytes in place of 2884.

#include "Jetpack.h"

// Whether the scene node is animated. Inferred, as are the two returns, which give the order of the last blocks.
static inline bool hasAnimator(const glitch::scene::AnimatorList &animators)
{
    if (!(animators.begin() != animators.end()))
        return false;
    return true;
}

bool Jetpack::grabSceneNode(int parameterCount, void ***, bool unknown)
{
    if (!parameterCount)
        parameterCount = 27;
    void **parts;
    bool result = Vehicle::grabSceneNode(parameterCount, &parts, unknown);
    wheels[0].node = static_cast<glitch::scene::ISceneNode *>(parts[24]);
    unknown_150 = parts[25];
    collisionNode = static_cast<glitch::scene::ISceneNode *>(parts[26]);
    if (collisionNode)
        collisionMesh.setMesh(collisionNode->getMesh());
    wheels[0].node->getBoundingBox();
    GS3DStuff::SetAlpha(sceneNode.get(), "shadows_alpha", 0.0f);
    enableSkinning(false);
    enableBackfaceCulling(true);
    toggleInterior(false);
    if (flags & 1)
        CreateBody();

    SceneNodeManager *manager = SceneNodeManager::getInstance();
    unknown_8d8[0] = sceneNode->getSceneNodeFromUID("p_firejetpack_00-node").get();
    unknown_8d8[1] = sceneNode->getSceneNodeFromUID("p_firejetpack_01-node").get();
    for (int i = 0; i < 2; ++i) {
        boostNodes[i] = manager->grab(gFireJetpackBoostPoolId, 0, 0, 0, true);
        idleNodes[i] = manager->grab(gFireJetpackIdlePoolId, 0, 0, 0, true);
        smokeNodes[i] = manager->grab(gFireJetpackSmokePoolId, 0, 0, 0, true);
    }
    for (int i = 0; i < 2; ++i) {
        boostNodes[i]->setVisible(false);
        if (glitch::scene::ITimelineController *timeline = boostNodes[i]->getAnimators().front()->getTimelineController().get())
            timeline->setLoop(false);
        unknown_8d8[i]->addChild(boostNodes[i]);
        idleNodes[i]->setVisible(false);
        if (glitch::scene::ITimelineController *timeline = idleNodes[i]->getAnimators().front()->getTimelineController().get())
            timeline->setLoop(false);
        unknown_8d8[i]->addChild(idleNodes[i]);
        smokeNodes[i]->setVisible(false);
        if (glitch::scene::ITimelineController *timeline = smokeNodes[i]->getAnimators().front()->getTimelineController().get())
            timeline->setLoop(false);
        unknown_8d8[i]->addChild(smokeNodes[i]);
    }

    reactorLights.unknown_08 = gJetpackEngineLightBdae.unknown_08;
    reactorLights.unknown_14 = gJetpackEngineLightBdae.unknown_0c;
    reactorLights.pool = manager->findOrCreatePool(gJetpackEngineLightBdae.file, 0, 0);
    reactorLights.SetScene(sceneNode.get());

    glowNode = 0;
    if (sceneNode.get()) {
        const glitch::scene::AnimatorList &animators = sceneNode.get()->getAnimators();
        if (hasAnimator(animators))
            glowNode = reinterpret_cast<AnimatedNode *>(animators.front().get()->getTimelineController().get());
    }
    return result;
}
