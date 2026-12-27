// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
class Player {
public:
    static Player *s_player;

    unsigned char unknown_000[0x528];
    float speed; // Name inferred.
};

// Debug command: raises the player's speed, up to a limit.
void increaseCaracterSpeed(bool)
{
    float &speed = Player::s_player->speed;
    const float increased = speed + 1.0f;
    speed = increased > 50.0f ? 50.0f : increased;
}
