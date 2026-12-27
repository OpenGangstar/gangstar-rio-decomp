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

class StringManager {
public:
    static bool isKorean(int language);
};

// Partial layout.
struct Settings {
    unsigned char unknown_00[0x1c];
    int language;
};

class Application {
public:
    static Application *s_application;

    unsigned char unknown_00000[0x17ae8];
    Settings *settings;
};

void NativeGetShowKoreanRating(const gameswf::FunctionCall &call)
{
    *call.result = gameswf::ASValue(StringManager::isKorean(Application::s_application->settings->language));
}
