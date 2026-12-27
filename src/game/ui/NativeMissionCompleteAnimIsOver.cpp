namespace gameswf { struct FunctionCall; }

class MenuMgr {
public:
    static MenuMgr *getInstance();

    unsigned char unknown_00[222];
    bool missionCompleteAnimPlaying;  // name inferred
    bool missionCompleteAnimOver;     // name inferred
};

void NativeMissionCompleteAnimIsOver(const gameswf::FunctionCall &)
{
    if (MenuMgr::getInstance()->missionCompleteAnimPlaying)
        MenuMgr::getInstance()->missionCompleteAnimOver = true;
}
