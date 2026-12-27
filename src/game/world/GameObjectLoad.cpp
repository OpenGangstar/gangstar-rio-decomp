// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "GameObject.h"

void GameObject::Load(const Structs::GameObject &data, glitch::collada::CColladaFactory *factory)
{
    destroyed = (flags & 16) != 0;
    LevelObject::Load(data, factory);
    manager->addToGrid(this);
    setTypeFlag(3);
    initialHealth = maximumHealth = health = data.health;
    lockScale = data.lockScale;
    lockOffset = data.lockOffset;
    persistent = data.persistent;
    hasCollision = data.hasCollision;
    threatFactor = data.threatFactor;
    highlightOffset = data.highlightOffset;
    if (!hasNodePool() && (flags & FLAG_ENABLED))
        init();

    animation = 0;
    if (sceneNode) {
        const glitch::scene::AnimatorList &animators = sceneNode->getAnimators();
        glitch::scene::AnimatorList::const_iterator it = animators.begin();
        if (it == animators.end())
            return;
        animation = (*it)->getTimelineController();
        animation->setSpeed(1.0f);
        if (!destroyed)
            animation->setClip("idle");
        else
            animation->setClip("destroyed");
    }
}
