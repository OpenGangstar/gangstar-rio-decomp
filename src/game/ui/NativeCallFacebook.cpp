// FLAGS: -O3 -fno-strict-aliasing -fsigned-char

namespace gameswf {
struct FunctionCall;
}

extern "C" int puts(const char *text);

namespace glot {
class TrackingManager {
public:
    static TrackingManager *GetInstance();
};
}

namespace glf {
void AndroidLaunchFacebook();
}

class Player {
public:
    static Player *s_player;

    unsigned char unknown_000[1660];
    int level; // The name is uncertain; tracking events report it plus one.
};

// Unnamed in retail.
void TrackEvent(glot::TrackingManager *manager, int event, int level);

void NativeCallFacebook(const gameswf::FunctionCall &)
{
    puts("////////////////////////////////////\n NativeCallFacebook\n//////////////////////////////////");
    TrackEvent(glot::TrackingManager::GetInstance(), 9169, Player::s_player->level + 1);
    glf::AndroidLaunchFacebook();
}
