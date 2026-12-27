// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// The structure follows NewApp in gangstar-mv-decomp src/game/app/Application.cpp; Rio has other options.

extern "C" int atoi(const char *text);

void *CustomAlloc(unsigned int size, const char *file, int line, int flags);

inline void *operator new(unsigned int size, const char *file, int line)
{
    return CustomAlloc(size, file, line, 1);
}

namespace glf {
int Stricmp(const char *left, const char *right);
}

namespace std {
template <class T> struct char_traits;

// Partial: only the assignment that the options need.
template <class T, class Traits, class Allocator> class basic_string {
public:
    basic_string &operator=(const T *text);

private:
    T *text;
};
}

template <class T> class GameAllocator;
typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

class Application {
public:
    Application();

private:
    unsigned char unknown_00000[0x17d64];
};

// A screen size that no option has set yet.
static const int kScreenSizeNotSet = 0x12345678;

extern bool gTrackMem;
extern bool gTrackWastedMem;
extern bool gMuteSound;
extern bool gUseZip;
extern bool gUseRotatedScreen;
extern bool gUseDesignData;
extern bool gUseTexStreaming;
extern bool gHideCursor;
extern bool gDeleteSave;
extern int gInitialScreenWidth;
extern int gInitialScreenHeight;
extern GameString gForcedPhoneProfile;
extern GameString gSwfFile;
extern const char *gCityPartsFilename;
extern const char *gOverrideLang;

// Sets the screen size of a phone profile unless an option already gave one. Inferred helpers.
static inline void setDefaultWidth(int width)
{
    if (gInitialScreenWidth == kScreenSizeNotSet)
        gInitialScreenWidth = width;
}

static inline void setDefaultHeight(int height)
{
    if (gInitialScreenHeight == kScreenSizeNotSet)
        gInitialScreenHeight = height;
}

// Reads the "-option" switches of the command line and creates the application.
Application *NewApp(int argc, char **argv)
{
    bool trackMem = false;
    bool trackWastedMem = false;
    for (int i = 1; i < argc; ++i) {
        if (argv[i][0] != '-')
            continue;
        const char *option = argv[i] + 1;
        if (glf::Stricmp(option, "trackMem") == 0) {
            trackMem = true;
            gTrackMem = true;
        } else if (glf::Stricmp(option, "trackwaste") == 0 || glf::Stricmp(option, "trackwasted") == 0) {
            trackWastedMem = true;
            gTrackWastedMem = true;
        } else if (glf::Stricmp(option, "mute") == 0) {
            gMuteSound = true;
        } else if (glf::Stricmp(option, "useZip") == 0) {
            gUseZip = true;
        } else if (glf::Stricmp(option, "rotate") == 0) {
            gUseRotatedScreen = true;
        } else if (glf::Stricmp(option, "design") == 0) {
            gUseDesignData = true;
        } else if (glf::Stricmp(option, "notexstreaming") == 0) {
            gUseTexStreaming = false;
        } else if (glf::Stricmp(option, "iphone3gs") == 0) {
            gForcedPhoneProfile = "iphone3gs";
        } else if (glf::Stricmp(option, "iphone4") == 0) {
            gForcedPhoneProfile = "iphone4";
        } else if (glf::Stricmp(option, "ipad1") == 0 || glf::Stricmp(option, "ipad") == 0) {
            gForcedPhoneProfile = "ipad1";
        } else if (glf::Stricmp(option, "ipad3") == 0) {
            gForcedPhoneProfile = "ipad3";
            setDefaultWidth(2048);
            setDefaultHeight(1536);
        } else if (glf::Stricmp(option, "ipad2") == 0) {
            gForcedPhoneProfile = "ipad2";
            setDefaultWidth(1024);
            setDefaultHeight(768);
        } else if (glf::Stricmp(option, "zeus") == 0) {
            gForcedPhoneProfile = "zeus";
            setDefaultWidth(854);
            setDefaultHeight(480);
        } else if (glf::Stricmp(option, "lgsu660") == 0) {
            gForcedPhoneProfile = "lgsu660";
            setDefaultWidth(800);
            setDefaultHeight(480);
        } else if (glf::Stricmp(option, "swfFile") == 0) {
            if (i + 1 < argc && argv[i + 1][0] != '-')
                gSwfFile = argv[i + 1];
        } else if (glf::Stricmp(option, "loadCityParts") == 0) {
            if (i + 1 < argc && argv[i + 1][0] != '-')
                gCityPartsFilename = argv[i + 1];
        } else if (glf::Stricmp(option, "lang") == 0) {
            if (i + 1 < argc && argv[i + 1][0] != '-')
                gOverrideLang = argv[i + 1];
        } else if (glf::Stricmp(option, "width") == 0) {
            if (i + 1 < argc && argv[i + 1][0] != '-')
                gInitialScreenWidth = atoi(argv[i + 1]);
        } else if (glf::Stricmp(option, "height") == 0) {
            if (i + 1 < argc && argv[i + 1][0] != '-')
                gInitialScreenHeight = atoi(argv[i + 1]);
        } else if (glf::Stricmp(option, "hideCursor") == 0) {
            gHideCursor = true;
        } else if (glf::Stricmp(option, "deletesave") == 0) {
            gDeleteSave = true;
        }
    }
    if (!trackMem)
        gTrackMem = false;
    if (!trackWastedMem)
        gTrackWastedMem = false;
    return new ("e:\\HRP\\GangstarRio\\project_vs2008/../sources_spec/Core/Application.cpp", 5492) Application;
}
