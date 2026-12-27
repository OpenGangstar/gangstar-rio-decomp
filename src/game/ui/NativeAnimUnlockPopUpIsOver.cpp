namespace gameswf {
class FunctionCall;
}

class MenuMgr {
public:
    static MenuMgr *getInstance();

    unsigned char unknown_00[224];
    bool unlockPopUpIsOver;
};

void NativeAnimUnlockPopUpIsOver(const gameswf::FunctionCall &)
{
    MenuMgr::getInstance()->unlockPopUpIsOver = true;
}
