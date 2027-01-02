// FLAGS: -fno-strict-aliasing
class Player {
public:
    void resetBloodlustTimer();
};

class ConsumableItem {
public:
    ConsumableItem(Player *player, int type);
    virtual ~ConsumableItem();
    virtual void use() = 0;

protected:
    bool isEmpty();
    bool subOne();

    int key; // Name inferred.
    int encodedAmount; // Name inferred.
    Player *player;
    int amount; // Name inferred.
    int type;   // Name inferred.
};

class BloodlustConsumable : public ConsumableItem {
public:
    BloodlustConsumable(Player *player);
    virtual ~BloodlustConsumable() {}
    virtual void use();
};

BloodlustConsumable::BloodlustConsumable(Player *player) : ConsumableItem(player, 1)
{
}

void BloodlustConsumable::use()
{
    if (!isEmpty()) {
        player->resetBloodlustTimer();
        subOne();
    }
}
