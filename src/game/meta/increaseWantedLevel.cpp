// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param large-unit-insns=0 --param inline-unit-growth=25
// The limits stand for the large retail source file: only the first call is inlined.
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
    void setWantedLevel(int level);

private:
    WantedLevelManager();

    static WantedLevelManager *sWlm;

    int unknown_00;
    int wantedLevel;
    int unknown_08[30];
};

// Debug command: raises the wanted level by one star, up to five.
void increaseWantedLevel(bool)
{
    const int level = WantedLevelManager::getInstance()->getWantedLevel() + 1;
    if (level <= 5)
        WantedLevelManager::getInstance()->setWantedLevel(level);
}
