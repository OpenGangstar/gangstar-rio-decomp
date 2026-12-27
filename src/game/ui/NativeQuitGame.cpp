namespace gameswf {
struct FunctionCall;
}

class MenuMgr {
public:
    static MenuMgr *getInstance();

    unsigned char unknown_00[188];
    bool m_quitRequested; // name inferred from this caller
    int unknown_c0;
};

void NativeQuitGame(const gameswf::FunctionCall &)
{
    MenuMgr *menus = MenuMgr::getInstance();
    menus->m_quitRequested = true;
    menus->unknown_c0 = 2;
}
