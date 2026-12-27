// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
// StringManager::GetLanguagePackId, apart from StringManager.cpp because it calls the string comparison.
#include "../core/LibraryContainers.h"

namespace std {
template <class T> class allocator {
public:
    template <class U> struct rebind { typedef allocator<U> other; };
    allocator() throw() {}
    allocator(const allocator &) throw() {}
    template <class U> allocator(const allocator<U> &) throw() {}
    ~allocator() throw() {}
};
}

template <class Char> struct ci_traits;

typedef String GameString;
typedef std::basic_string<char, ci_traits<char>, std::allocator<char> > CaseInsensitiveString;

class Preferences {
public:
    Preferences();
    ~Preferences();
    static const char *GetDefaultFilename();
    bool Exist(const char *path);

private:
    int unknown_00[2];
};

class StringManager;

class Application {
public:
    static Application *GetInstance() { return s_application; }
    StringManager *getStringManager() const { return stringManager; }

private:
    static Application *s_application;

    char unknown_00000[0x17ae8];
    StringManager *stringManager; // +0x17ae8
};

class StringManager {
public:
    struct String {
        GameString name;
        CaseInsensitiveString text;
    };

    struct Sheet {
        bool isLoaded;
        GameString name;
        std::vector<String> strings;
    };

    StringManager();
    virtual ~StringManager();
    bool init();
    static int GetLanguagePackId(const GameString &language, bool useCurrent);
    static void showLanguageSelectionScreen(bool show);

private:
    std::vector<GameString> packNames; // +0x04
    std::vector<Sheet> sheets;         // +0x10
    int currentPack;                   // +0x1c
};

// Maps a language code to its pack. An unknown code gives the current pack, or English after asking for
// the language selection when no preferences are stored yet.
int StringManager::GetLanguagePackId(const GameString &language, bool useCurrent)
{
    if (language.compare("en") == 0)
        return 0;
    if (language.compare("fr") == 0)
        return 1;
    if (language.compare("es") == 0 || language.compare("sp") == 0)
        return 3;
    if (language.compare("de") == 0)
        return 2;
    if (language.compare("it") == 0)
        return 4;
    if (language.compare("ja") == 0)
        return 5;
    if (language.compare("zh") == 0 || language.compare("zh-Hans") == 0 || language.compare("zh-Hant") == 0)
        return 7;
    if (language.compare("ko") == 0)
        return 6;
    if (language.compare("po") == 0 || language.compare("pt_PT") == 0 || language.compare("pt") == 0)
        return 8;
    if (language.compare("ru") == 0)
        return 9;
    if (useCurrent)
        return Application::GetInstance()->getStringManager()->currentPack;
    Preferences preferences;
    bool isFirstStart = false;
    if (!preferences.Exist(Preferences::GetDefaultFilename()))
        isFirstStart = true;
    if (isFirstStart)
        showLanguageSelectionScreen(true);
    return 0;
}
