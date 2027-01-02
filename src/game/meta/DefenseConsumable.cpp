// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
void operator delete(void *memory);

class Player {
public:
    void setAbsorbtion(int value);
    // Name inferred.
    bool canAbsorbMore() const { return maxShield == 0 || maxShield > shield; }

private:
    unsigned char unknown_000[2216];
    int shield;    // What is left; name inferred.
    int maxShield; // Name inferred.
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
    Player *player;
    int amount; // Name inferred.
    int type;   // Name inferred.
};

class DefenseConsumable : public ConsumableItem {
public:
    DefenseConsumable(Player *player);
    virtual ~DefenseConsumable() {}
    virtual void use();
};

DefenseConsumable::DefenseConsumable(Player *player) : ConsumableItem(player, 3) {}

// Retail never sets a return value here.
void DefenseConsumable::use()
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
