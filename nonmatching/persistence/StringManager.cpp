// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
// Unfinished parts of src/game/persistence/StringManager.cpp, which holds the declarations.
#include "../../src/game/persistence/StringManager.cpp"

// StringManager::GetLanguagePackId at 0x523ff4: same size, one instruction differs.
// Retail passes mov r0, #1 to showLanguageSelectionScreen, GCC uses add r0, r0, #1. The
// switch keeps the call in line; an if moves it behind the function.
// Maps a language code to its pack. An unknown code gives the current pack, or English
// after asking for the language selection when no preferences are stored yet.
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
    switch (preferences.Exist(Preferences::GetDefaultFilename())) {
    case false:
        showLanguageSelectionScreen(true);
        break;
    default:
        break;
    }
    return 0;
}

// StringManager::Str2Lang at 0x522370: 132 bytes, retail 140. All instructions agree,
// but retail repeats the last two (mov r0, r5 and the pop) for an empty pack list.
// The search has no end: the name must be one of the packs.
int StringManager::Str2Lang(const char *name)
{
    const StringManager *manager = Application::GetInstance()->getStringManager();
    if (manager->packNames.size() == 0)
        return 0;
    int pack = 0;
    while (!(manager->packNames[pack] == name))
        ++pack;
    return pack;
}

// StringManager::StringManager at 0x521f8c (C2) and 0x521fe4 (C1): 4 of 22 words
// differ. Retail stores to +0x18 and +0x04 after computing -1 and the vtable address,
// GCC before.
StringManager::StringManager()
    : currentPack(-1)
{
    init();
}

// StringManager::getStringId at 0x523664: same size, 22 of 69 words differ in the
// choice of registers (r8 to fp) for the sheet index, the sheets and the argument.
// An identifier holds the sheet in bits 12 to 15 and the string in bits 0 to 11.
int StringManager::getStringId(const char *table, const char *name) const
{
    unsigned int sheet = -1;
    for (unsigned int i = 0; i < sheets.size(); ++i) {
        if (sheets[i].name == table)
            sheet = i;
    }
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

// StringManager::loadPackSheet at 0x523794: 1528 bytes, retail 1532.
// Reads one sheet of a language pack: a string count, then length-prefixed strings.
// The escapes \\0 and \\1 open and close a font tag, a space before ?, ! or ; becomes a
// non-breaking one, and | stands for the automatic line feed.
int StringManager::loadPackSheet(unsigned int pack, unsigned int sheet)
{
    static const char *const fontOpen = "<font color=\"#FFFF33\">";
    static const char *const fontClose = "</font>";
    static const char *const nbsp = "&nbsp;";
    static const char *const needles = "\\?!;|";

    char path[256];
    glf::Sprintf_s(path, "./%s.%s", sheets[sheet].name.c_str(), packNames[pack].c_str());
    ResStream file(path, 1);
    if (!file.isOpen)
        return 0;

    DataStream stream(file, DataStream::ENDIAN_0);
    unsigned short length;
    stream.Read(&length, sizeof(length));
    const unsigned int count = length;
    Sheet &target = sheets[sheet];
    for (unsigned int i = 0; i < count; ++i) {
        String &string = target.strings[i];
        char source[1024];
        char destination[2048];
        source[0] = 0;
        destination[0] = 0;
        stream.Read(&length, sizeof(length));
        stream.Read(source, length);
        source[length] = 0;
        char *last = source;
        int size = 0;
        char *found = strchrs(last, needles);
        while (found) {
            const int copied = found - last;
            memcpy(destination + size, last, copied);
            size += copied;
            destination[size] = 0;
            switch (*found) {
            case '\\':
                ++found;
                switch (*found) {
                case '0':
                    memcpy(destination + size, fontOpen, strlen(fontOpen));
                    size += strlen(fontOpen);
                    break;
                case '1':
                    memcpy(destination + size, fontClose, strlen(fontClose));
                    size += strlen(fontClose);
                    break;
                case '\\':
                    destination[size++] = *found;
                    break;
                }
                break;
            case '?':
            case '!':
            case ';':
                if (size != 0 && destination[size - 1] == ' ') {
                    memcpy(destination + size - 1, nbsp, strlen(nbsp));
                    size += strlen(nbsp) - 1;
                }
                destination[size++] = *found;
                break;
            case '|':
                destination[size++] = MenuMgr::GetAutoLineFeed();
                break;
            }
            last = ++found;
            found = strchrs(last, needles);
        }
        destination[size] = 0;
        strcat(destination + size, last);
        if (pack == 1)
            removeAccent(destination);
        string.text = destination;
    }
    sheets[sheet].isLoaded = true;
    return 1;
}

// StringManager::unloadPackSheet at 0x523eb4: the text below gives the retail bytes
// only while loadPackSheet is compiled in the same file, because GCC then inlines the
// string functions in another order. Alone it has 288 bytes, retail 308. Move both
// together.
void StringManager::unloadPackSheet(unsigned int pack, unsigned int sheet)
{
    if (isPackSheetLoaded(pack, sheet)) {
        for (unsigned int i = 0; i < sheets[sheet].strings.size(); ++i) {
            CaseInsensitiveString &text = sheets[sheet].strings[i].text;
            if (!text.empty())
                text.clear();
        }
        sheets[sheet].isLoaded = false;
    }
}
