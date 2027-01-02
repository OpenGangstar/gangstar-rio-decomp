// FLAGS: -fno-strict-aliasing
// Only the virtual slots used below are identified.
class Player {
public:
    virtual void unknown_000();
    virtual void unknown_004();
    virtual void unknown_008();
    virtual void unknown_00c();
    virtual void unknown_010();
    virtual void unknown_014();
    virtual void unknown_018();
    virtual void unknown_01c();
    virtual void unknown_020();
    virtual void unknown_024();
    virtual void unknown_028();
    virtual void unknown_02c();
    virtual void unknown_030();
    virtual void unknown_034();
    virtual void unknown_038();
    virtual void unknown_03c();
    virtual void unknown_040();
    virtual void unknown_044();
    virtual void unknown_048();
    virtual void unknown_04c();
    virtual void unknown_050();
    virtual void unknown_054();
    virtual void unknown_058();
    virtual void unknown_05c();
    virtual void unknown_060();
    virtual void unknown_064();
    virtual void unknown_068();
    virtual void unknown_06c();
    virtual void unknown_070();
    virtual void unknown_074();
    virtual void unknown_078();
    virtual void unknown_07c();
    virtual void unknown_080();
    virtual void unknown_084();
    virtual void unknown_088();
    virtual void unknown_08c();
    virtual int getMaxHealth(); // name inferred
    virtual int getHealth();    // name inferred
    virtual void unknown_098();
    virtual void unknown_09c();
    virtual void unknown_0a0();
    virtual void unknown_0a4();
    virtual void unknown_0a8();
    virtual void unknown_0ac();
    virtual void unknown_0b0();
    virtual void unknown_0b4();
    virtual void unknown_0b8();
    virtual void unknown_0bc();
    virtual void unknown_0c0();
    virtual void unknown_0c4();
    virtual void unknown_0c8();
    virtual void unknown_0cc();
    virtual void unknown_0d0();
    virtual void unknown_0d4();
    virtual void unknown_0d8();
    virtual void unknown_0dc();
    virtual void unknown_0e0();
    virtual void unknown_0e4();
    virtual void unknown_0e8();
    virtual void unknown_0ec();
    virtual void unknown_0f0();
    virtual void unknown_0f4();
    virtual void unknown_0f8();
    virtual void unknown_0fc();
    virtual void unknown_100();
    virtual void unknown_104();
    virtual void unknown_108();
    virtual void unknown_10c();
    virtual void unknown_110();
    virtual void unknown_114();
    virtual void unknown_118();
    virtual void unknown_11c();
    virtual void unknown_120();
    virtual void unknown_124();
    virtual void unknown_128();
    virtual void unknown_12c();
    virtual void unknown_130();
    virtual void unknown_134();
    virtual void unknown_138();
    virtual void unknown_13c();
    virtual void unknown_140();
    virtual void unknown_144();
    virtual void unknown_148();
    virtual void unknown_14c();
    virtual void unknown_150();
    virtual void unknown_154();
    virtual void unknown_158();
    virtual void unknown_15c();
    virtual void unknown_160();
    virtual void unknown_164();
    virtual void unknown_168();
    virtual void unknown_16c();
    virtual void unknown_170();
    virtual void unknown_174();
    virtual void addHealth(int amount, bool unknown);
};

class ConsumableItem {
public:
    ConsumableItem(Player *player, int type);
    virtual ~ConsumableItem();
    virtual void use() = 0;

    bool isEmpty();
    bool subOne();

protected:
    int m_key; // Name inferred.
    int m_encodedAmount; // Name inferred.
    Player *m_player;
    int m_amount; // Name inferred.
    int m_type;   // Name inferred.
};

class MedkitConsumable : public ConsumableItem {
public:
    MedkitConsumable(Player *player);
    virtual ~MedkitConsumable() {}
    virtual void use();
};

MedkitConsumable::MedkitConsumable(Player *player) : ConsumableItem(player, 0)
{
}

void MedkitConsumable::use()
{
    if (isEmpty())
        return;
    if (m_player->getHealth() >= m_player->getMaxHealth())
        return;
    m_player->addHealth(300, false);
    subOne();
}
