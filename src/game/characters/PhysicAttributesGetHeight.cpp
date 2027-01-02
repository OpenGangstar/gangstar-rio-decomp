// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "PhysicAttributes.h"

// Partial layouts of the owner of a body.
struct ObjectProperties {
    enum { CHARACTER = 2 };

    unsigned char unknown_00[24];
    unsigned long long type;
    bool unknown_20;
};

class Character {
public:
    enum { STATE_DRIVING = 0x100 };

    bool isCharacter() const { return (properties->type & ObjectProperties::CHARACTER) != 0; }
    bool hasState(unsigned long long state) const { return (states & state) == state; }

    unsigned char unknown_00[0x4c];
    ObjectProperties *properties;
    int metatype; // 0x50
    unsigned char unknown_54[0x5c9 - 0x54];
    bool unknown_5c9;
    unsigned char unknown_5ca[0x624 - 0x5ca];
    bool unknown_624;
    unsigned char unknown_625[0x669 - 0x625];
    bool unknown_669;
    unsigned char unknown_66a[0x76c - 0x66a];
    Vehicle *carUnderneath; // 0x76c
    unsigned char unknown_770[0x884 - 0x770];
    Vehicle *vehicle;
    unsigned char unknown_888[0x8b8 - 0x888];
    unsigned long long states;
    unsigned char unknown_8c0[0xaaf - 0x8c0];
    bool isOnCar;
};

struct ObjectMetatype {
    enum { HELICOPTER = 7 };

    unsigned char unknown_00[16];
    int category;
    unsigned char unknown_14[36];
};

class GameObjectManager {
public:
    static bool isAirplane(int metatype);

    static GameObjectManager sGom;

    unsigned char unknown_00[16];
    ObjectMetatype *metatypes;
};

static inline void advanceUseCounter()
{
    const int next = static_cast<unsigned short>(s_currentUsed + 1);
    s_currentUsed = next;
    if (next >= 1024)
        s_currentUsed = 0;
}
static inline float larger(float a, float b) { return a > b ? a : b; }

// The early returns are the original form as far as the block order shows: GCC takes them for the less likely way.
static inline bool isStandingOnCar(Character *const *info)
{
    if (!info || !*info || !(*info)->isCharacter() || !(*info)->carUnderneath)
        return false;
    if ((*info)->vehicle && (*info)->hasState(Character::STATE_DRIVING))
        return false;
    return (*info)->isOnCar && !(*info)->unknown_624;
}

// Finds the ground below a position and keeps the result in the height record with the given index.
float PhysicAttributes::GetHeight(const vector3df &position, float height, int index, float margin)
{
    m_infos[index].active = false;
    advanceUseCounter();
    int material = 0;
    float ground = SetHeightAttributes(position, m_infos[index], height, material);
    Character *const *info = 0;
    if (m_body && m_body->GetUserData())
        info = &m_body->GetUserData()->object;
    if (margin == 0.0f) {
        if (info && *info && (*info)->properties->unknown_20 && (*info)->unknown_5c9)
            margin = 10000.0f;
        else
            margin = 1000.0f;
    }
    if (ground != 999999.0f
        && (ground < m_infos[index].lastPosition.v[2] + margin
            || (info && *info
                && (GameObjectManager::isAirplane((*info)->metatype)
                    || GameObjectManager::sGom.metatypes[(*info)->metatype].category == ObjectMetatype::HELICOPTER
                    || ((*info)->isCharacter() && (*info)->unknown_669))))) {
        m_infos[index].position = position;
        if (ground > position.v[2] - 10.0f && height + position.v[2] + 20.0f > m_infos[index].maxHeight)
            unknown_2c = true;
        m_infos[index].unknown_264 = -999999.0f;
        if (isStandingOnCar(info))
            m_infos[index].FindHeightWithCar(*info);
        ground = larger(ground, m_infos[index].unknown_264);
        m_infos[index].position.v[2] = ground;
        m_infos[index].lastPosition = position;
        m_infos[index].lastPosition.v[2] = ground;
        return ground;
    }
    m_infos[index].lastPosition = position;
    return position.v[2];
}
