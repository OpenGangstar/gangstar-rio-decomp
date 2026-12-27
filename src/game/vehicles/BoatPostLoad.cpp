// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param large-function-insns=50 --param large-function-growth=20
// Separate from BoatNodes.cpp: retail calls one of the three smart pointer constructors. The parameters stand in for
// the inlining limit that the larger retail source file reached.
#include "Boat.h"

namespace glf {
class Thread {
public:
    static bool sIsMain();
};
}

class SceneNodeManager {
public:
    static SceneNodeManager *getInstance();
    int findOrCreatePool(const char *name, int count, glitch::collada::CColladaFactory *factory);
    glitch::scene::ISceneNode *grab(int pool, LevelObject *object, int unknown, void ***cache, bool unknown2);
};

// The same record as MetatypeInfo, with the list that tells the police apart.
struct CopMetatype {
    unsigned char unknown_00[0x24];
    int *firstCop; // Name inferred.
    int *lastCop;
    unsigned char unknown_2c[12];
};

// Whether objects of this metatype belong to the police.
static inline bool isCop(int metatype)
{
    const CopMetatype &type = reinterpret_cast<const CopMetatype &>(GameObjectManager::sGom.getMetatype(metatype));
    return type.firstCop != type.lastCop && *type.firstCop >= 0;
}

// The list of animators, seen with the smart pointer that retail checks.
struct AnimatorEntry {
    AnimatorEntry *next;
    AnimatorEntry *previous;
    boost::intrusive_ptr<glitch::scene::ISceneNodeAnimator> animator;
};

static inline glitch::scene::ISceneNodeAnimator *firstAnimator(const glitch::scene::ISceneNode *node)
{
    return reinterpret_cast<const AnimatorEntry *const &>(node->getAnimators())->animator.operator->();
}

void Boat::PostLoad(bool unknown)
{
    if (unknown)
        Vehicle::PostLoad(unknown);
    SceneNodeManager *const manager = SceneNodeManager::getInstance();
    if (isCop(metatype)) {
        beaconNode = manager->grab(beaconPool, 0, 0, 0, true);
        beaconNode->setVisible(false);
        hullNode->addChild(beaconNode);
    }
    if (wakeParents[0]) {
        wakeNodes[0] = manager->grab(wakePool, 0, 0, 0, true);
        if (wakeNodes[0]) {
            wakeNodes[0]->setVisible(false);
            glitch::scene::ITimelineController *const timeline = firstAnimator(wakeNodes[0])->getTimelineController();
            if (timeline)
                timeline->setSpeed(0.0f);
            wakeParents[0]->addChild(wakeNodes[0]);
        }
    }
    if (wakeParents[1]) {
        wakeNodes[1] = manager->grab(wakePool, 0, 0, 0, true);
        if (wakeNodes[1]) {
            wakeNodes[1]->setVisible(false);
            glitch::scene::ITimelineController *const timeline = firstAnimator(wakeNodes[1])->getTimelineController();
            if (timeline)
                timeline->setSpeed(0.0f);
            wakeParents[1]->addChild(wakeNodes[1]);
        }
    }
}
