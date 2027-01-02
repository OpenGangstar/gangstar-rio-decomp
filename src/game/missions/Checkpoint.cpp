// FLAGS: -fno-strict-aliasing -fsigned-char
// Adapted from the Miami Vindication and West Coast Hustle reconstructions of the same class.
#include "Checkpoint.h"

namespace glitch {
namespace scene {

// Only the slots used below are known.
class ITimelineController {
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
    virtual void setLoop(bool loop);
};

class ISceneNodeAnimator {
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
    virtual void setAnimationClip(int clip);
    virtual void unknown_slot_38();
    virtual void unknown_slot_3c();
    virtual void unknown_slot_40();
    virtual boost::intrusive_ptr<ITimelineController> &getTimelineCtrl();
};

}
}

// Every group keeps the objects that belong to it.
class BodyGroup {
public:
    virtual void unknown_slot_00();
    virtual void unknown_slot_04();
    virtual void unknown_slot_08();
    virtual bool removeObject(LevelObject *object);
};

class MenuMgr {
public:
    static MenuMgr *getInstance();
    void AddTrackingSpot(LevelObject *object);
};

class StateMachine {
public:
    static bool s_isInShopMenu;
};

enum MapIcon { ICON_31 = 31, ICON_33 = 33, ICON_37 = 37, ICON_40 = 40, ICON_43 = 43, ICON_44 = 44 };

Checkpoint *Checkpoint::New(bool unknown)
{
    return new ("../../sources/Game/World/GameObjectManager.h", 227, 1) Checkpoint(unknown);
}

LevelObject *Checkpoint::NewAndLoad(DataStream &stream, bool unknown)
{
    Structs::Checkpoint data;
    data.Read(stream);
    return NewAndLoad(data, unknown);
}

LevelObject *Checkpoint::NewAndLoad(const Structs::Checkpoint &data, bool unknown)
{
    Checkpoint *object = New(unknown);
    object->Load(data);
    object->WarmUp();
    return object;
}

Checkpoint::Checkpoint(bool unknown)
    : Transformation(unknown), radius(0), unknown_8c(-1), unknown_90(-1), unknown_94(false), unknown_95(false),
      active(true)
{
}

// Takes the marker's node and restarts its first animator, looping.
glitch::scene::ISceneNode *Checkpoint::grabSceneNode(int id, void ***parameters, bool unknown)
{
    glitch::scene::ISceneNode *node = Transformation::grabSceneNode(id, parameters, unknown);
    const glitch::scene::AnimatorList &animators = node->getAnimators();
    if (animators.begin() != animators.end()) {
        glitch::scene::ISceneNodeAnimator *animator = *animators.begin();
        animator->setAnimationClip(0);
        animator->getTimelineCtrl()->setLoop(true);
    }
    return node;
}

void Checkpoint::Load(const Structs::Checkpoint &data)
{
    Transformation::Load(data, CLightFactory::getInstance());
    radius = data.radius;
    unknown_8c = data.unknown_68;
    unknown_90 = data.unknown_64;
    unknown_94 = data.unknown_78;
    unknown_95 = data.unknown_6d;
    unknown_97 = data.unknown_6c;
    if (getMapIcon() == ICON_33)
        return;
    if (getMapIcon() == ICON_43 || getMapIcon() == ICON_31 || getMapIcon() == ICON_37 || getMapIcon() == ICON_40
        || getMapIcon() == ICON_44)
        flags |= 0x20;
    MenuMgr::getInstance()->AddTrackingSpot(this);
    MiniMap *miniMap = CHudManager::getInstance()->miniMap;
    if (miniMap)
        miniMap->registerForMapTracking(this, false);
}

void Checkpoint::Update(int elapsed)
{
    if (!active)
        return;
    if (ScriptManager::getInstance()->isInCutscene || StateMachine::s_isInShopMenu) {
        if (flags & FLAG_VISIBLE)
            hide();
        return;
    }
    // Retail calls GetPosition twice and uses only the second result.
    const glitch::core::vector3d<float> unusedPosition = GetPosition();
    const glitch::core::vector3d<float> position = GetPosition();
    float distance = position.getDistanceFromSQ(CameraManager::getInstance()->getCamera()->getPosition());
    if ((flags & FLAG_VISIBLE) && distance > 400000000.0f)
        hide();
    else if (!(flags & FLAG_VISIBLE) && distance <= 400000000.0f)
        show();
    LevelObject::Update(elapsed);
}

void Checkpoint::enable()
{
    LevelObject::enable();
}

void Checkpoint::SetPosition(const glitch::core::vector3d<float> &value)
{
    Transformation::SetPosition(value);
    glitch::scene::ISceneNode *node = sceneNode;
    if (node) {
        node->setPosition(value);
        node->updateAbsolutePosition(false);
    }
}

void Checkpoint::show()
{
    if (hasNodePool())
        grabSceneNode(0, 0, true);
    flags |= FLAG_VISIBLE;
    group->removeObject(this);
    GameObjectManager::sGom.Add(this, 0);
}

void Checkpoint::hide()
{
    if (hasNodePool())
        dropSceneNode();
    flags &= ~FLAG_VISIBLE;
    group->removeObject(this);
    GameObjectManager::sGom.Add(this, 1);
}

GameObjectType::Enum Checkpoint::sType = GameObjectType::CHECKPOINT;
