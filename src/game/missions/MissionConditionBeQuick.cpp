// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Adapted from gangstar-wch-decomp src/game/missions/MissionConditionBeQuick.cpp.
// Rio stores the script that sets the failure text and shows the time through
// InGameTextLayout.

void operator delete(void *memory);

class GS3DStuff {
public:
    static bool isInGame();
};

class InGameTextLayout {
public:
    void setTimer(bool visible, int minutes, int seconds, int hundredths);
};

class MenuMgr {
public:
    static MenuMgr *getInstance();

    static void setTimer(bool visible, int minutes, int seconds, int hundredths)
    {
        if (getInstance()->textLayout)
            getInstance()->textLayout->setTimer(visible, minutes, seconds, hundredths);
    }

    int unknown_00;
    InGameTextLayout *textLayout;
};

class ScriptManager {
public:
    static void setFailureScriptID(int script);
};

class IMissionCondition {
public:
    virtual ~IMissionCondition() {}
    virtual bool evaluate(int elapsed) = 0;
    virtual void draw() = 0;
    virtual int cause() const;
};

class MissionConditionBeQuick : public IMissionCondition {
public:
    MissionConditionBeQuick(int duration, int failureScript);
    virtual ~MissionConditionBeQuick();
    virtual bool evaluate(int elapsed);
    virtual void draw();
    virtual int cause() const;

private:
    int duration;  // milliseconds left
    int failureScript;
};

MissionConditionBeQuick::MissionConditionBeQuick(int duration, int failureScript)
    : duration(duration), failureScript(failureScript)
{
}

MissionConditionBeQuick::~MissionConditionBeQuick()
{
    MenuMgr::setTimer(false, 0, 0, 0);
}

bool MissionConditionBeQuick::evaluate(int elapsed)
{
    if (duration > 0) {
        if (GS3DStuff::isInGame()) {
            if (MenuMgr::getInstance()->textLayout)
                MenuMgr::getInstance()->textLayout->setTimer(true, duration / 60000, duration / 1000 % 60,
                                                             duration % 1000 / 10);
            duration -= elapsed;
        } else {
            MenuMgr::setTimer(false, 0, 0, 0);
        }
        return true;
    }
    MenuMgr::setTimer(false, 0, 0, 0);
    ScriptManager::setFailureScriptID(failureScript);
    return false;
}

void MissionConditionBeQuick::draw() {}

// Text identifier of the failure reason.
int MissionConditionBeQuick::cause() const
{
    return 12806;
}
