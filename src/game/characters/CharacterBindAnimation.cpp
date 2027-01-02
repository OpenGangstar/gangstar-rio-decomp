// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param large-unit-insns=0 --param inline-unit-growth=115
// The inlining limits are fitted and stand for the size of retail's larger source file: without them
// Character::bindAnimation() has 1104 bytes in place of 984.

#define RELEASE_INLINED
#include "CharacterInternal.h"


// These members and the release have many other users in the retail source file.
// The instantiations stand for them: GCC weighs the users of a function when it
// chooses which calls to expand before it reaches the unit growth limit.
template class boost::intrusive_ptr<glitch::video::CMaterialRenderer>;
template boost::intrusive_ptr<glitch::scene::ISceneNode>::intrusive_ptr(glitch::scene::ISceneNode *);
template boost::intrusive_ptr<glitch::scene::ISceneNode>::~intrusive_ptr();

extern int gNumAnim;

namespace GS3DStuff {
glitch::scene::ISceneNode *FindAMesh(glitch::scene::ISceneNode *node);
}

namespace glitch {
class IUserData {
public:
    virtual ~IUserData();
};
}

// The nodes and animators of a skeleton, which the root node refers to.
struct CharacterAnimator::AnimationInfo : public glitch::IUserData {
    glitch::scene::ISceneNode *attachNode;
    SkinMeshes skinMeshes;
    glitch::scene::ISceneNode *shadowNode;
    glitch::scene::ISceneNode *headNode;
    glitch::scene::ISceneNode *aimNode;
    glitch::scene::ISceneNode *lowerAimNode; // Name inferred.
    SceneAnimationSet *animations;
    AnimatorTree *animatorTree;
    int animationDatabase;
};

void Character::bindAnimation(CharacterAnimator::AnimationInfo &info, glitch::scene::ISceneNode *node, bool attachShadow)
{
    if (!node)
        node = sceneNode.get();
    const AnimationInfo *bound = static_cast<AnimationInfo *>(node->userData);
    if (bound) {
        info = *bound;
        node->updateAbsolutePosition(false);
    } else {
        const int database = getAnimationDataBaseID();
        info.animations = new (CHARACTER_FILE, 4824, 1) SceneAnimationSet(database);
        info.animatorTree = new (CHARACTER_FILE, 4825, 1) AnimatorTree();
        info.animatorTree->createTree(node, info.animations);
        ++gNumAnim;
        SkinMeshLod &mesh = info.skinMeshes[0];
        mesh.skin = GS3DStuff::FindAMesh(node);
        mesh.node = mesh.skin->parent;
    }
    info.attachNode = node->getSceneNodeFromUID("Bip01-node").get();
    info.shadowNode = node->getSceneNodeFromUID("shadow-node").get();
    info.headNode = node->getSceneNodeFromUID("Bip01_Head-node").get();
    info.aimNode = node->getSceneNodeFromUID("Bip01_Spine-node").get();
    info.lowerAimNode = node->getSceneNodeFromUID("Bip01_Spine1-node").get();
    if (attachShadow)
        World::sWorld.GetObjectRoot()->addChild(info.shadowNode);
}
