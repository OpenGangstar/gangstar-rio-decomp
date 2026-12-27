// FLAGS: -O3 -fno-strict-aliasing -fsigned-char

namespace gameswf {

class ASValue {
public:
    ASValue() : m_type(0), m_flags(0) {}
    ASValue(bool value) : m_type(1), m_flags(0) { m_bool = value; }
    ASValue(const char *value) : m_type(0), m_flags(0) { setString(value); }
    ~ASValue() { dropRefs(); }

    ASValue &operator=(const ASValue &other);
    void setString(const char *value);
    void dropRefs();
    double toNumber() const;
    const char *toCStr() const;

private:
    unsigned char m_type;
    unsigned char m_flags;
    union {
        bool m_bool;
        double *unknown_04;
    };
    int unknown_08;
};

struct ASEnvironment {
    ASValue *m_stack;
};

struct FunctionCall {
    ASValue *result;
    int unknown_04;
    int unknown_08;
    ASEnvironment *env;
    int argumentCount;
    int firstArgument;

    ASValue &arg(int index) const { return env->m_stack[firstArgument - index]; }
};

}

namespace glot {
class TrackingManager {
public:
    static TrackingManager *GetInstance();
};
}

class Preferences {
public:
    Preferences();
    ~Preferences();
    static const char *GetDefaultFilename();
    void SampleAndSave(const char *filename);

private:
    int unknown_00[2];
};

class MenuMgr {
public:
    static MenuMgr *getInstance();

    unsigned char unknown_00[204];
    bool m_showNotification;
};

class Player {
public:
    static Player *s_player;

    unsigned char unknown_000[1660];
    int m_level; // uncertain; tracking events report it plus one
};

// File-local in retail.
void TrackEvent(glot::TrackingManager *manager, int event, int level);

void NativeSetShowNotification(const gameswf::FunctionCall &)
{
    Preferences preferences;
    MenuMgr *menus = MenuMgr::getInstance();
    menus->m_showNotification = !menus->m_showNotification;
    preferences.SampleAndSave(Preferences::GetDefaultFilename());
    if (MenuMgr::getInstance()->m_showNotification)
        TrackEvent(glot::TrackingManager::GetInstance(), 25532, Player::s_player->m_level + 1);
    else
        TrackEvent(glot::TrackingManager::GetInstance(), 25533, Player::s_player->m_level + 1);
}
