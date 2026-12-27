// FLAGS: -fno-strict-aliasing
class Character;

void CustomFree(void *memory, int hint);

class LevelObject {
public:
    void showHighlight(int highlight);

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
    virtual bool isDead() const;

    int unknown_04;
    unsigned int flags;
};

class Character : public LevelObject {
public:
    bool canDetectTarget(Character *target);
    bool canSeeTarget(LevelObject *target);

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
    virtual LevelObject *slot_140();

    unsigned char unknown_00c[2388];
    LevelObject *target;  // name inferred
};

class Player : public Character {
public:
    static Player *s_player;
};

class CHudManager {
public:
    static void displayOnMinimap(LevelObject *object, bool display, bool important);
};

namespace std {
struct _List_node_base {
    void unhook();

    _List_node_base *_M_next;
    _List_node_base *_M_prev;
};
}

struct TrackingSpotNode : std::_List_node_base {
    LevelObject *object;
};

class MenuMgr {
public:
    static MenuMgr *getInstance();
    void AddTrackingSpot(LevelObject *object);
    void RemoveTrackingSpot(LevelObject *object)
    {
        std::_List_node_base *node = trackingSpots._M_next;
        std::_List_node_base *end = &trackingSpots;
        while (node != end) {
            std::_List_node_base *current = node;
            node = node->_M_next;
            if (static_cast<TrackingSpotNode *>(current)->object == object) {
                current->unhook();
                CustomFree(current, 0);
            }
        }
    }

private:
    unsigned char unknown_00[252];
    std::_List_node_base trackingSpots;
};

class MissionCondition {
public:
    virtual ~MissionCondition() {}
    virtual bool evaluate(int elapsed) = 0;
    virtual void draw() = 0;
    virtual int cause() const = 0;
};

// Member names are inferred from their use.
class MissionConditionSneakFrom : public MissionCondition {
public:
    MissionConditionSneakFrom(Character *character, bool keepHighlight, bool checkSight);
    virtual ~MissionConditionSneakFrom();
    virtual bool evaluate(int elapsed);
    virtual void draw();
    virtual int cause() const;

private:
    Character *character;
    int alertTime;
    bool detected;
    bool checkSight;
};

void MissionConditionSneakFrom::draw()
{
}

MissionConditionSneakFrom::MissionConditionSneakFrom(Character *character, bool keepHighlight, bool checkSight)
    : character(character), alertTime(0), detected(false), checkSight(checkSight)
{
    this->character->showHighlight(2);
    this->character->flags |= 0x20;
    CHudManager::displayOnMinimap(this->character, true, true);
    MenuMgr::getInstance()->AddTrackingSpot(this->character);
    if (!keepHighlight)
        this->character->showHighlight(-1);
}

MissionConditionSneakFrom::~MissionConditionSneakFrom()
{
    CHudManager::displayOnMinimap(character, false, true);
    character->flags &= ~0x20;
    MenuMgr::getInstance()->RemoveTrackingSpot(character);
    character->showHighlight(-1);
}

bool MissionConditionSneakFrom::evaluate(int elapsed)
{
    if (!character || character->isDead())
        return false;

    if (detected) {
        alertTime -= elapsed;
    } else {
        LevelObject *target = character->target;
        if (Player::s_player == target
            || (target && Player::s_player->slot_140() == target)
            || (checkSight && character->canDetectTarget(Player::s_player)
                && character->canSeeTarget(Player::s_player))) {
            detected = true;
            alertTime = 2000;
        }
    }

    return !detected || alertTime > 0;
}

int MissionConditionSneakFrom::cause() const
{
    return 12511;
}
