// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-early-inlining
// -fno-early-inlining is fitted and stands for other callers or larger helpers in retail's file, which are not known:
// without it 11 of the 36 words of NPC::isTargetable() differ.

// NPC::isTargetable needs -fno-early-inlining, which changes the branch on the high half of the
// state test. The other functions of the class are in NPC.cpp.

class CharacterAnimator {
public:
    bool isCurrentMainAnimation(int animation) const;
};

// Partial layout. The names of the first virtual functions are not needed here.
class LevelObject {
public:
    virtual void virtual_00();
    virtual void virtual_04();
    virtual void virtual_08();
    virtual void virtual_0c();
    virtual void virtual_10();
    virtual void virtual_14();
    virtual void virtual_18();
    virtual void virtual_1c();
    virtual void virtual_20();
    virtual void virtual_24();
    virtual void virtual_28();
    virtual void virtual_2c();
    virtual void virtual_30();
    virtual void virtual_34();
    virtual void virtual_38();
    virtual void virtual_3c();
    virtual void virtual_40();
    virtual void virtual_44();
    virtual void virtual_48();
    virtual void virtual_4c();
    virtual void virtual_50();
    virtual void virtual_54();
    virtual void virtual_58();
    virtual void virtual_5c();
    virtual void virtual_60();
    virtual void virtual_64();
    virtual void virtual_68();
    virtual void virtual_6c();
    virtual void virtual_70();
    virtual void virtual_74();
    virtual void virtual_78();
    virtual void virtual_7c();
    virtual void virtual_80();
    virtual void virtual_84();
    virtual void virtual_88();
    virtual void virtual_8c();
    virtual void virtual_90();
    virtual void virtual_94();
    virtual bool isDead() const;

    enum { TARGETABLE = 4 };

    unsigned int unknown_04;
    unsigned int flags;
    unsigned char unknown_0c[96];
};

class Character : public LevelObject {
public:
    enum { IN_VEHICLE = 0x100, DEAD_ANIMATION = 62 };

    bool hasState(unsigned long long mask) const { return (state & mask) == mask; }

    CharacterAnimator animator; // +0x6c
    unsigned char unknown_6d[2071];
    LevelObject *vehicle; // +0x884
    unsigned char unknown_888[48];
    unsigned long long state; // +0x8b8
};

class GameObjectManager {
public:
    static bool isCritter(LevelObject *object);
};

class NPC : public Character {
public:
    bool isTargetable();
};

// Dead characters, critters aside, and characters in a vehicle cannot be targeted.
bool NPC::isTargetable()
{
    if (isDead())
        return false;
    if (!GameObjectManager::isCritter(this) && animator.isCurrentMainAnimation(DEAD_ANIMATION))
        return false;
    if (vehicle && hasState(IN_VEHICLE))
        return false;
    return flags & TARGETABLE;
}
