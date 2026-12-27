// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param max-jump-thread-duplication-stmts=2
// Separate from LevelObjectSceneNode.cpp because only this function needs the timeline, menu and
// list declarations. Partial layouts; members named unknown_ and most other names are inferred.
#include "../../src/game/world/LevelObject.h"

namespace glitch {
namespace scene {

class ITimelineController : public virtual IReferenceCounted {
public:
    virtual void unknown_slot_00();
    virtual void unknown_slot_04();
    virtual void unknown_slot_08();
    virtual void unknown_slot_0c();
    virtual void unknown_slot_10();
    virtual void unknown_slot_14();
    virtual void unknown_slot_18();
    virtual void unknown_slot_1c();
    virtual void unknown_slot_20();
    virtual void unknown_slot_24();
    virtual void unknown_slot_28();
    virtual void unknown_slot_2c();
    virtual void unknown_slot_30();
    virtual void unknown_slot_34();
    virtual void unknown_slot_38();
    virtual void unknown_slot_3c();
    virtual void unknown_slot_40();
    virtual void setLoop(bool loop); // Name inferred.
};

class ISceneNodeAnimator : public virtual IReferenceCounted {
public:
    virtual void unknown_slot_00();
    virtual void unknown_slot_04();
    virtual void unknown_slot_08();
    virtual void unknown_slot_0c();
    virtual void unknown_slot_10();
    virtual void unknown_slot_14();
    virtual void unknown_slot_18();
    virtual void unknown_slot_1c();
    virtual void unknown_slot_20();
    virtual void unknown_slot_24();
    virtual void unknown_slot_28();
    virtual void unknown_slot_2c();
    virtual void unknown_slot_30();
    virtual void unknown_slot_34();
    virtual void unknown_slot_38();
    virtual void unknown_slot_3c();
    virtual void unknown_slot_40();
    virtual const boost::intrusive_ptr<ITimelineController> &getTimelineController(); // Name inferred.
};

// The first entry of the animator list.
struct AnimatorEntry {
    AnimatorEntry *next;
    AnimatorEntry *previous;
    boost::intrusive_ptr<ISceneNodeAnimator> animator;
};

}
}

namespace boost {
// Retail calls these where they are used.
template <>
glitch::scene::ISceneNode *intrusive_ptr<glitch::scene::ISceneNode>::operator->() const;
template <>
intrusive_ptr<glitch::scene::ISceneNode> &intrusive_ptr<glitch::scene::ISceneNode>::operator=(glitch::scene::ISceneNode *node);
}

class GameObjectManager {
public:
    unsigned char unknown_00[0x28];
    const int *highlightPools; // Scene node pool of each highlight type.
    unsigned char unknown_2c[0x34 - 0x2c];
    const int *highlightIcons; // Map icon of each highlight type.
};

class CHudManager {
public:
    static void displayOnMinimap(LevelObject *object, bool visible, bool unknown);
};

class SceneNodeManager {
public:
    static SceneNodeManager *getInstance();
    glitch::scene::ISceneNode *grab(int id, LevelObject *owner, int unknown, void ***parameters, bool other);
    bool drop(int id, glitch::scene::ISceneNode *node);
};

// Circular list, taken from src/game/missions/MissionConditionStayWithin.cpp.
struct TrackingSpotLink {
    void unhook(); // Unnamed in retail.

    TrackingSpotLink *next;
    TrackingSpotLink *previous;
};

struct TrackingSpot : TrackingSpotLink {
    LevelObject *object;
};

class TrackingSpotList {
public:
    void remove(LevelObject *object)
    {
        TrackingSpotLink *link = end.next;
        for (TrackingSpotLink *last = &end; link != last;) {
            TrackingSpotLink *next = link->next;
            if (static_cast<TrackingSpot *>(link)->object == object) {
                link->unhook();
                CustomFree(link, 0);
            }
            link = next;
        }
    }

private:
    TrackingSpotLink end;
};

class MenuMgr {
public:
    static MenuMgr *getInstance();
    void removeTrackingSpot(LevelObject *object) { trackingSpots.remove(object); }

private:
    unsigned char unknown_000[0xfc];
    TrackingSpotList trackingSpots;
};

// Places a coloured column on the object; -1 removes it.
// Not matching: the size agrees and 6 of 192 words differ, first at +0x1f0. The two assertion blocks for the animator and
// its timeline controller are in the opposite order at the end of the function; every other instruction agrees.
// The parameter in the flags is fitted: without it the compiler forwards the branch for type == -1 past the test of the
// sign (772 bytes). Tried: branch order, early returns, helper functions, named references and optimisation switches.
void LevelObject::showHighlight(int type)
{
    if (unknown_3b == type)
        return;
    if (highlightNode && highlightNode.get()->isTrulyVisible() && type != -1) {
        showHighlight(-1);
        CHudManager::displayOnMinimap(this, false, true);
        MenuMgr::getInstance()->removeTrackingSpot(this);
    }
    unknown_3b = type;
    if (type >= 0) {
        setMapIcon(manager->highlightIcons[type]);
        const int pool = manager->highlightPools[type];
        if (!highlightNode && sceneNode) {
            highlightNode = SceneNodeManager::getInstance()->grab(pool, 0, 0, 0, true);
            highlightPoolID = pool;
            sceneNode->addChild(highlightNode);
            highlightNode->setVisible(true);
            const glitch::scene::AnimatorEntry *entry =
                reinterpret_cast<const glitch::scene::AnimatorEntry *>(*reinterpret_cast<const glitch::scene::AnimatorLink *const *>(&highlightNode->getAnimators()));
            entry->animator->getTimelineController()->setLoop(true);
            const glitch::core::CMatrix4<float> identity;
            highlightNode->setRelativeTransformation(identity);
            highlightNode->setPosition(0.0f, 0.0f, getHighlightOffset());
            highlightNode->updateAbsolutePosition(false);
        }
    } else if (highlightNode) {
        highlightNode.get()->setVisible(false);
        if (highlightPoolID != 255) {
            if (sceneNode)
                sceneNode->removeChild(highlightNode);
            if (SceneNodeManager::getInstance()->drop(highlightPoolID, highlightNode.get()))
                highlightNode = 0;
        }
    }
}
