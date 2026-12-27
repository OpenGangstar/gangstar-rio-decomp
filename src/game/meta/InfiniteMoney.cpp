// FLAGS: -O3 -fno-strict-aliasing -fsigned-char

class Player {
public:
    static Player *s_player;
    void richAsCroesus(bool enabled);
};

void InfiniteMoney(bool enabled)
{
    Player::s_player->richAsCroesus(enabled);
}
