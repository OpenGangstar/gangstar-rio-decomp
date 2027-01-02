// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Kept apart from JumpParentMarker.cpp because it needs the player, script and menu declarations.
// Partial layouts; members without a retail name are inferred.
#include "LevelObject.h"

struct MetatypeInfo {
    unsigned char unknown_00[16];
    int type;
    unsigned char unknown_14[36];
};

class GameObjectManager {
public:
    static bool isAirplane(int metatype);
    void MakeAlias(const char *name, LevelObject *object);

    const MetatypeInfo &getMetatypeInfo(int metatype) const { return metatypes[metatype]; }

    static GameObjectManager sGom;

    unsigned char unknown_00[16];
    MetatypeInfo *metatypes;
};

class Script {
public:
    enum eType { TYPE_0 };
    enum { STATE_RUNNING = 2 };

    void run();
    void update(int time);

    unsigned char unknown_00[28];
    int state;
};

class ScriptManager {
public:
    static ScriptManager *getInstance();
    Script *getScriptFromName(const char *name, Script::eType type) const;
};

class InGameTextLayout {
public:
    void setInGameTextStunt(int text);
};

class CinematicLayout {
public:
    void RemoveSkipButton();
};

class MenuMgr {
public:
    static MenuMgr *getInstance();

    int unknown_00;
    InGameTextLayout *inGameTextLayout;
    CinematicLayout *cinematicLayout;
};

class SaveGame {
public:
    SaveGame();
    ~SaveGame();
    static const char *GetDefaultFilename();
    void SampleAndSave(const char *fileName);

private:
    int unknown_00[2];
};

class AchievementManager {
public:
    static AchievementManager *getInstance()
    {
        static AchievementManager s_achievementManager;
        return &s_achievementManager;
    }
    void recordStunt();

private:
    unsigned char unknown_00[4]; // The size is unknown.
};

class Vehicle : public LevelObject {
public:
    bool isAirborne() const;
    int getMetatype() const { return metatype; }

    unsigned char unknown_69[1836];
    bool unknown_795;
};

// The names and the parameters of the virtual functions are those of the retail virtual table; their return types are
// inferred.
class Player : public LevelObject {
public:
    virtual void Load(const Structs::GameObjectBasic &, glitch::collada::CColladaFactory *);
    virtual void accelerate(float);
    virtual void brake(float) const;
    virtual void turn(bool, float);
    virtual void motionPitch(float);
    virtual bool hasFinishedEnteringVehicle() const;
    virtual void die(bool, bool);
    virtual void setWeapon(int);
    virtual LevelObject *getAttacker() const;
    virtual void updatePhysic(int);
    virtual void updateSceneNode(int);
    virtual void updateVisibility();
    virtual void render();
    virtual void updateState();
    virtual void setVehicle(Vehicle *);
    virtual Vehicle *getVehicle() const;

    void jumpFinished();
    bool hasFlags(unsigned long long mask) const { return (flags_8b8 & mask) == mask; }
    // Name inferred. The meaning of the second bit is unknown.
    bool isDriving() const { return hasFlags(0x100) && hasFlags(0x800000); }

    static Player *s_player;

    unsigned char unknown_69[2127];
    unsigned long long flags_8b8;
};

extern bool g_saveJumpSuccess;
extern bool *g_isJumpCompleted;
extern float g_dtDivider;

class ParentMarker : public Transformation {
public:
    virtual ~ParentMarker();
    struct ChildrenInfo {
        LevelObject *object;
        glitch::core::vector3d<float> offset;
        glitch::core::quaternion rotation;
    };

protected:
    std::vector<GameString, GameAllocator<GameString> > childNames;
    ChildrenInfo *children;
    int childCount;
};

namespace glitch {
namespace core {

// The same test as aabbox3d::isPointInside, which stays a call here. Name inferred.
class BoundingBox : public aabbox3d<float> {
public:
    bool contains(const vector3d<float> &point) const
    {
        return point.X >= MinEdge.X && point.X <= MaxEdge.X && point.Y >= MinEdge.Y && point.Y <= MaxEdge.Y
            && point.Z >= MinEdge.Z && point.Z <= MaxEdge.Z;
    }
};

}
}

class JumpParentMarker : public ParentMarker {
public:
    virtual ~JumpParentMarker();
    virtual void Update(int time);

    static float s_runningTimer;
    static int s_running;
    static bool s_isInSlowMotion;

private:
    enum { FIRST_LANDING_CHILD = 2, TYPE_7 = 7, STUNT_TEXT = 12865 };

    glitch::core::BoundingBox box;
    int index;
};

// Follows a jump of the player's vehicle: it starts in the box of the marker, turns to slow motion in the
// box of the second child and succeeds in the box of any later child.
void JumpParentMarker::Update(int time)
{
    if (!children || !g_saveJumpSuccess)
        return;
    if (index == 0 && s_running != -1 && !s_isInSlowMotion)
        s_runningTimer += time;
    if (s_runningTimer > 5000.0f) {
        s_runningTimer = 0.0f;
        s_running = -1;
    }
    if (Player::s_player->isDriving()
        && GameObjectManager::sGom.getMetatypeInfo(Player::s_player->getVehicle()->getMetatype()).type != TYPE_7
        && !GameObjectManager::isAirplane(Player::s_player->getVehicle()->getMetatype())
        && box.isPointInside(Player::s_player->GetPosition())) {
        s_running = index;
        s_runningTimer = 0.0f;
    }
    if (index != s_running)
        return;
    if (!s_isInSlowMotion) {
        Vehicle *vehicle = Player::s_player->getVehicle();
        if (vehicle && vehicle->isAirborne() && !vehicle->unknown_795) {
            JumpParentMarker *area = static_cast<JumpParentMarker *>(children[1].object);
            if (area->box.isPointInside(Player::s_player->GetPosition())) {
                GameObjectManager::sGom.MakeAlias("SceneCamera_Jump", children[0].object);
                Script *script = ScriptManager::getInstance()->getScriptFromName("JumpStart", Script::TYPE_0);
                script->run();
                script->update(0);
                if (MenuMgr::getInstance()->cinematicLayout)
                    MenuMgr::getInstance()->cinematicLayout->RemoveSkipButton();
                s_isInSlowMotion = true;
                s_runningTimer = 0.0f;
                g_dtDivider = 3.0f;
            }
        }
    } else {
        if (ScriptManager::getInstance()->getScriptFromName("JumpStart", Script::TYPE_0)->state == Script::STATE_RUNNING)
            return;
        bool landed = false;
        for (int i = 0; i < childCount - FIRST_LANDING_CHILD; ++i) {
            if (!landed) {
                JumpParentMarker *area = static_cast<JumpParentMarker *>(children[i + FIRST_LANDING_CHILD].object);
                if (area->box.contains(Player::s_player->GetPosition()))
                    landed = true;
            }
        }
        if (landed) {
            Player::s_player->jumpFinished();
            if (!g_isJumpCompleted[index]) {
                if (MenuMgr::getInstance()->inGameTextLayout)
                    MenuMgr::getInstance()->inGameTextLayout->setInGameTextStunt(STUNT_TEXT);
                SaveGame save;
                save.SampleAndSave(SaveGame::GetDefaultFilename());
                g_isJumpCompleted[index] = true;
                AchievementManager::getInstance()->recordStunt();
            }
        }
        s_isInSlowMotion = false;
        s_running = -1;
        g_dtDivider = 1.0f;
    }
}
