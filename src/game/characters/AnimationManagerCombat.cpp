// FLAGS: -O3 -fno-strict-aliasing
// AnimationManager::getCombatAnimList: chooses the combat animations for the weapon that a character holds.
// Adapted from gangstar-mv-decomp src/game/characters/AnimationManager.cpp.
// Virtual functions carry the names and parameters of retail's vtables. Return types are not part of those names: they
// are inferred, and void may also stand for an unknown one.
void *CustomAlloc(unsigned int size, const char *file, int line, int flags);

inline void *operator new(unsigned int size, const char *file, int line)
{
    return CustomAlloc(size, file, line, 1);
}

class IStreamBase;
template <class T> class GameAllocator;

namespace std {
// The three-pointer layout of libstdc++; only what this file uses.
template <class T, class Allocator> class vector {
public:
    T &operator[](unsigned int index) { return first[index]; }
    const T &operator[](unsigned int index) const { return first[index]; }
    bool empty() const { return first == last; }
    void clear()
    {
        T *position = first;
        destroy(position, last);
        last = position;
    }

private:
    static void destroy(T *element, T *end)
    {
        for (; element != end; ++element)
            element->~T();
    }

    T *first;
    T *last;
    T *capacityEnd;
};
}

namespace Data {
class AnimationDescriptor {
public:
    ~AnimationDescriptor() {}
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int animation;
    int unknown_08;
    unsigned char unknown_0c[12];
    int type; // 1 full, 3 sub, 4 blend2, 5 blend9
};

class AnimationSet {
public:
    ~AnimationSet() {}
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int animations[236];
};
}

extern std::vector<Data::AnimationSet, GameAllocator<Data::AnimationSet> > s_animationSet;
extern std::vector<Data::AnimationDescriptor, GameAllocator<Data::AnimationDescriptor> > s_animationDescriptor;

class Weapon {
public:
    bool isDouble() const;
    bool isTwoHanded() const;

    unsigned char unknown_00[108];
    int primaryAnimationSet;
    int secondaryAnimationSet;
    int unknown_74; // animation set for some character types, or -1
    int unknown_78; // animation set used when Character::unknown_554 is set
};

class Vehicle {
public:
    unsigned char unknown_00[228];
    int drivingAnimationSet;
};

class BoundingBox;
class Character;
class LevelObject;
class Rtti;
class Vector3;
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

class Character {
public:
    virtual const Rtti *GetRtti() const;
    virtual glitch::scene::ISceneNode *grabSceneNode(int id, void ***parameters, bool unknown);
    virtual void dropSceneNode();
    virtual void setupSceneNode(int id, glitch::scene::ISceneNode *node, int unknown, void **parameters);
    virtual void enable();
    virtual void disable();
    virtual ~Character();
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
    virtual void takeCover(bool unknown);
    virtual void leaveCover(bool unknown);
    virtual void debug() const;
    virtual void leaveCombat();
    virtual void fall();
    virtual void land();
    virtual Weapon *getWeapon() const;

    unsigned char unknown_004[76];
    int typeIndex;
    unsigned char unknown_054[28];
    Data::AnimationSet animationSet;
    int combatAnimationSet;
    unsigned char unknown_428[300];
    bool unknown_554;
    unsigned char unknown_555[867];
    unsigned long long stateFlags;
    int combatStance;
    unsigned char unknown_8c4[12];
    int unknown_8d0;
};

class GameObjectManager {
public:
    struct ObjectType {
        unsigned char unknown_00[36];
        std::vector<int, GameAllocator<int> > unknown_24;
        unsigned char unknown_30[8];
    };

    static GameObjectManager sGom;

    unsigned char unknown_00[16];
    ObjectType *types;
};

class AnimationManager {
public:
    struct Clip {
        unsigned char unknown_00[12];
        int animation;
        unsigned char unknown_10[8];
        int requestedAnimation;
    };

    AnimationManager();
    ~AnimationManager();

    static AnimationManager *getInstance()
    {
        if (!s_animMgr) {
            s_animMgr = new ("../../sources/Game\\Gangstar\\AnimationManager.h", 192) AnimationManager();
            s_animMgr->init();
        }
        return s_animMgr;
    }
    static void deleteInstance();
    void init();

    static Data::AnimationDescriptor *getAnimationDescriptor(int animation);
    static bool isFullAnimation(int animation);
    static bool isSubAnimation(int animation);
    static bool isMainAnimation(int animation);
    static bool isBlend9Animation(int animation);
    static bool isBlend2Animation(int animation);
    static int getFilter(const Character &character, const Clip &current, const Clip &next);
    static bool isSynchronizable(int animation, int other);
    static bool isSynchronizable(int animation);
    static bool canBeInterrupted(int animation, int other, Data::AnimationSet &set);
    static bool canBeFrameSkipped(int animation, int other, const Data::AnimationSet &set);

    const Data::AnimationSet *getAnimationSet(int index) const;
    int getAnimation(int set, int animation) const;
    int getAnimation(const Data::AnimationSet &set, int animation) const;
    int getAnimationID(const Data::AnimationSet &set, int animation) const;
    int getAnimationsSetSize(const Data::AnimationSet &set) const;
    void setAnimation(Data::AnimationSet &set, int animation, int value) const;
    void switchAnimation(Data::AnimationSet &set, int animation, const Data::AnimationSet &source,
                         int sourceAnimation) const;
    void switchAnimations(const Character &character, Data::AnimationSet &set,
                          const Data::AnimationSet &source) const;
    void resetCombatAnimList(Character &character) const;
    void getCombatAnimList(Character &character, const Weapon &weapon) const;
    void getDrivingAnimList(Character &character, const Vehicle &vehicle) const;
    void loadAnimationSets(const char *file);
    void loadAnimations(const char *file);

    static AnimationManager *s_animMgr;

private:
    enum { ANIMATION_COUNT = 235, DEFAULT_COMBAT_ANIMATION_SET = 57 };

    unsigned char unknown_00[72];
    int animationCount;
};

// Whether characters of a type have animation sets of their own. The names of both helpers are inferred.
static inline bool hasAnimationSet(const GameObjectManager::ObjectType &type)
{
    return !type.unknown_24.empty() && type.unknown_24[0] >= 0;
}

static inline void playSet(const AnimationManager *manager, Character &character, Data::AnimationSet &target, int set)
{
    manager->switchAnimations(character, target, s_animationSet[set]);
}

void AnimationManager::getCombatAnimList(Character &character, const Weapon &weapon) const
{
    Data::AnimationSet &target = character.animationSet;
    if (character.unknown_8d0 == 6)
        return;
    if (character.unknown_554) {
        playSet(this, character, target, weapon.unknown_78);
        return;
    }
    const GameObjectManager::ObjectType &type = GameObjectManager::sGom.types[character.typeIndex];
    if (hasAnimationSet(type) && weapon.unknown_74 != -1) {
        playSet(this, character, target, weapon.unknown_74);
        return;
    }
    if (character.combatStance == 1)
        playSet(this, character, target, weapon.primaryAnimationSet);
    else
        playSet(this, character, target, weapon.secondaryAnimationSet);
}
