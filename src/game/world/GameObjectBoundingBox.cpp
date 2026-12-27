// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Retail calls intrusive_ptr<ISceneNode>::operator-> here instead of inlining it, so it is only declared.
#include "GameObject.h"

namespace boost {
template <> glitch::scene::ISceneNode *intrusive_ptr<glitch::scene::ISceneNode>::operator->() const;
}

const glitch::core::aabbox3d<float> &GameObject::getBoundingBox()
{
    if (skinMesh)
        return skinMesh->getTransformedBoundingBox();
    if (collisionNode)
        return collisionMesh.getAABB();
    return sceneNode->getTransformedBoundingBox();
}
