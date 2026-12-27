// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
class Player {
public:
    static Player *s_player;

    void addCash(int amount, int delay); // Parameter meanings inferred.
};

void saveStateAfterItemBought();

void smallMoney(bool)
{
    Player::s_player->addCash(20000, 3000);
    saveStateAfterItemBought();
}
