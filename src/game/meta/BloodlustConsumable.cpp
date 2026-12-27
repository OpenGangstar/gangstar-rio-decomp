// FLAGS: -fno-strict-aliasing
class Player {
public:
    void resetBloodlustTimer();
};

class ConsumableItem {
public:
    ConsumableItem(Player *player, int type);
    virtual ~ConsumableItem();
    virtual void use();

protected:
    bool isEmpty();
    void subOne();

    int unknown_04;
    int unknown_08;
    Player *player;
};

class BloodlustConsumable : public ConsumableItem {
public:
    BloodlustConsumable(Player *player);
    __attribute__((used)) virtual ~BloodlustConsumable() {}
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
