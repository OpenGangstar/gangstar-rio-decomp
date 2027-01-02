// FLAGS: -O3 -fstack-protector -fno-strict-aliasing -fsigned-char --param large-unit-insns=100 --param inline-unit-growth=49
// Chooses the performance profile of the phone and loads the profiles. The functions share a file
// as in retail: the two limits stand for the inlining budget of the retail unit. GCC emits the
// destructor of PerfProfile from here.
#define GAME_INLINE_STRING_RELEASE
#define GAME_STRING_COMPARE_BODY
#define GAME_VECTOR_FILL
#define GAME_VECTOR_FILL_INLINE
#define GAME_PERF_PROFILE_COPY_CALLED
#include "StructsPerfProfile.h"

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

// The local copy of basic_string::find_first_of() at 0x41ba48 with the start position folded in. The
// name is inferred.
int findFirstOf(const String &text, const char *part);

extern std::vector<Structs::PerfProfile> gPerfProfiles;
extern Structs::PerfProfile *gPhonePerf;
extern int mWidth;
extern int mHeight;
extern bool gIsSamSungS4;
extern bool gIsSamSungS4i9500;
extern bool gIsSamSungS4i9505;

void ChoosePerfProfile(int)
{
    int height;
    int width = Application::GetViewportWidth();
    height = Application::GetViewportHeight();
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
    if (model.compare("gt-i9500") == 0 || model.compare("gt-i9505") == 0
        || (findFirstOf(gpu, "Adreno") != -1 && findFirstOf(gpu, "320") != -1 && strcmp(manufacturer, "samsung") == 0
            && height == 1080 && width == 1920)
        || (findFirstOf(gpu, "PowerVR") != -1 && findFirstOf(gpu, "544MP") != -1 && strcmp(manufacturer, "samsung") == 0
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

    if (model.compare("gt-i9500") == 0
        || (findFirstOf(gpu, "PowerVR") != -1 && findFirstOf(gpu, "544MP") != -1 && strcmp(manufacturer, "samsung") == 0
            && height == 1080 && width == 1920)) {
        gIsSamSungS4i9500 = true;
        for (int i = 0; i < gPhonePerf->lodOverrides.size(); ++i)
            for (int j = 0; j < gPhonePerf->lodOverrides[i].unknown_10.size(); ++j)
                if (gPhonePerf->lodOverrides[i].unknown_10[j] != 0.0f)
                    gPhonePerf->lodOverrides[i].unknown_10[j] += 20.0f;
    } else if (model.compare("gt-i9505") == 0
        || (findFirstOf(gpu, "Adreno") != -1 && findFirstOf(gpu, "320") != -1 && strcmp(manufacturer, "samsung") == 0
            && height == 1080 && width == 1920)) {
        gIsSamSungS4i9505 = true;
        gPhonePerf->farPlaneHighResDist = 15000;
        for (int i = 0; i < gPhonePerf->lodOverrides.size(); ++i)
            for (int j = 0; j < gPhonePerf->lodOverrides[i].unknown_10.size(); ++j)
                if (gPhonePerf->lodOverrides[i].unknown_10[j] != 0.0f)
                    gPhonePerf->lodOverrides[i].unknown_10[j] += 20.0f;
    }
    if ((width > 720 && gPhonePerf->name == "DefaultProfile") || strstr(AndroidGetDeviceModel(), "redhookbay")
        || strstr(AndroidGetDeviceModel(), "byt_t_ffrd10") || strstr(AndroidGetDeviceModel(), "k00e")
        || strstr(AndroidGetDeviceModel(), "gt-p5210"))
        gPhonePerf->unknown_70 = 1.0f;
    customProfileForSpecialDevices();
}

// Retail inlines the only call, after the loops of the function itself, and keeps no copy here.
// Stand-in for instances elsewhere in the retail code: without it LoadPerfProfiles has 2460 bytes in place of 2508.
extern template void std::vector<Structs::PerfProfile>::_M_fill_insert(iterator position, size_t count,
                                                                       const Structs::PerfProfile &value);

bool LoadPerfProfiles(const char *filename)
{
    ResStream file(filename, 1);
    if (!file.isOpen)
        return file.isOpen;
    DataStream stream(file, DataStream::LittleEndian);
    gPerfProfiles.resize(stream.ReadInt());
    for (size_t i = 0; i < gPerfProfiles.size(); ++i) {
        stream.ReadInt();
        gPerfProfiles[i].Read(stream);
        if (gPerfProfiles[i].usePostEffects && !gPerfProfiles[i].useRenderTarget) {
            gPerfProfiles[i].usePostEffects = false;
            glf::Console::Println("Performance Profile %d invalid: cannot have post effects without render target, post effects set to false\n", i);
        }
        gPerfProfiles[i].farPlaneDistance = gPerfProfiles[i].farPlaneHighResDist + 2000;
        gPerfProfiles[i].fogEndDistance = gPerfProfiles[i].farPlaneHighResDist + 6000;
    }
    return true;
}

