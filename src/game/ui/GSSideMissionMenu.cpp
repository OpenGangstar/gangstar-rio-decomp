// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Adapted from gangstar-mv-decomp and gangstar-wch-decomp,
// src/game/ui/GSSideMissionMenu.cpp.
// StateBase's virtuals are declared here but defined in StateBase's own file.
// Class views are partial; unknown slots follow the retail vtables.
// Virtual functions carry the names and parameters of retail's vtables. Return types are not part of those names: they
// are inferred, and void may also stand for an unknown one.
void operator delete(void *memory);

class StateMachine {
public:
    static StateMachine *getInstance();
    void popState();

    static bool s_isInBlockingtuto;
};

// Run-time type record; the parent link is followed by glf::DynamicCast.
struct Rtti {
    const char *name;
    const Rtti *parent;
};

class StateBase {
public:
    StateBase() : unknown_04(0) {}
    virtual ~StateBase() {}
    virtual const Rtti &GetRtti() const;
    virtual void ctor(const StateMachine *);
    virtual void dtor(const StateMachine *);
    virtual void pause(const StateMachine *);
    virtual void resume(const StateMachine *);
    virtual void update(StateMachine *);
    virtual void draw(const StateMachine *);
    virtual void draw2d(const StateMachine *);
    virtual void sleep(const StateMachine *);
    virtual void wakeup(const StateMachine *);
    virtual bool isDrawable();

private:
    int unknown_04;
};

namespace vox {
class EmitterHandle {
public:
    ~EmitterHandle();

private:
    unsigned char unknown_00[40];
};
}

class SoundManager {
public:
    static SoundManager *getInstance();
    vox::EmitterHandle playMenuSound(const char *name, bool looping); // not named in retail
};

class ScriptManager {
public:
    static ScriptManager *getInstance();
    void pause();
    void resume();
};

class CHudManager {
public:
    static CHudManager *getInstance();
    void hide();
    void show();
};

class TouchScreenBase {
public:
    static TouchScreenBase *s_touchScreenBase;
    void clear();
};

class InGameTextLayout {
public:
    void showConfirmBox(int message);
};

class MenuMgr {
public:
    enum Answer { ANSWER_NONE = 0, ANSWER_YES = 2 };

    static MenuMgr *getInstance();
    void ApplyPostEffect();
    void clearAnswer()
    {
        answered = false;
        answer = ANSWER_NONE;
        unknown_f8 = false;
    }

    int unknown_00;
    InGameTextLayout *inGameText;
    unsigned char unknown_08[180];
    bool answered;
    int answer;
    unsigned char unknown_c4[52];
    bool unknown_f8;
};

struct PhonePerf {
    unsigned char unknown_00[270];
    bool postEffect;
};

extern PhonePerf *gPhonePerf;

class Character;
class LevelObject;
class b2Body;
namespace glitch {
namespace collada {
class CSkinnedMeshSceneNode;
}
namespace core {
class quaternion;
template <class T> class aabbox3d;
template <class T> class vector3d;
}
namespace scene {
class ISceneNode;
}
}

class Vehicle {
public:
    virtual const Rtti *GetRtti() const;
    virtual glitch::scene::ISceneNode *grabSceneNode(int id, void ***parameters, bool unknown);
    virtual void dropSceneNode();
    virtual void setupSceneNode(int id, glitch::scene::ISceneNode *node, int unknown, void **parameters);
    virtual void enable();
    virtual void disable();
    virtual ~Vehicle();
    virtual void Release();
    virtual int getProperty(int property) const;
    virtual void setProperty(int property, int value);
    virtual bool isTaggedForKill() const;
    virtual void notify(int event, LevelObject *source);
    virtual int getTargetingOffset() const;
    virtual void loadSceneNode(bool forced);
    virtual void WarmUp();
    virtual void OnSpawn();
    virtual void OnDespawn();
    virtual void setSpawnType(int type);
    virtual int getSpawnType();
    virtual int getReputationReward() const;
    virtual int getHighlightOffset() const;
    virtual unsigned short GetMeshID() const;
    virtual unsigned short GetMatID() const;
    virtual unsigned short GetTriID() const;
    virtual int GetTriUID() const;
    virtual bool IsVisible() const;
    virtual glitch::core::vector3d<float> GetPosition() const;
    virtual const glitch::core::quaternion &GetRotation() const;
    virtual glitch::core::vector3d<float> GetRight() const;
    virtual glitch::core::vector3d<float> GetFront() const;
    virtual void SetPosition(const glitch::core::vector3d<float> &position);
    virtual void SetRotation(const glitch::core::vector3d<float> &direction);
    virtual void SetRotation(const glitch::core::quaternion &rotation);
    virtual void moveTo(LevelObject *target);
    virtual b2Body *getBody() const;
    virtual int getMaxHealth() const;
    virtual int getHealth() const;
    virtual bool isDead() const;
    virtual bool isAlive() const;
    virtual float getSpeed() const;
    virtual glitch::core::vector3d<float> getLinearVelocity() const;
    virtual float getHeight() const;
    virtual float getLockScale() const;
    virtual float getLockOffset() const;
    virtual void notifyTargeted(bool targeted, Character *character);
    virtual glitch::collada::CSkinnedMeshSceneNode *getSkinMesh();
    virtual const glitch::core::aabbox3d<float> &getBoundingBox();
    virtual void Update(int elapsed);
    virtual void Stop();
};

class BoundingBox;
class Vector3;
namespace Structs {
class GameObjectBasic;
}
namespace glitch {
namespace collada {
class CColladaFactory;
}
namespace video {
class IVideoDriver;
}
}

class Player {
public:
    static Player *s_player;

    virtual const Rtti *GetRtti() const;
    virtual glitch::scene::ISceneNode *grabSceneNode(int id, void ***parameters, bool unknown);
    virtual void dropSceneNode();
    virtual void setupSceneNode(int id, glitch::scene::ISceneNode *node, int unknown, void **parameters);
    virtual void enable();
    virtual void disable();
    virtual ~Player();
    virtual void Release();
    virtual int getProperty(int property) const;
    virtual void setProperty(int property, int value);
    virtual bool isTaggedForKill() const;
    virtual void notify(int event, LevelObject *source);
    virtual int getTargetingOffset() const;
    virtual void loadSceneNode(bool unknown);
    virtual void WarmUp();
    virtual void OnSpawn();
    virtual void OnDespawn();
    virtual void setSpawnType(int type);
    virtual int getSpawnType();
    virtual int getReputationReward() const;
    virtual int getHighlightOffset() const;
    virtual unsigned short GetMeshID() const;
    virtual unsigned short GetMatID() const;
    virtual unsigned short GetTriID() const;
    virtual int GetTriUID() const;
    virtual bool IsVisible() const;
    virtual Vector3 GetPosition() const;
    virtual const glitch::core::quaternion &GetRotation() const;
    virtual glitch::core::vector3d<float> GetRight() const;
    virtual glitch::core::vector3d<float> GetFront() const;
    virtual void SetPosition(const glitch::core::vector3d<float> &);
    virtual void SetRotation(const glitch::core::vector3d<float> &direction);
    virtual void SetRotation(const glitch::core::quaternion &rotation);
    virtual void moveTo(LevelObject *other);
    virtual b2Body *getBody() const;
    virtual int getMaxHealth() const;
    virtual int getHealth() const;
    virtual bool isDead() const;
    virtual bool isAlive() const;
    virtual float getSpeed() const;
    virtual Vector3 getLinearVelocity() const;
    virtual float getHeight() const;
    virtual float getLockScale() const;
    virtual float getLockOffset() const;
    virtual void notifyTargeted(bool targeted, Character *character);
    virtual glitch::scene::ISceneNode *getSkinMesh();
    virtual const BoundingBox &getBoundingBox();
    virtual void Update(int elapsed);
    virtual void Stop();
    virtual void init();
    virtual void clean();
    virtual int applyDamage(int damage, int type, LevelObject *attacker, int unknown);
    virtual void debug(glitch::video::IVideoDriver *driver);
    virtual bool playSFX(int sound);
    virtual void hide(bool update);
    virtual void show(bool update);
    virtual void notifyDespawned(LevelObject *object);
    virtual void *getSunOcclusion();
    virtual float updateSunOcclusion();
    virtual void onSetLod(unsigned char);
    virtual bool hasLod() const;
    virtual bool canDelete() const;
    virtual void addToDebugger();
    virtual void removeFromDebugger();
    virtual void Load(const Structs::GameObjectBasic &data, glitch::collada::CColladaFactory *factory);
    virtual void accelerate(float amount);
    virtual void brake(float amount) const;
    virtual void turn(bool right, float intensity);
    virtual void motionPitch(float pitch);
    virtual bool hasFinishedEnteringVehicle() const;
    virtual void die(bool unknown1, bool unknown2);
    virtual void setWeapon(int type);
    virtual LevelObject *getAttacker() const;
    virtual void updatePhysic(int elapsed);
    virtual void updateSceneNode(int);
    virtual void updateVisibility();
    virtual void render();
    virtual void updateState();
    virtual void setVehicle(Vehicle *newVehicle);
    virtual Vehicle *getVehicle() const;
};

class SideMission {
public:
    virtual void begin(glitch::core::vector3d<float> origin, int newLevel, int &time, float &money);
    virtual bool pickUp(glitch::core::vector3d<float> position, int &time, float &money, int dt);
    virtual bool dropOff(glitch::core::vector3d<float> position, int elapsed);
    virtual void end();
    virtual void clean();
    virtual int getMoneyReward();
    virtual int getGoalMessage();
    virtual int getStartMessage() = 0;
};

class SideMissionManager {
public:
    static SideMission *s_currentMission;
    static void confirm();
    static void stop(bool reset);
};

class GSSideMissionMenu : public StateBase {
public:
    GSSideMissionMenu();
    virtual ~GSSideMissionMenu();
    virtual const Rtti &GetRtti() const;
    virtual void ctor(const StateMachine *machine);
    virtual void dtor(const StateMachine *machine);
    virtual void update(StateMachine *machine);
    virtual void draw(const StateMachine *machine);
    virtual void draw2d(const StateMachine *machine);

    static Rtti sRtti;

private:
    Vehicle *stoppedVehicle;
};

const Rtti &GSSideMissionMenu::GetRtti() const
{
    return sRtti;
}

GSSideMissionMenu::GSSideMissionMenu() : stoppedVehicle(0)
{
}

GSSideMissionMenu::~GSSideMissionMenu()
{
}

void GSSideMissionMenu::ctor(const StateMachine *)
{
    if (gPhonePerf && gPhonePerf->postEffect)
        MenuMgr::getInstance()->ApplyPostEffect();
    StateMachine::s_isInBlockingtuto = true;
    TouchScreenBase::s_touchScreenBase->clear();
    ScriptManager::getInstance()->pause();
    CHudManager::getInstance()->hide();
    if (MenuMgr::getInstance()->inGameText)
        MenuMgr::getInstance()->inGameText->showConfirmBox(SideMissionManager::s_currentMission->getStartMessage());
    stoppedVehicle = Player::s_player->getVehicle();
    if (stoppedVehicle)
        stoppedVehicle->Stop();
}

void GSSideMissionMenu::dtor(const StateMachine *)
{
    StateMachine::s_isInBlockingtuto = false;
    CHudManager::getInstance()->show();
    ScriptManager::getInstance()->resume();
}

void GSSideMissionMenu::update(StateMachine *)
{
    if (!MenuMgr::getInstance()->answered)
        return;
    if (MenuMgr::getInstance()->answer == MenuMgr::ANSWER_YES) {
        SoundManager::getInstance()->playMenuSound("menu_ok", false);
        StateMachine::getInstance()->popState();
        SideMissionManager::confirm();
    } else {
        SoundManager::getInstance()->playMenuSound("menu_back", false);
        SideMissionManager::stop(true);
        StateMachine::getInstance()->popState();
    }
    MenuMgr::getInstance()->clearAnswer();
}

void GSSideMissionMenu::draw(const StateMachine *)
{
}

void GSSideMissionMenu::draw2d(const StateMachine *)
{
}
