// FLAGS: -O3 -fstack-protector -fno-strict-aliasing -fsigned-char --param large-unit-insns=100 --param inline-unit-growth=36
// The performance profiles of the phone models. No function matches yet:
// - PerfProfile::PerfProfile(const PerfProfile&): 4 of 333 words differ from +0x138, all of them
//   stack offsets of the empty allocator temporaries. Retail numbers them in source order; here
//   GCC inlines the string copies of the two element loops after the others. When the vector of
//   ALodOverride is copied only here (operator= external), the offsets are right, but r7 and r8 are
//   exchanged and the two blocks that clone a string change places (86 words). Forcing single
//   levels of the copy inline and other inliner limits give one of the two results.
// - PerfProfile::operator= has 3392 bytes against 3412.
// - ChoosePerfProfile and LoadPerfProfiles (736 bytes against 2508) are smaller than in retail,
//   which inlines more of the string comparisons and of the vector growth.

#define GAME_INLINE_STRING_RELEASE
#define GAME_INLINE_STRING_GRAB
#define GAME_INLINE_STRING_ASSIGN
#define GAME_INLINE_STRING_COMPARE
#define GAME_VECTOR_COPY
#define GAME_VECTOR_FILL
#include "../../src/game/core/StructsPerfProfile.h"

namespace glf {

float AndroidGetMemoryInfo();

class Console {
public:
    static void Println(const char *format, ...);
};

}

class Application {
public:
    static int GetViewportWidth();
    static int GetViewportHeight();
};

extern "C" const unsigned char *glGetString(unsigned int name);
extern "C" int strcmp(const char *left, const char *right);
extern "C" char *strstr(const char *text, const char *part);

const char *AndroidGetDeviceModel();
const char *AndroidGetPhoneManufacturer();
bool has_GPU_Names(Structs::PerfProfile &profile);
bool has_Memory_Range(Structs::PerfProfile &profile);
bool has_ScreenWidth_Range(Structs::PerfProfile &profile);
bool has_ScreenHeight_Range(Structs::PerfProfile &profile);
bool has_Model_Names(Structs::PerfProfile &profile);
bool isExist(String &name, std::vector<String> &names);
bool isInRange(int value, std::vector<int> &range);
void detectSpecialDevices(String model, const char *manufacturer);
void chooseProfileForSpecialDevice(String &name);
void customProfileForSpecialDevices();

// The local copy of basic_string::find() at 0x41ba48 with the start position folded in. The name
// is inferred.
int findText(const String &text, const char *part);

extern std::vector<Structs::PerfProfile> gPerfProfiles;
extern Structs::PerfProfile *gPhonePerf;
extern int mWidth;
extern int mHeight;
extern bool gIsSamSungS4;
extern bool gIsSamSungS4i9500;
extern bool gIsSamSungS4i9505;

namespace std {

// Retail calls the shared copies.
template <>
vector<String>::vector(const vector &other);
template <>
vector<String> &vector<String>::operator=(const vector &other);
template <>
vector<int>::vector(const vector &other);
template <>
vector<int> &vector<int>::operator=(const vector &other);
template <>
vector<float> &vector<float>::operator=(const vector &other);

}

// Adds 20 to every distance that is in use.
static inline void extendLodDistances()
{
    for (size_t i = 0; i < gPhonePerf->lodOverrides.inlineSize(); ++i)
        for (size_t j = 0; j < gPhonePerf->lodOverrides[i].unknown_10.size(); ++j)
            if (gPhonePerf->lodOverrides[i].unknown_10[j] != 0.0f)
                gPhonePerf->lodOverrides[i].unknown_10[j] += 20.0f;
}

void ChoosePerfProfile(int)
{
    int width = Application::GetViewportWidth();
    int height = Application::GetViewportHeight();
    String profileName("");
    if (width < height) {
        const int swapped = width;
        width = height;
        height = swapped;
    }
    mWidth = width;
    mHeight = height;
    String gpu(reinterpret_cast<const char *>(glGetString(0x1f01)));
    const int memory = glf::AndroidGetMemoryInfo();
    String model(AndroidGetDeviceModel());
    if (strstr(AndroidGetDeviceModel(), "lg-f200s") && width == 800)
        model = "im-a760s";
    const char *manufacturer = AndroidGetPhoneManufacturer();
    if (model == "gt-i9500" || model == "gt-i9505"
        || (findText(gpu, "Adreno") != -1 && findText(gpu, "320") != -1 && strcmp(manufacturer, "samsung") == 0
            && height == 1080 && width == 1920)
        || (findText(gpu, "PowerVR") != -1 && findText(gpu, "544MP") != -1 && strcmp(manufacturer, "samsung") == 0
            && height == 1080 && width == 1920)) {
        gIsSamSungS4 = true;
        profileName = "A_TabletAUltra";
    }
    detectSpecialDevices(model, manufacturer);
    chooseProfileForSpecialDevice(profileName);

    const int count = gPerfProfiles.size();
    int defaultProfile = -1;
    for (int i = 0; i < count; ++i) {
        if (gPerfProfiles[i].name == "DefaultProfile") {
            gPhonePerf = &gPerfProfiles[i];
            defaultProfile = i;
            break;
        }
    }
    for (int i = 0; i < count; ++i) {
        if (i == defaultProfile)
            continue;
        Structs::PerfProfile &profile = gPerfProfiles[i];
        const bool isGpu = !has_GPU_Names(profile) || isExist(gpu, profile.gpuNames);
        const bool isMemory = !has_Memory_Range(profile) || isInRange(memory, profile.memoryRange);
        const bool isWidth = !has_ScreenWidth_Range(profile) || isInRange(width, profile.screenWidthRange);
        const bool isHeight = !has_ScreenHeight_Range(profile) || isInRange(height, profile.screenHeightRange);
        const bool isModel = !has_Model_Names(profile) || isExist(model, profile.modelNames);
        if (isGpu && isMemory && isWidth && isHeight && isModel) {
            *gPhonePerf = profile;
            break;
        }
    }
    for (int i = 0; i < count; ++i) {
        if (gPerfProfiles[i].name == profileName) {
            gPhonePerf = &gPerfProfiles[i];
            break;
        }
    }

    if (model == "gt-i9500"
        || (findText(gpu, "PowerVR") != -1 && findText(gpu, "544MP") != -1 && strcmp(manufacturer, "samsung") == 0
            && height == 1080 && width == 1920)) {
        gIsSamSungS4i9500 = true;
        extendLodDistances();
    } else if (model == "gt-i9505"
        || (findText(gpu, "Adreno") != -1 && findText(gpu, "320") != -1 && strcmp(manufacturer, "samsung") == 0
            && height == 1080 && width == 1920)) {
        gIsSamSungS4i9505 = true;
        gPhonePerf->farPlaneHighResDist = 15000;
        extendLodDistances();
    }
    if ((width > 720 && gPhonePerf->name == "DefaultProfile") || strstr(AndroidGetDeviceModel(), "redhookbay")
        || strstr(AndroidGetDeviceModel(), "byt_t_ffrd10") || strstr(AndroidGetDeviceModel(), "k00e")
        || strstr(AndroidGetDeviceModel(), "gt-p5210"))
        gPhonePerf->unknown_70 = 1.0f;
    customProfileForSpecialDevices();
}

bool LoadPerfProfiles(const char *filename)
{
    ResStream file(filename, 1);
    if (!file.isOpen)
        return false;
    DataStream stream(file, DataStream::LittleEndian);
    gPerfProfiles.resize(stream.ReadInt());
    for (size_t i = 0; i < gPerfProfiles.size(); ++i) {
        stream.ReadInt();
        Structs::PerfProfile &profile = gPerfProfiles[i];
        profile.Read(stream);
        if (profile.usePostEffects && !profile.useRenderTarget) {
            profile.usePostEffects = false;
            glf::Console::Println("Performance Profile %d invalid: cannot have post effects without render target, post effects set to false\n", i);
        }
        gPerfProfiles[i].farPlaneDistance = gPerfProfiles[i].farPlaneHighResDist + 2000;
        gPerfProfiles[i].fogEndDistance = gPerfProfiles[i].farPlaneHighResDist + 6000;
    }
    return true;
}

template void std::vector<Structs::PerfProfile>::_M_fill_insert(iterator position, size_t count, const Structs::PerfProfile &value);
