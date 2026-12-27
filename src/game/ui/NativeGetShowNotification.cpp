// FLAGS: -fno-strict-aliasing -fsigned-char
namespace gameswf {

// Partial layout of a 12-byte script value.
class ASValue {
public:
    ASValue(bool boolean) : type(1), flags(0), value(boolean) {}
    ~ASValue() { dropRefs(); }
    ASValue &operator=(const ASValue &other);
    void dropRefs();

private:
    unsigned char type;
    unsigned char flags;
    union {
        bool value;
        int unknown_04[2];
    };
};

struct FunctionCall {
    ASValue *result;
};

}

class MenuMgr {
public:
    static MenuMgr *getInstance();

    unsigned char unknown_00[0xcc];
    bool show_notification;
};

void NativeGetShowNotification(const gameswf::FunctionCall &call)
{
    *call.result = gameswf::ASValue(MenuMgr::getInstance()->show_notification);
}
