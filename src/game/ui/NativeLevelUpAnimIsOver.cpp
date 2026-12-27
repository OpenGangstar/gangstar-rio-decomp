namespace gameswf {
struct FunctionCall;
}

class MenuMgr {
public:
    static MenuMgr *getInstance();

    unsigned char unknown_00[0xe1];
    bool levelUpAnimIsOver;
};

void NativeLevelUpAnimIsOver(const gameswf::FunctionCall &)
{
    MenuMgr::getInstance()->levelUpAnimIsOver = true;
}
