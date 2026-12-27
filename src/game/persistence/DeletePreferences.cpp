// FLAGS: -fno-strict-aliasing -fsigned-char
class AchievementManager {
public:
    static AchievementManager *getInstance()
    {
        static AchievementManager s_achievementManager;
        return &s_achievementManager;
    }
    void Delete();
};

class Player {
public:
    void setReputation(int reputation);
    void setLevel(int level, bool notify);

    static Player *s_player;
};

class Preferences {
public:
    Preferences();
    ~Preferences();
    static const char *GetDefaultFilename();
    void DeleteFile(const char *name);
    void SampleAndSave(const char *name);

private:
    unsigned char unknown_00[8];
};

extern bool g_devCheat;

void DeletePreferences(bool)
{
    if (g_devCheat) {
        AchievementManager::getInstance()->Delete();
        Player::s_player->setReputation(0);
        Player::s_player->setLevel(0, true);
        Preferences preferences;
        preferences.DeleteFile(Preferences::GetDefaultFilename());
        preferences.SampleAndSave(Preferences::GetDefaultFilename());
    }
}
