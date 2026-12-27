// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
class Player {
public:
    static Player *s_player;

    unsigned char unknown_000[0x528];
    float speed; // Name inferred.
};

// Debug command: lowers the player's speed, down to a limit.
void decreaseCaracterSpeed(bool)
{
    float &speed = Player::s_player->speed;
    const float decreased = speed - 1.0f;
    speed = decreased < 1.0f ? 1.0f : decreased;
}
