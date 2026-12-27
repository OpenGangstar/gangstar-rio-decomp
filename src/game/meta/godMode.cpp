// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
class Player {
public:
    static Player *s_player;

    unsigned char unknown_000[0x9b1];
    bool invincible; // name inferred from this command
};

// Debug command: makes the player invulnerable.
void godMode(bool enabled)
{
    Player::s_player->invincible = enabled;
}
