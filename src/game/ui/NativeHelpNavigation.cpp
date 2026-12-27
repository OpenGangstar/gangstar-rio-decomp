namespace gameswf { struct FunctionCall; }

namespace glot {
class TrackingManager {
public:
    static TrackingManager *GetInstance();
};
}

class Player {
public:
    static Player *s_player;

    unsigned char unknown_000[1660];
    int helpNavigationCount;  // name inferred
};

// Unnamed function at 0x5b4dbc; its name and signature are inferred.
void trackEvent(glot::TrackingManager *manager, int eventId, int value);

void NativeHelpNavigation(const gameswf::FunctionCall &)
{
    trackEvent(glot::TrackingManager::GetInstance(), 9165, Player::s_player->helpNavigationCount + 1);
}
