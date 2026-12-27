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
    virtual bool use() = 0;
    bool isEmpty();
    void subOne();

protected:
    unsigned char unknown_04[8];
    Character *owner;
};

class VoodooScrollConsumable : public ConsumableItem {
public:
    VoodooScrollConsumable(Player *player);
    __attribute__((used)) virtual ~VoodooScrollConsumable() {}
    virtual bool use();
};

VoodooScrollConsumable::VoodooScrollConsumable(Player *player) : ConsumableItem(player, 2) {}

bool VoodooScrollConsumable::use()
{
    bool empty = isEmpty();
    if (!empty) {
        Player::s_followerTutorial = true;
        SpawnMgr::Get()->spawnAlliedZombiesFor(owner);
        playSound(SoundManager::getInstance(), "sfx_vodoo_scroll", 0, 0.0f);
        subOne();
    }
}
