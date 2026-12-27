// FLAGS: -fno-strict-aliasing -fsigned-char
namespace gameswf {

struct ASValue {
    ASValue(bool value) : type(1), flags(0), boolean(value) {}
    ~ASValue() { dropRefs(); }
    ASValue &operator=(const ASValue &other);
    void dropRefs();

    unsigned char type;
    unsigned char flags;
    bool boolean __attribute__((aligned(4)));
    unsigned char unknown_05[7];
};

struct FunctionCall {
    ASValue *result;
};

}

class CinematicLayout {
public:
    bool GetShowSkipButton();
};

class MenuMgr {
public:
    static MenuMgr *getInstance();

    unsigned char unknown_00[8];
    CinematicLayout *cinematicLayout;
};

void NativeShowSkipButton(const gameswf::FunctionCall &call)
{
    *call.result = gameswf::ASValue(MenuMgr::getInstance()->cinematicLayout->GetShowSkipButton());
}
