// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
class Skills {
public:
    void AddSkillPoint(int points);
};

class Player {
public:
    static Player *s_player;

    unsigned char unknown_000[0xb10];
    Skills skills;
};

// Debug command: grants five skill points.
void buySkillsPoints(bool)
{
    Player::s_player->skills.AddSkillPoint(5);
}
