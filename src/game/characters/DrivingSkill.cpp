class Player {
public:
    static Player *s_player;

    unsigned char unknown_000[1556];
    float m_accelerationBonus; // name inferred from the setter below
};

class DrivingSkill {
public:
    void ApplySkillParameters();
    void SetAccelerationBonus(int level, int percentPerLevel);

private:
    int unknown_00;
    int m_level;       // name inferred
    int *m_parameters; // name inferred
};

void DrivingSkill::ApplySkillParameters()
{
    SetAccelerationBonus(m_level, m_parameters[0]);
}

void DrivingSkill::SetAccelerationBonus(int level, int percentPerLevel)
{
    Player::s_player->m_accelerationBonus = 1.0 + level * percentPerLevel * 0.01;
}
