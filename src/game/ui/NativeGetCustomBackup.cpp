// FLAGS: -O3 -fno-strict-aliasing
namespace gameswf { struct FunctionCall; }

class Player {
public:
    int getCustoms() const;
    static Player *s_player;
};

// The customs are only requested; their backup is made by the callee.
void NativeGetCustomBackup(const gameswf::FunctionCall &)
{
    if (Player::s_player != 0)
        Player::s_player->getCustoms();
}
