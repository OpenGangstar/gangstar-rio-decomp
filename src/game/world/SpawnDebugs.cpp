// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
typedef __SIZE_TYPE__ size_t;

void *CustomAlloc(size_t size, const char *file, int line, int hint);
void operator delete(void *memory);

inline void *operator new(size_t size, const char *file, int line, int hint)
{
    return CustomAlloc(size, file, line, hint);
}

namespace glf {
namespace debugger {
class Tweakable {
public:
    virtual ~Tweakable();
    void SendValues();

private:
    int unknown_04[31];
};
}
}

namespace glitch {
class IDevice;

namespace video {
struct SColor {
    unsigned int color;
};
}

namespace debugger {
class CTweakable : public glf::debugger::Tweakable {
public:
    virtual ~CTweakable() {}
    virtual const char *GetInstanceName() const;

    void registerVariable(const char *name, float &value);
    void registerVariable(const char *name, int &value);
    void registerVariable(const char *name, bool &value);
    void registerVariable(const char *name, video::SColor &value);
};
}
}

// The names of the values follow the debug menu.
struct SpawnTypeParameters { // the name is inferred
    glitch::video::SColor color;
    bool useDrivingOffset;
    int unknown_08;
    int innerDistanceToCamera;
    int unknown_10;
    int outerDistanceToCamera;
};

struct SpawnInfo {
    int unknown_00[2];
    SpawnTypeParameters *parameters;
    float innerRadius;
    float outerRadius;
    int unknown_14[8];
};

extern SpawnInfo gSpawnInfos[];

class SpawnDebugs : public glitch::debugger::CTweakable {
public:
    SpawnDebugs(glitch::IDevice *device);
    // Stand-in for users elsewhere in the retail file: without used GCC does not emit this function.
    __attribute__((used)) virtual ~SpawnDebugs() {}

    static SpawnDebugs *Create(glitch::IDevice *device);
    void activateSpawnType(int type);
    virtual void onSetValue();

private:
    int activeType;
    int unknown_84[4];
};

SpawnDebugs *SpawnDebugs::Create(glitch::IDevice *device)
{
    return new ("e:\\HRP\\GangstarRio\\project_vs2008/../sources/Core/tweak.cpp", 586, 1) SpawnDebugs(device);
}

inline SpawnInfo &getSpawnInfo(int type)
{
    switch (type) {
    case 0:
        // Indexing with type instead of 0 merges this case with the default
        // case only after branch probabilities are set, as in retail: the
        // default code then comes first.
        return gSpawnInfos[type];
    case 1:
        return gSpawnInfos[1];
    case 2:
        return gSpawnInfos[2];
    case 3:
        return gSpawnInfos[3];
    case 4:
        return gSpawnInfos[4];
    case 5:
        return gSpawnInfos[5];
    default:
        return gSpawnInfos[0];
    }
}

void SpawnDebugs::activateSpawnType(int type)
{
    activeType = type;
    SpawnInfo &info = getSpawnInfo(type);
    registerVariable("innerRadius", info.innerRadius);
    registerVariable("outerRadius", info.outerRadius);
    SpawnTypeParameters &parameters = *info.parameters;
    registerVariable("color", parameters.color);
    registerVariable("useDrivingOffset", parameters.useDrivingOffset);
    registerVariable("innerDistanceToCamera", parameters.innerDistanceToCamera);
    registerVariable("outerDistanceToCamera", parameters.outerDistanceToCamera);
    SendValues();
}
