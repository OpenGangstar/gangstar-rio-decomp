// FLAGS: -fno-strict-aliasing

namespace gameswf {

class ASValue {
public:
    double toNumber() const;

private:
    unsigned char unknown_00[12];
};

struct FunctionCall {
    const ASValue &arg(int index) const { return (*stack)[firstArgument - index]; }

    ASValue *result;
    unsigned char unknown_04[8];
    ASValue **stack;
    int argumentCount;
    int firstArgument;
};

}

struct PerfProfile {
    unsigned char unknown_00[270];
    bool useRenderTarget; // Uncertain name.
    unsigned char unknown_10f[21];
};

struct PerfProfileList {
    unsigned int size() const { return end - begin; }

    PerfProfile *begin;
    PerfProfile *end;
};

namespace GS3DStuff {
void UpdateWaterShaders();
}

class Application {
public:
    void InitRenderTarget();

    static Application *s_application;
};

extern PerfProfileList gPerfProfiles;
extern PerfProfile *gPhonePerf;
extern void *g_colorTex;

extern bool g_updateVehicleMaterials;

void NativeApplyProfile(const gameswf::FunctionCall &call)
{
    int index = call.arg(0).toNumber();
    if ((unsigned int)index >= gPerfProfiles.size())
        return;
    gPhonePerf = &gPerfProfiles.begin[index];
    g_updateVehicleMaterials = true;
    if (gPhonePerf && gPhonePerf->useRenderTarget && !g_colorTex)
        Application::s_application->InitRenderTarget();
    GS3DStuff::UpdateWaterShaders();
}
