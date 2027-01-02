// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Slots 0-35 of the Player vtable are not observed here.
class Player {
public:
#define UNKNOWN_SLOTS(row)             \
    virtual void unknownSlot##row##0(); \
    virtual void unknownSlot##row##1(); \
    virtual void unknownSlot##row##2(); \
    virtual void unknownSlot##row##3(); \
    virtual void unknownSlot##row##4(); \
    virtual void unknownSlot##row##5()
    UNKNOWN_SLOTS(0);
    UNKNOWN_SLOTS(1);
    UNKNOWN_SLOTS(2);
    UNKNOWN_SLOTS(3);
    UNKNOWN_SLOTS(4);
    UNKNOWN_SLOTS(5);
    virtual int getMaxHealth();

    static Player* s_player;

    unsigned char unknown_004[1508 - 4];
    float sprintDuration;
    unsigned char unknown_5e8[2196 - 1512];
    int maxHealth;
};

class Gauge {
public:
    void setBarWidthScale(float scale);
};

class CHudManager {
public:
    static CHudManager* getInstance();
    void pokeHealthBar(bool instant);

    unsigned char unknown_00[204];
    Gauge* healthBar;
};

// The retail class also holds the level and the parameters, which stand in the skill here.
class Skill {
public:
    virtual void ApplySkillParameters();
    virtual void SpecificPostUpgrade();
    virtual void SpecificPostDowngrade();
};

class HealthSkill : public Skill {
public:
    virtual void ApplySkillParameters();
    void SetSprintDurationBonus(int level, int percentPerLevel);
    void SetHealthBonus(int level, int percentPerLevel);

private:
    int level;
    const int* parameters;
    unsigned char unknown_0c[36 - 12];
    int baseHealth;
};

void HealthSkill::ApplySkillParameters()
{
    SetSprintDurationBonus(level, parameters[0]);
    SetHealthBonus(level, parameters[1]);
}

void HealthSkill::SetSprintDurationBonus(int level, int percentPerLevel)
{
    Player::s_player->sprintDuration = 1.0 + level * percentPerLevel * 0.01;
}

void HealthSkill::SetHealthBonus(int level, int percentPerLevel)
{
    if (baseHealth == 0)
        baseHealth = Player::s_player->getMaxHealth();

    float bonus = level * percentPerLevel * 0.01;
    Player::s_player->maxHealth = baseHealth + baseHealth * bonus;
    CHudManager::getInstance()->healthBar->setBarWidthScale(1.0f + bonus);
    CHudManager::getInstance()->pokeHealthBar(false);
}
