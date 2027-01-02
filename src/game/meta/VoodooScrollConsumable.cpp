// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
void operator delete(void *memory);

class Character;

class Player {
public:
    static bool s_followerTutorial;
};

class SpawnMgr {
public:
    static SpawnMgr *Get();
    void spawnAlliedZombiesFor(Character *character);
};

namespace vox {
class EmitterHandle {
public:
    ~EmitterHandle();

private:
    unsigned char unknown_00[40];
};
}

class SoundManager {
public:
    static SoundManager *getInstance();
};

// File-local in retail at 0x51d1b0, so its real name is unknown.
vox::EmitterHandle playSound(SoundManager *manager, const char *name, int unknown_c, float unknown_d);

class ConsumableItem {
public:
    ConsumableItem(Player *player, int type);
    virtual ~ConsumableItem();
    virtual void use() = 0;
    bool isEmpty();
    bool subOne();

protected:
    int key;           // Name inferred.
    int encodedAmount; // Name inferred.
    Character *player;
    int amount; // Name inferred.
    int type;   // Name inferred.
};

class VoodooScrollConsumable : public ConsumableItem {
public:
    VoodooScrollConsumable(Player *player);
    virtual ~VoodooScrollConsumable() {}
    virtual void use();
};

VoodooScrollConsumable::VoodooScrollConsumable(Player *player) : ConsumableItem(player, 2) {}

void VoodooScrollConsumable::use()
{
    bool empty = isEmpty();
    if (!empty) {
        Player::s_followerTutorial = true;
        SpawnMgr::Get()->spawnAlliedZombiesFor(player);
        playSound(SoundManager::getInstance(), "sfx_vodoo_scroll", 0, 0.0f);
        subOne();
    }
}
