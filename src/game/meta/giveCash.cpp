// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
class Player {
public:
    static Player *s_player;

    void addCash(int amount, int delay); // Parameter meanings inferred.
};

// Debug command: gives the player 10,000 dollars.
void giveCash(bool)
{
    Player::s_player->addCash(10000, 3000);
}
