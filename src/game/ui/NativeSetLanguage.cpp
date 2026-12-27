// FLAGS: -O3 -fno-strict-aliasing -fsigned-char

extern "C" {
typedef struct FILE FILE;
FILE *fopen(const char *path, const char *mode);
unsigned int fwrite(const void *data, unsigned int size, unsigned int count, FILE *file);
int fclose(FILE *file);
int __android_log_print(int priority, const char *tag, const char *format, ...);
}

namespace gameswf {

struct PlayerContext;

void clearFonts(PlayerContext *context);
void clearGlyphTextureCaches(PlayerContext *context);

class ASValue;
class ASObject;

class ASValue {
public:
    ASValue(bool value) : type(1), flags(0) { data.boolean = value; }
    ASValue(double value) : type(2), flags(0) { data.number = value; }
    ASValue(const char *text) : type(0), flags(0) { setString(text); }
    ~ASValue() { dropRefs(); }

    ASValue &operator=(const ASValue &other);
    void setString(const char *text);
    double toNumber() const;
    void dropRefs();
    ASObject *toObject() const { return type == 5 ? data.object : 0; }

private:
    signed char type;
    unsigned char flags;
    union {
        bool boolean;
        double number;
        ASObject *object;
    } __attribute__((packed, aligned(4))) data;
};

// Only the value stack is known here.
struct ASEnvironment {
    ASValue *values;
};

struct FunctionCall {
    const ASValue &arg(int index) const { return environment->values[firstArgument - index]; }

    ASValue *result;
    int unknown_04;
    int unknown_08;
    ASEnvironment *environment;
    int argumentCount;  // unverified
    int firstArgument;
};

}

namespace glf {
void AndroidgetLangIngame(int language);
}

namespace vox {
class EmitterHandle {
public:
    EmitterHandle();
    ~EmitterHandle();
    EmitterHandle &operator=(const EmitterHandle &other);

private:
    long long unknown_00[5];
};
}

class SoundManager {
public:
    static SoundManager *getInstance();
    bool isSoundPlaying(vox::EmitterHandle &emitter);
    void stop(vox::EmitterHandle &emitter, float fadeOut);
    vox::EmitterHandle playInterfaceSound(const char *name);  // unnamed in retail
};

class StringManager {
public:
    void loadPack(unsigned int language);
    void switchPack(unsigned int language);
    static bool isAsian(int language);
    static void showLanguageSelectionScreen(bool show);

    unsigned char unknown_00[28];
    int language;
};

class MenuMgr {
public:
    static MenuMgr *getInstance();
    void asianFontEnable();
    void preloadGlyphs(bool unknown);
};

class Preferences {
public:
    Preferences();
    virtual ~Preferences();
    static const char *GetDefaultFilename();
    void SampleAndSave(const char *path);

private:
    unsigned char unknown_04[4];
};

class Application {
public:
    static Application *s_application;

    unsigned char unknown_00000[97000];
    StringManager *stringManager;
};

void NativeSetLanguage(const gameswf::FunctionCall &call)
{
    StringManager *strings = Application::s_application->stringManager;
    const int previous = strings->language;
    const int language = static_cast<int>(call.arg(0).toNumber());
    const char *code;
    FILE *file = fopen("LanguageGame.txt", "w");
    switch (language) {
    case 0:
        code = "en";
        break;
    case 1:
        code = "fr";
        break;
    case 2:
        code = "de";
        break;
    case 3:
        code = "es";
        break;
    case 4:
        code = "it";
        break;
    case 5:
        code = "ja";
        break;
    case 6:
        code = "ko";
        break;
    case 7:
        code = "zh";
        break;
    case 8:
        code = "pt";
        break;
    case 9:
        code = "ru";
        break;
    default:
        code = "en";
        break;
    }
    __android_log_print(4, "NMH", "TINH NativeSetLanguage ID = %d", language);
    __android_log_print(4, "NMH", "TINH NativeSetLanguage = %s", code);
    fwrite(code, 1, 2, file);
    fclose(file);

    glf::AndroidgetLangIngame(static_cast<int>(call.arg(0).toNumber()));
    strings->loadPack(static_cast<int>(call.arg(0).toNumber()));
    strings->switchPack(static_cast<int>(call.arg(0).toNumber()));
    gameswf::clearFonts(0);
    gameswf::clearGlyphTextureCaches(0);
    if (StringManager::isAsian(static_cast<int>(call.arg(0).toNumber())) && !StringManager::isAsian(previous)) {
        MenuMgr::getInstance()->asianFontEnable();
        MenuMgr::getInstance()->preloadGlyphs(true);
    } else {
        MenuMgr::getInstance()->asianFontEnable();
    }

    static vox::EmitterHandle s_emitter;
    if (SoundManager::getInstance()->isSoundPlaying(s_emitter))
        SoundManager::getInstance()->stop(s_emitter, 0.0f);
    s_emitter = SoundManager::getInstance()->playInterfaceSound("sfx_menu_language");

    Preferences preferences;
    preferences.SampleAndSave(Preferences::GetDefaultFilename());
    StringManager::showLanguageSelectionScreen(false);
}
