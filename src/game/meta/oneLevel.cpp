// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
class Player {
public:
    static Player *s_player;

    void ForceLevelUp(int levels);
};

void saveStateAfterItemBought();

// Debug command: raises the player by one level.
void oneLevel(bool)
{
    Player::s_player->ForceLevelUp(1);
    saveStateAfterItemBought();
}
