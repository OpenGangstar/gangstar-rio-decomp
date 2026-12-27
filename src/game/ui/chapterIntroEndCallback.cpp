// FLAGS: -fno-strict-aliasing -fsigned-char
namespace gameswf {
struct FunctionCall;
}

class MenuMgr {
public:
    static MenuMgr *getInstance();

    unsigned char unknown_00[0x70];
    bool chapter_intro_ended;
};

void chapterIntroEndCallback(const gameswf::FunctionCall &)
{
    MenuMgr::getInstance()->chapter_intro_ended = true;
}
