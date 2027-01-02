// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
// Virtual functions carry the names and parameters of retail's vtables. Return types are not part of those names: they
// are inferred, and void may also stand for an unknown one.

// GSInGameMenu::dtor, which leaves the menu. Partial layouts; most member names are inferred from their use.
// Adapted from gangstar-mv-decomp src/game/ui/GSInGameMenu.cpp.

void CustomFree(void *pointer, int unknown_1);

template <class T> class GameAllocator;

namespace __gnu_cxx {
// The library's iterator class. Its temporary for end() in a loop condition keeps GCC from copying the loop header.
template <class Pointer, class Container> class __normal_iterator {
public:
    explicit __normal_iterator(const Pointer &pointer) : current(pointer) {}
    const Pointer &base() const { return current; }
    int &operator*() const { return *current; }
    __normal_iterator &operator++()
    {
        ++current;
        return *this;
    }

private:
    Pointer current;
};

template <class Pointer, class Container>
inline bool operator!=(const __normal_iterator<Pointer, Container> &left,
                       const __normal_iterator<Pointer, Container> &right)
{
    return left.base() != right.base();
}
}

namespace std {
template <class T, class Allocator> class vector {
public:
    typedef __gnu_cxx::__normal_iterator<T *, vector> iterator;

    vector() : start(0), finish(0), endOfStorage(0) {}
    ~vector()
    {
        if (start)
            CustomFree(start, 0);
    }
    iterator begin() { return iterator(start); }
    iterator end() { return iterator(finish); }

private:
    T *start;
    T *finish;
    T *endOfStorage;
};
}

namespace glitch {
namespace core {
template <class T> struct vector2d {
    T X, Y;
};
}
}

typedef glitch::core::vector2d<int> vector2di;

namespace glf {
template <class T> struct Point {
    T x, y;
};
}

namespace vox {
class EmitterHandle {
public:
    virtual ~EmitterHandle();

private:
    long long id;
    int unknown_10;
    int unknown_14;
    int unknown_18;
    int unknown_1c;
    int unknown_20;
};
}

class SoundManager {
public:
    static SoundManager *getInstance();
    void stop(vox::EmitterHandle &emitter, float fade);
    void resetEmitterHandle(vox::EmitterHandle &emitter);
    void resumeAllSounds();
};

class TouchScreenBase {
public:
    void clear();

    static TouchScreenBase *s_touchScreenBase;
};

class ScriptManager {
public:
    static ScriptManager *getInstance();
    void resume();
};

class MenuMgr {
public:
    static MenuMgr *getInstance();

    int unknown_00;
    unsigned char unknown_04[196];
    bool unknown_c8;
};

class StateMachine;

class DayTime {
public:
    static DayTime *Get();

    unsigned char unknown_00[16];
    long long time;
    unsigned char unknown_18[28];
    bool paused;
};

class Skills {
public:
    void GetSkillsLevel(std::vector<int, GameAllocator<int> > &levels) const;
};

class AchievementManager {
public:
    static AchievementManager *getInstance()
    {
        static AchievementManager s_achievementManager;
        return &s_achievementManager;
    }
    void recordMaxOutOneSkill();
    void recordMaxOutAllSkills();
};

class GSFailSkipMenu {
public:
    static bool s_goingToCashShop;
};

class AIController;
class BoundingBox;
class Character;
class LevelObject;
class Rtti;
class Vector3;
class Vehicle;
class Weapon;
class b2Body;
namespace Structs {
class GameObjectBasic;
}
namespace glitch {
namespace collada {
class CColladaFactory;
}
namespace core {
class quaternion;
template <class T> class vector3d;
}
namespace scene {
class ISceneNode;
}
namespace video {
class IVideoDriver;
}
}

class Player {
public:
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
    virtual bool isCovered() const;
    virtual void pollForCover();
    virtual bool takeCover(bool unknown);
    virtual void leaveCover(bool unknown);
    virtual void debug() const;
    virtual void leaveCombat();
    virtual void fall();
    virtual void land();
    virtual Weapon *getWeapon() const;
    virtual void debug();
    virtual int damageArmor(int damage);
    virtual int damageAbsorbtion(int damage);
    virtual void notifyAttacked(LevelObject *attacker);
    virtual void addHealth(int amount, bool raiseMaximum);
    virtual AIController *getAIController() const;
    virtual bool hasGun() const;
    virtual bool isInSnipingHUD() const;

    bool hasStateFlags(unsigned long long mask) const { return (stateFlags & mask) == mask; }
    bool isInAVehicle() const { return vehicle && hasStateFlags(256); }

    unsigned char unknown_004[1567];
    bool unknown_623;
    bool unknown_624;
    unsigned char unknown_625[339];
    int unknown_778;
    unsigned char unknown_77c[264];
    void *vehicle;
    unsigned char unknown_888[48];
    unsigned long long stateFlags;
    unsigned char unknown_8c0[592];
    Skills skills;

    static Player *s_player;
};

extern bool g_throwGrenadeEnded;

class Rtti;

class StateBase {
public:
    virtual ~StateBase() {}
    virtual const Rtti *GetRtti() const = 0;
    virtual void ctor(const StateMachine *machine) = 0;
    virtual void dtor(const StateMachine *machine) = 0;
    virtual void pause(const StateMachine *machine);
    virtual void resume(const StateMachine *machine);
    virtual void update(StateMachine *machine) = 0;
    virtual void draw(const StateMachine *machine) = 0;
    virtual void draw2d(const StateMachine *machine) = 0;
    virtual void sleep(const StateMachine *machine);
    virtual void wakeup(const StateMachine *machine);
    virtual bool isDrawable();
};

class GSInGameMenu : public StateBase {
public:
    virtual ~GSInGameMenu();
    virtual const Rtti *GetRtti() const;
    virtual void ctor(const StateMachine *machine);
    virtual void dtor(const StateMachine *machine);
    virtual void update(StateMachine *machine);
    virtual void draw(const StateMachine *machine);
    virtual void draw2d(const StateMachine *machine);
    virtual void wakeup();

    static Rtti sRtti;
    static bool s_skipFadeIn;
    static bool s_switchFadeIn;

private:
    enum eState { STATE_ENTER = 0, STATE_OPEN = 1, STATE_CLOSE = 2 };

    int unknown_04;
    vox::EmitterHandle music;
    int state;
    int timer;
    int fadeDuration;
    int unknown_3c;
    long long time;
    vector2di mapPosition;
    vector2di screenSize;
    vector2di unknown_58;
    glf::Point<short> touches[2];
    vector2di unknown_68;
    vector2di gpsPosition;
    bool mapActive;
    bool saveNextTouch;
    bool unknown_7a;
    bool gpsPositionSet;
    bool scrolling;
    bool restartScroll;
    bool mapMoved;
    bool unknown_7f;
    bool goToMainMenu;
    bool openGunRack;
    bool unknown_82;
    bool unknown_83;
    bool drawWorld;
    bool openCustomerCare;
    glf::Point<short> touchCenter;
    int unknown_8c;
    int touchDistance;
    float mapZoom;
    float previousZoom;
    float minimumZoom;
    float maximumZoom;
    float zoomSpeed;
    int mapSize;
};

void GSInGameMenu::dtor(const StateMachine *)
{
    if (!Player::s_player->isInAVehicle() && !Player::s_player->unknown_623 && !Player::s_player->unknown_624
        && !Player::s_player->unknown_778)
        Player::s_player->Stop();
    SoundManager *sound = SoundManager::getInstance();
    sound->stop(music, 0.0f);
    sound->resetEmitterHandle(music);
    ScriptManager::getInstance()->resume();
    TouchScreenBase::s_touchScreenBase->clear();
    DayTime::Get()->paused = false;

    std::vector<int, GameAllocator<int> > levels;
    Player::s_player->skills.GetSkillsLevel(levels);
    int maximumSkills = 0;
    for (std::vector<int, GameAllocator<int> >::iterator it = levels.begin(); it != levels.end(); ++it) {
        if (*it >= 15)
            ++maximumSkills;
    }
    if (maximumSkills > 0)
        AchievementManager::getInstance()->recordMaxOutOneSkill();
    if (maximumSkills > 3)
        AchievementManager::getInstance()->recordMaxOutAllSkills();
    MenuMgr::getInstance()->unknown_c8 = false;
    SoundManager::getInstance()->resumeAllSounds();
    g_throwGrenadeEnded = true;
    GSFailSkipMenu::s_goingToCashShop = false;
}
