// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
void operator delete(void *memory);

class Player {
public:
    void setAbsorbtion(int value);
    // Both names inferred.
    bool canAbsorbMore() const { return absorbtion == 0 || absorbtion > maximumAbsorbtion; }

private:
    unsigned char unknown_000[2216];
    int maximumAbsorbtion;
    int absorbtion;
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
    Player *player;
};

class DefenseConsumable : public ConsumableItem {
public:
    DefenseConsumable(Player *player);
    __attribute__((used)) virtual ~DefenseConsumable() {}
    virtual bool use();
};

DefenseConsumable::DefenseConsumable(Player *player) : ConsumableItem(player, 3) {}

// Retail never sets a return value here.
bool DefenseConsumable::use()
{
    bool empty = isEmpty();
    if (!empty) {
        if (player->canAbsorbMore()) {
            player->setAbsorbtion(300);
            playSound(SoundManager::getInstance(), "sfx_potion_of_ancestors_defense", 0, 0.0f);
            subOne();
        }
    }
}
