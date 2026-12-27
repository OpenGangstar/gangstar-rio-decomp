// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
class Player {
public:
    static Player *s_player;

    void addCash(int amount, int delay); // Parameter meanings inferred.
};

// Debug command: gives the player 100,000 dollars without saving.
void buyMoney(bool)
{
    Player::s_player->addCash(100000, 3000);
}
