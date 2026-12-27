// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// The members past the weapon data belong to Player; only what the skill
// writes is declared.
class WeaponInfos;

class Player {
public:
    static Player* s_player;

    unsigned char unknown_000[1540];
    float naturalArmorAbsorption;
    unsigned char unknown_608[1792 - 1544];
    WeaponInfos* weaponInfos;
};

class WeaponManager {
public:
    static WeaponManager* getInstance();
    void setBonusMeleeDamage(float bonus, WeaponInfos& infos);
};

class StrengthSkill {
public:
    virtual void ApplySkillParameters();
    void SetBonusMeleeDamage(int level, int percentPerLevel);
    void SetNaturalArmorAbsorption(int level, int percentPerLevel);

private:
    int level;
    const int* parameters;
};

void StrengthSkill::ApplySkillParameters()
{
    SetBonusMeleeDamage(level, parameters[0]);
    SetNaturalArmorAbsorption(level, parameters[1]);
}

void StrengthSkill::SetBonusMeleeDamage(int level, int percentPerLevel)
{
    WeaponManager::getInstance()->setBonusMeleeDamage(1.0 + level * percentPerLevel * 0.01,
                                                      *Player::s_player->weaponInfos);
}

void StrengthSkill::SetNaturalArmorAbsorption(int level, int percentPerLevel)
{
    Player::s_player->naturalArmorAbsorption = level * percentPerLevel * 0.01;
}
