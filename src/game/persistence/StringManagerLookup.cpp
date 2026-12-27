// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector --param large-unit-insns=0 --param inline-unit-growth=20
// The constructor of StringManager and its searches by name, apart from StringManager.cpp
// because they need the complete library containers. Retail reached the growth limit of its larger
// file between the two string comparisons of getStringId; the two parameters set that limit here.
#define GAME_INLINE_STRING_COMPARE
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
    static int Str2Lang(const char *name);
    int findString(unsigned int sheet, const char *name) const;
    int getStringId(const char *table, const char *name) const;

private:
    std::vector<GameString> packNames; // +0x04
    std::vector<Sheet> sheets;         // +0x10
    int currentPack;                   // +0x1c
};

StringManager::StringManager()
    : currentPack(-1)
{
    init();
}

// Gives the number of a language pack. The loop tests only that there are packs, so the name must be one
// of them.
int StringManager::Str2Lang(const char *name)
{
    const StringManager *manager = Application::GetInstance()->getStringManager();
    for (unsigned int pack = 0; manager->packNames.size() != 0; ++pack) {
        if (manager->packNames[pack] == name)
            return pack;
    }
    return 0;
}

// Gives the identifier of a string of a sheet, or -1. An identifier holds the sheet in bits 12
// to 15 and the string in bits 0 to 11.
inline int StringManager::findString(unsigned int sheet, const char *name) const
{
    if (sheet < sheets.size()) {
        const Sheet &found = sheets[sheet];
        int index = -1;
        for (unsigned int i = 0; i < found.strings.size(); ++i) {
            if (found.strings[i].name.compare(name) == 0) {
                index = i;
                break;
            }
        }
        if (index != -1)
            return ((sheet & 15) << 12) + (index & 0xfff);
    }
    return -1;
}

// The last sheet with the name of the table is used.
int StringManager::getStringId(const char *table, const char *name) const
{
    unsigned int sheet = -1;
    for (unsigned int i = 0; i < sheets.size(); ++i) {
        if (sheets[i].name == table)
            sheet = i;
    }
    return findString(sheet, name);
}
