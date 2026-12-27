// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "../../src/game/characters/PhysicAttributes.h"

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
static inline bool isAbove(const vector3df &p, float g) { return g > p.Z - 10.0f; }
static inline float max_(float a, float b) { return a > b ? a : b; }

static inline bool canLeaveGround(Character *c)
{
    return GameObjectManager::isAirplane(c->metatype)
        || GameObjectManager::sGom.metatypes[c->metatype].category == ObjectMetatype::HELICOPTER;
}

// NONMATCHING: 8 of 207 words differ. Only the last two cold blocks are exchanged: the test of the driving state and the
// reload of the height records.
float PhysicAttributes::GetHeight(const vector3df &position, float height, int index, float margin)
{
    m_infos[index].active = false;
    advanceUseCounter();
    int material = 0;
    float ground = SetHeightAttributes(position, m_infos[index], height, material);
    Character *const *info = 0;
    if (m_body && m_body->GetUserData()) info = &m_body->GetUserData()->object;
    if (margin == 0.0f) {
        if (info && (*info) && (*info)->properties->unknown_20 && (*info)->unknown_5c9)
            margin = 10000.0f;
        else
            margin = 1000.0f;
    }
    if (ground != 999999.0f && (ground < m_infos[index].lastPosition.Z + margin
        || (info && (*info) && (GameObjectManager::isAirplane((*info)->metatype)
        || GameObjectManager::sGom.metatypes[(*info)->metatype].category == ObjectMetatype::HELICOPTER
        || ((*info)->isCharacter() && (*info)->unknown_669))))) {
    m_infos[index].position = position;
    if (ground > position.Z - 10.0f && height + position.Z + 20.0f > m_infos[index].maxHeight)
        unknown_2c = true;
    m_infos[index].unknown_264 = -999999.0f;
    if (info && (*info) && (*info)->isCharacter() && (*info)->carUnderneath
        && (!(*info)->vehicle || !(*info)->hasState(Character::STATE_DRIVING))
        && (*info)->isOnCar && !(*info)->unknown_624)
        m_infos[index].FindHeightWithCar((*info));
    ground = max_(ground, m_infos[index].unknown_264);
    m_infos[index].position.Z = ground;
    m_infos[index].lastPosition = position;
    m_infos[index].lastPosition.Z = ground;
    return ground;
 }
        m_infos[index].lastPosition = position;
        return position.Z;
}
