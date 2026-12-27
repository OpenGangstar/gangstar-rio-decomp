// FLAGS: -O3 -fno-strict-aliasing
// AnimationManager::getCombatAnimList: chooses the combat animations for the weapon that a character holds.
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
    int unknown_78; // animation set used when Character::unknown_554 is set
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
