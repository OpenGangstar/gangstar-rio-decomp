// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Partial layout.
class Player {
public:
    static Player *s_player;

    void setReputation(int reputation);

    unsigned char unknown_000[0x67c];
    int level;  // Name inferred.
};

class StoryManager {
public:
    static StoryManager *getInstance();
    int getReputation(int level) const;
};

// Debug command: gives the player the reputation of the next level.
void buyLeveUp(bool)
{
    const int reputation = StoryManager::getInstance()->getReputation(Player::s_player->level + 1);
    Player::s_player->setReputation(reputation);
}
