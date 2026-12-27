// FLAGS: -fno-strict-aliasing -fsigned-char
// Adapted from the Miami Vindication reconstruction of the same class.

class InGameTextLayout {
public:
    void setTimer(bool visible, int minutes, int seconds, int hundredths);
};

class MenuMgr {
public:
    static MenuMgr *getInstance();

    int unknown_00;
    InGameTextLayout *inGameText;
};

class ScriptManager {
public:
    static bool s_isInMenu;
};

class LevelObjectType {
public:
    enum { NPC = 10 };

    unsigned char unknown_00[16];
    int kind;
};

class LevelObject {
public:
    bool isPhotographed() const { return type->kind == LevelObjectType::NPC && (npcFlags & 0x10000) != 0; }

    unsigned char unknown_00[0x4c];
    LevelObjectType *type;
    unsigned char unknown_50[0xb0c - 0x50];
    unsigned int npcFlags; // Belongs to the NPC subclass.
};

class Player {
public:
    void clearPhotoTargets();
    void addPhotoTarget(LevelObject *target);

    static Player *s_player;
};

// IMissionCondition is header-only in retail (its WEAK copies belong to another TU).
// cause() is declared out of line so it is the key function and those copies are not
// emitted here.
class IMissionCondition {
public:
    virtual ~IMissionCondition() {}
    virtual bool evaluate(int elapsed) = 0;
    virtual void draw() = 0;
    virtual int cause() const;
};

class MissionConditionPhotographQuickly : public IMissionCondition {
public:
    MissionConditionPhotographQuickly(LevelObject* target, int time);
    virtual ~MissionConditionPhotographQuickly();
    virtual bool evaluate(int elapsed);
    virtual void draw();

private:
    int remaining;          // +4
    bool photographed;      // +8
    LevelObject* target;    // +12
};

void MissionConditionPhotographQuickly::draw()
{
}

MissionConditionPhotographQuickly::~MissionConditionPhotographQuickly()
{
}

bool MissionConditionPhotographQuickly::evaluate(int elapsed)
{
    if (!photographed && target->isPhotographed()) {
        photographed = true;
        Player::s_player->clearPhotoTargets();
        if (MenuMgr::getInstance()->inGameText)
            MenuMgr::getInstance()->inGameText->setTimer(true, 0, 0, 0);
        remaining = 0;
    }

    if (remaining > 0 && !ScriptManager::s_isInMenu) {
        if (MenuMgr::getInstance()->inGameText)
            MenuMgr::getInstance()->inGameText->setTimer(true, remaining / 60000, (remaining / 1000) % 60, (remaining % 1000) / 10);
        remaining -= elapsed;
        return true;
    }

    return photographed;
}

MissionConditionPhotographQuickly::MissionConditionPhotographQuickly(LevelObject *object, int time)
    : remaining(time), photographed(false), target(object)
{
    Player::s_player->addPhotoTarget(object);
}
