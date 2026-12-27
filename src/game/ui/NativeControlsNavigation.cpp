namespace gameswf {
struct FunctionCall;
}

namespace glot {

class TrackingManager {
public:
    static TrackingManager *GetInstance();
    // File-local in retail, so its real name is unknown.
    void trackCounter(int event, int value);
};

}

class Player {
public:
    static Player *s_player;

    unsigned char unknown_00[1660];
    int level;
};

void NativeControlsNavigation(const gameswf::FunctionCall &)
{
    glot::TrackingManager::GetInstance()->trackCounter(9166, Player::s_player->level + 1);
}
