// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// The members past the weapon data belong to Player; only what the skill
// writes is declared.
class WeaponInfos;

class Player {
public:
    static Player* s_player;

    unsigned char unknown_000[1792];
    WeaponInfos* weaponInfos;
    unsigned char unknown_704[2608 - 1796];
    float aimingSpread; // name provisional
};

class WeaponManager {
public:
    static WeaponManager* getInstance();
    void setBonusDamage(float bonus, WeaponInfos& infos);
};

// The retail class also holds the level and the parameters, which stand in the skill here.
class Skill {
public:
    virtual void ApplySkillParameters();
    virtual void SpecificPostUpgrade();
    virtual void SpecificPostDowngrade();
};

class ShootingSkill : public Skill {
public:
    virtual void ApplySkillParameters();
    void SetBonusDamage(int level, int percentPerLevel);
    void SetAccuracyBonus(int level, int percentPerLevel);

private:
    int level;
    const int* parameters;
};

void ShootingSkill::ApplySkillParameters()
{
    SetBonusDamage(level, parameters[1]);
    SetAccuracyBonus(level, parameters[0]);
}

void ShootingSkill::SetBonusDamage(int level, int percentPerLevel)
{
    WeaponManager::getInstance()->setBonusDamage(1.0 + level * percentPerLevel * 0.01,
                                                 *Player::s_player->weaponInfos);
}

void ShootingSkill::SetAccuracyBonus(int level, int percentPerLevel)
{
    float spread = 1.0 - level * percentPerLevel * 0.01;
    if (spread < 0.0f)
        spread = 0.0f;
    Player::s_player->aimingSpread = spread;
}
