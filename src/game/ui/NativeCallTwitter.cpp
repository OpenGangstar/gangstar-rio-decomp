// FLAGS: -fno-strict-aliasing -fsigned-char
extern "C" int puts(const char *text);

namespace gameswf {
struct FunctionCall;
}

namespace glot {
class TrackingManager {
public:
    static TrackingManager *GetInstance();
    // Unnamed in retail; records one tracking event with two values.
    void addEvent(int value, int level);
};
}

namespace glf {
void AndroidLaunchTwitter();
}

class Player {
public:
    static Player *s_player;

    unsigned char unknown_000[0x67c];
    int level;
};

void NativeCallTwitter(const gameswf::FunctionCall &)
{
    puts("////////////////////////////////////\n NativeCallTwitter\n//////////////////////////////////");
    glot::TrackingManager::GetInstance()->addEvent(9168, Player::s_player->level + 1);
    glf::AndroidLaunchTwitter();
}
