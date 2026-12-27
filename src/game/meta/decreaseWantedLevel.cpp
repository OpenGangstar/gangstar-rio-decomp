// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
void *CustomAlloc(unsigned int size, const char *file, int line, int tag);

inline void *operator new(unsigned int size, const char *file, int line, int tag)
{
    return CustomAlloc(size, file, line, tag);
}

// Partial layout; the size is 0x80 bytes.
class WantedLevelManager {
public:
    static WantedLevelManager *getInstance()
    {
        if (!sWlm)
            sWlm = new ("../../sources/Game/AI/WantedLevelManager.h", 133, 1) WantedLevelManager();
        return sWlm;
    }
    int getWantedLevel() const { return wantedLevel; }
    void forceWantedLevel(int level);

private:
    WantedLevelManager();

    static WantedLevelManager *sWlm;

    int unknown_00;
    int wantedLevel;
    int unknown_08[30];
};

// Debug command: lowers the wanted level by one star.
void decreaseWantedLevel(bool)
{
    const int level = WantedLevelManager::getInstance()->getWantedLevel() - 1;
    if (level >= 0)
        WantedLevelManager::getInstance()->forceWantedLevel(level);
}
