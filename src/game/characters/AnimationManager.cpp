// FLAGS: -O3 -fno-strict-aliasing
// Adapted from gangstar-mv-decomp src/game/characters/AnimationManager.cpp.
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
    int unknown_78; // animation set used when Character::isInCover is set
};

class Vehicle {
public:
    unsigned char unknown_00[228];
    int drivingAnimationSet;
};

class Character {
public:
    virtual void slot_00();
    virtual void slot_04();
    virtual void slot_08();
    virtual void slot_0c();
    virtual void slot_10();
    virtual void slot_14();
    virtual void slot_18();
    virtual void slot_1c();
    virtual void slot_20();
    virtual void slot_24();
    virtual void slot_28();
    virtual void slot_2c();
    virtual void slot_30();
    virtual void slot_34();
    virtual void slot_38();
    virtual void slot_3c();
    virtual void slot_40();
    virtual void slot_44();
    virtual void slot_48();
    virtual void slot_4c();
    virtual void slot_50();
    virtual void slot_54();
    virtual void slot_58();
    virtual void slot_5c();
    virtual void slot_60();
    virtual void slot_64();
    virtual void slot_68();
    virtual void slot_6c();
    virtual void slot_70();
    virtual void slot_74();
    virtual void slot_78();
    virtual void slot_7c();
    virtual void slot_80();
    virtual void slot_84();
    virtual void slot_88();
    virtual void slot_8c();
    virtual void slot_90();
    virtual void slot_94();
    virtual void slot_98();
    virtual void slot_9c();
    virtual void slot_a0();
    virtual void slot_a4();
    virtual void slot_a8();
    virtual void slot_ac();
    virtual void slot_b0();
    virtual void slot_b4();
    virtual void slot_b8();
    virtual void slot_bc();
    virtual void slot_c0();
    virtual void slot_c4();
    virtual void slot_c8();
    virtual void slot_cc();
    virtual void slot_d0();
    virtual void slot_d4();
    virtual void slot_d8();
    virtual void slot_dc();
    virtual void slot_e0();
    virtual void slot_e4();
    virtual void slot_e8();
    virtual void slot_ec();
    virtual void slot_f0();
    virtual void slot_f4();
    virtual void slot_f8();
    virtual void slot_fc();
    virtual void slot_100();
    virtual void slot_104();
    virtual void slot_108();
    virtual void slot_10c();
    virtual void slot_110();
    virtual void slot_114();
    virtual void slot_118();
    virtual void slot_11c();
    virtual void slot_120();
    virtual void slot_124();
    virtual void slot_128();
    virtual void slot_12c();
    virtual void slot_130();
    virtual void slot_134();
    virtual void slot_138();
    virtual void slot_13c();
    virtual void slot_140();
    virtual void slot_144();
    virtual void slot_148();
    virtual void slot_14c();
    virtual void slot_150();
    virtual void slot_154();
    virtual void slot_158();
    virtual void slot_15c();
    virtual void slot_160();
    virtual Weapon *getWeapon() const;

    unsigned char unknown_004[76];
    int metatype;
    unsigned char unknown_054[28];
    Data::AnimationSet animationSet;
    int combatAnimationSet;
    unsigned char unknown_428[300];
    bool isInCover; // set by Character::takeCover
    unsigned char unknown_555[867];
    unsigned long long stateFlags;
    int combatStance;
    unsigned char unknown_8c4[12];
    int faction; // Name inferred.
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

    // Stand-in for users elsewhere in the retail file: without used GCC does not emit this function.
    __attribute__((used)) static AnimationManager *getInstance()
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

AnimationManager::AnimationManager() : animationCount(0)
{
}

AnimationManager::~AnimationManager()
{
    s_animationSet.clear();
    s_animationDescriptor.clear();
}

void AnimationManager::deleteInstance()
{
    if (s_animMgr) {
        delete s_animMgr;
        s_animMgr = 0;
    }
}

void AnimationManager::init()
{
    loadAnimations("./anim_ingame.cst.desc.gmap");
    loadAnimationSets("./AnimationSets.gmap");
    animationCount = ANIMATION_COUNT;
}

void AnimationManager::getDrivingAnimList(Character &character, const Vehicle &vehicle) const
{
    switchAnimations(character, character.animationSet, s_animationSet[vehicle.drivingAnimationSet]);
}

// Copies the source set; -4 selects the character's own combat set and -3 keeps the old value.
void AnimationManager::switchAnimations(const Character &character, Data::AnimationSet &set,
                                        const Data::AnimationSet &source) const
{
    int count = getAnimationsSetSize(source);
    for (int i = 0; i < count; ++i) {
        int animation = getAnimation(source, i);
        if (animation == -4)
            animation = getAnimation(s_animationSet[character.combatAnimationSet], i);
        if (animation != -3)
            setAnimation(set, i, animation);
    }
}

void AnimationManager::switchAnimation(Data::AnimationSet &set, int animation, const Data::AnimationSet &source,
                                       int sourceAnimation) const
{
    setAnimation(set, animation, getAnimation(source, sourceAnimation));
}

void AnimationManager::resetCombatAnimList(Character &character) const
{
    if (character.faction == 6)
        return;
    switchAnimations(character, character.animationSet, s_animationSet[character.combatAnimationSet]);
    switchAnimations(character, character.animationSet, s_animationSet[DEFAULT_COMBAT_ANIMATION_SET]);
}

bool AnimationManager::isFullAnimation(int animation)
{
    if (animation < 0)
        return false;
    if (getAnimationDescriptor(animation)->type == 1)
        return true;
    return isBlend2Animation(animation);
}

bool AnimationManager::isSubAnimation(int animation)
{
    if (animation < 0)
        return true;
    return getAnimationDescriptor(animation)->type == 3;
}

bool AnimationManager::isMainAnimation(int animation)
{
    return !isSubAnimation(animation);
}

bool AnimationManager::isBlend9Animation(int animation)
{
    if (animation < 0)
        return false;
    return getAnimationDescriptor(animation)->type == 5;
}

bool AnimationManager::isBlend2Animation(int animation)
{
    if (animation < 0)
        return false;
    return getAnimationDescriptor(animation)->type == 4;
}

int AnimationManager::getFilter(const Character &character, const Clip &current, const Clip &next)
{
    if (next.requestedAnimation == 169)
        return 4;
    if (next.requestedAnimation == 144)
        return 2;
    if (next.requestedAnimation == 150) {
        if ((character.stateFlags & 1) && character.getWeapon()) {
            if (character.getWeapon()->isDouble())
                return 16;
            if (!character.getWeapon()->isTwoHanded())
                return 8;
        }
        return 2;
    }
    if (isFullAnimation(current.animation))
        return 1;
    return 2;
}

bool AnimationManager::isSynchronizable(int animation, int other)
{
    return (other == 219 && animation == 212) || (other == 149 && animation == 146)
        || (other == 10 && animation == 9) || (other == 8 && animation == 7);
}

bool AnimationManager::isSynchronizable(int animation)
{
    return animation != 90;
}

Data::AnimationDescriptor *AnimationManager::getAnimationDescriptor(int animation)
{
    return &s_animationDescriptor[animation];
}

const Data::AnimationSet *AnimationManager::getAnimationSet(int index) const
{
    return &s_animationSet[index];
}

int AnimationManager::getAnimation(int set, int animation) const
{
    return getAnimation(s_animationSet[set], animation);
}

int AnimationManager::getAnimationID(const Data::AnimationSet &set, int animation) const
{
    int index = getAnimation(set, animation);
    if (index >= 0) {
        int id = getAnimationDescriptor(index)->animation;
        if (id >= 0)
            return id;
    }
    return -1;
}

int AnimationManager::getAnimationsSetSize(const Data::AnimationSet &) const
{
    return ANIMATION_COUNT;
}

bool AnimationManager::canBeInterrupted(int animation, int other, Data::AnimationSet &set)
{
    switch (animation) {
    case 25:
    case 26:
    case 31:
    case 34:
    case 37:
    case 64:
    case 66:
    case 179:
    case 180:
    case 184:
    case 187:
        return false;
    case 71:
        return set.animations[220] != other;
    default:
        return true;
    }
}

bool AnimationManager::canBeFrameSkipped(int animation, int, const Data::AnimationSet &)
{
    switch (animation) {
    case 177:
    case 191:
    case 194:
    case 199:
    case 204:
    case 209:
    case 210:
    case 212:
        return true;
    default:
        return false;
    }
}
