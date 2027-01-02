// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-early-inlining
// -fno-early-inlining is fitted and stands for other callers or larger helpers in retail's file, which are not known:
// without it 7 of the 81 words of NPC::disable() differ.

// NPC::disable needs -fno-early-inlining, which gives the count and the first locked object their
// registers. The other functions of the class are in NPC.cpp.

class GameObjectManager;

// Partial layout.
class LevelObject {
public:
    struct Info {
        unsigned char unknown_00[16];
        int type;
        unsigned char unknown_14[12];
        bool is_vehicle;
    };

    virtual ~LevelObject();

    void showHighlight(int highlight);
    bool isActor() const;
    bool isEnabled() const;

    unsigned char unknown_04[8];
    GameObjectManager *manager; // +0x0c
    unsigned char unknown_10[4];
    LevelObject *next; // +0x14
    unsigned char unknown_18[35];
    signed char highlight; // +0x3b
    unsigned char unknown_3c[16];
    Info *info; // +0x4c
};

class GameObjectManager {
public:
    LevelObject *GetFirst(int list) const;
};

// Partial layout.
class Character : public LevelObject {
public:
    void disable();

    int getLockedCount() const { return locked_count; }
    LevelObject *getLockedObject() const { return getLockedCount() > 0 ? locked_objects[0] : 0; }
    bool isLockedObject(const LevelObject *object) const { return getLockedObject() == object; }
    void clearLockedObject()
    {
        if (locked_count > 0) {
            if (locked_objects[0]->highlight != -1 && highlight == locked_objects[0]->highlight)
                showHighlight(-1);
            locked_objects[0] = 0;
        }
    }

    unsigned char unknown_50[1920];
    int locked_count; // +0x7d0
    unsigned char unknown_7d4[8];
    LevelObject **locked_objects; // +0x7dc
    unsigned char unknown_7e0[384];
    LevelObject *target; // +0x960
    unsigned char unknown_964[424];
    unsigned int npc_flags; // +0xb0c, a member of NPC
};

class Player : public Character {
public:
    void delockTarget();

    static Player *s_player;
};

class ScriptManager {
public:
    static ScriptManager *getInstance();
    static void taggedKilled();
};

class NPC : public Character {
public:
    void disable();
    void tagForKill(bool tagged, bool shown);

private:
    enum { TAGGED_FOR_KILL = 0x200000 };
};

// Also makes every other object forget this one.
void NPC::disable()
{
    if (!isEnabled())
        return;
    if (npc_flags & TAGGED_FOR_KILL) {
        tagForKill(false, true);
        ScriptManager::getInstance();
        ScriptManager::taggedKilled();
    }
    Character::disable();

    for (LevelObject *object = manager->GetFirst(0); object; object = object->next) {
        Character *character = static_cast<Character *>(object);
        if (object->info->type == 10) {
            if (this == character->target)
                character->target = 0;
        } else if (object->isActor() && object->info->is_vehicle) {
            if (character->isLockedObject(this))
                character->clearLockedObject();
        }
    }

    Player *player = Player::s_player;
    if (this == player->target) {
        player->target = 0;
        player->delockTarget();
    }
}
