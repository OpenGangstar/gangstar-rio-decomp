// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
namespace gameswf {
class ASValue {
public:
    bool isString() const { return type == STRING || type == UNICODE_STRING; }
    double toNumber() const;
    const char *toCStr() const;

private:
    enum { STRING = 3, UNICODE_STRING = 4 };
    unsigned char type;
    unsigned char unknown_01[11];
};

struct Environment {
    ASValue *stack;
};

class FunctionCall {
public:
    const ASValue &arg(int index) const { return environment->stack[firstArgument - index]; }

    ASValue *result;            // +0x00
    unsigned char unknown_04[8];
    Environment *environment;   // +0x0c
    int argumentCount;          // +0x10
    int firstArgument;          // +0x14
};
}

namespace glot {
class TrackingManager {
public:
    static TrackingManager *GetInstance();
};
}

// Unnamed in the retail symbol table; it records one tracking event.
extern void trackEvent(glot::TrackingManager *manager, int event, int value, int level);

class TrackingLog {
public:
    static TrackingLog *GetInstance();
    void SendData();
};

class Player {
public:
    static Player *s_player;

    unsigned char unknown_000[0x67c];
    int level; // name inferred from its use as a one-based level
};

enum {
    EVENT_SKILL_0 = 9112,
    EVENT_SKILL_1,
    EVENT_SKILL_2,
    EVENT_SKILL_3
};

void NativeRegisterSkillPointAssign(const gameswf::FunctionCall &call)
{
    int points = (int)call.arg(0).toNumber();
    if (points > 0)
        trackEvent(glot::TrackingManager::GetInstance(), EVENT_SKILL_0, points, Player::s_player->level + 1);
    points = (int)call.arg(1).toNumber();
    if (points > 0)
        trackEvent(glot::TrackingManager::GetInstance(), EVENT_SKILL_1, points, Player::s_player->level + 1);
    points = (int)call.arg(2).toNumber();
    if (points > 0)
        trackEvent(glot::TrackingManager::GetInstance(), EVENT_SKILL_2, points, Player::s_player->level + 1);
    points = (int)call.arg(3).toNumber();
    if (points > 0)
        trackEvent(glot::TrackingManager::GetInstance(), EVENT_SKILL_3, points, Player::s_player->level + 1);
    TrackingLog::GetInstance()->SendData();
}
