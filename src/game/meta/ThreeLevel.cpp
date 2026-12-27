// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
class Player {
public:
    static Player *s_player;
    void ForceLevelUp(int levels);
};

void saveStateAfterItemBought();

void ThreeLevel(bool)
{
    Player::s_player->ForceLevelUp(3);
    saveStateAfterItemBought();
}
