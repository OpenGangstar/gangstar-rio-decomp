// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
class Player {
public:
    static Player *s_player;

    void addCash(int amount, int delay); // Parameter meanings inferred.
};

void saveStateAfterItemBought();

// Debug command: gives the player 50,000 dollars.
void mediumMoney(bool)
{
    Player::s_player->addCash(50000, 3000);
    saveStateAfterItemBought();
}
