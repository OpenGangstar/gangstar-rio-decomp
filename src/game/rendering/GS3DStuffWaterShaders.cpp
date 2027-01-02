// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-unit-at-a-time -fstack-protector -finline-limit=300
// GS3DStuff::UpdateWaterShaders behind functions of four other files of its unit: GetMemMgr and the debug menus CameraDebugs,
// CubeMapTweaks and RoundRobinTweaks. The sources stand in the order of retail's addresses. Retail has the destructors of
// the three menus behind UpdateWaterShaders; here GCC emits them with their classes. The flags are the likely ones of
// retail, without a limit on the growth of the file.
//
// The neighbours are needed because of the order in which UpdateWaterShaders spills its literal addresses. It follows a
// hash of the numbers of the string literals and labels in the file: here the first literal is .LC46 and 190 labels stand
// before it. With .LC46 first, 189 to 194 labels give the match, 187, 188 and 195 to 202 do not. The set was found by a
// search for such a position, so it does not prove that retail's file had these numbers.
// Two things stand for the rest of the unit:
// - The destructor of the list of nodes is only declared; retail calls it.
// - The two explicit instances: other functions of retail use these copies. Without them the cold blocks of
//   UpdateWaterShaders have another order.
// The class views are partial; members named unknown_ and slots named slot_ have no confirmed use.
#include <stddef.h>

namespace std {
template <class T> struct char_traits;
template <class T> class allocator;

template <class Char, class Traits, class Alloc> class basic_string {
public:
    basic_string &operator=(const Char *text) { return assign(text, __builtin_strlen(text)); }
    basic_string &assign(const Char *text, unsigned int length);

private:
    Char *data;
};
typedef basic_string<char, char_traits<char>, allocator<char> > string;

template <class T, class Alloc> class vector {
public:
    vector() : start(0), finish(0), endOfStorage(0) {}
    ~vector();
    unsigned int size() const { return finish - start; }
    T &operator[](unsigned int index) { return start[index]; }

private:
    T *start;
    T *finish;
    T *endOfStorage;
};
}

namespace Structs {
struct PerfProfile {
    unsigned char unknown_000[266];
    bool useHDWaterShaders;
};
}

extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);

namespace boost {
template <class T> class intrusive_ptr {
public:
    intrusive_ptr(T *pointer) : px(pointer)
    {
        if (px != 0)
            intrusive_ptr_add_ref(px);
    }
    ~intrusive_ptr()
    {
        if (px != 0)
            intrusive_ptr_release(px);
    }
    T *operator->() const
    {
        if (!(px != 0))
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__, "px != 0");
        return px;
    }

private:
    T *px;
};

template <bool Condition, class T = void> struct enable_if_c {
    typedef T type;
};
template <class Condition, class T = void> struct enable_if : public enable_if_c<Condition::value, T> {
};
}

namespace glitch {
int atomicAdd(volatile int *value, int amount);

class ReferenceCounter {
public:
    void grab() const { atomicAdd(&referenceCount, 1); }
    mutable int volatile referenceCount;
};

class IReferenceCounted : public ReferenceCounter {
public:
    virtual ~IReferenceCounted();
};

inline void intrusive_ptr_add_ref(const IReferenceCounted *object) { object->grab(); }

template <class T> class ISharedMemoryBlockHeader {
};

namespace memory {
enum E_MEMORY_HINT { EMH_DEFAULT = 0 };
}

namespace core {
template <class T, memory::E_MEMORY_HINT Hint> class SAllocator {
};
}

namespace video {
namespace detail {
template <class T> struct SIsValidSetMaterialParamaterOverload {
    static const bool value = true;
};
template <class Material, class Header> class IMaterialParameters {
public:
    template <class T>
    typename boost::enable_if<SIsValidSetMaterialParamaterOverload<T>, bool>::type
    setParameter(unsigned short id, unsigned int index, const T &value);
};
}

class CMaterialRenderer {
public:
    unsigned short getParameterID(const char *name, unsigned short index = 0) const;
};

class CMaterial : public detail::IMaterialParameters<CMaterial, ISharedMemoryBlockHeader<CMaterial> > {
public:
    ~CMaterial();
    void removeFromRootSceneNode() const;

    mutable int references;
    boost::intrusive_ptr<CMaterialRenderer> renderer;
    unsigned char technique;
};

inline void intrusive_ptr_release(const CMaterial *material)
{
    if (material->references == 2)
        material->removeFromRootSceneNode();
    if (__sync_sub_and_fetch(&material->references, 1) == 0) {
        material->~CMaterial();
        ::operator delete(const_cast<CMaterial *>(material));
    }
}
}

namespace scene {
enum E_SCENE_NODE_TYPE { ESNT_DAEM = 0x6d656164 };

struct SListHook {
    SListHook *next;
};

class ISceneNode : virtual public IReferenceCounted, public SListHook {
public:
    typedef std::vector<boost::intrusive_ptr<ISceneNode>,
                        core::SAllocator<boost::intrusive_ptr<ISceneNode>, memory::EMH_DEFAULT> > NodeVector;

    virtual void slot_00();
    virtual void slot_04();
    virtual void slot_08();
    virtual void slot_0c();
    virtual void slot_10();
    virtual void slot_14();
    virtual void slot_18();
    virtual void slot_1c();
    virtual void slot_20();
    virtual void slot_24();
    virtual void slot_28();
    virtual void slot_2c();
    virtual void slot_30();
    virtual void slot_34();
    virtual void slot_38();
    virtual void slot_3c();
    virtual void slot_40();
    virtual void slot_44();
    virtual void slot_48();
    virtual void slot_4c();
    virtual void slot_50();
    virtual void slot_54();
    virtual void slot_58();
    virtual void slot_5c();
    virtual void slot_60();
    virtual void slot_64();
    virtual void slot_68();
    virtual void slot_6c();
    virtual void slot_70();
    virtual void slot_74();
    virtual void slot_78();
    virtual void slot_7c();
    virtual void slot_80();
    virtual void slot_84();
    virtual void slot_88();
    virtual boost::intrusive_ptr<video::CMaterial> getMaterial(unsigned int index);
    void getSceneNodesFromType(E_SCENE_NODE_TYPE type, NodeVector &nodes);
};
}

class IDevice;
}

typedef boost::intrusive_ptr<glitch::scene::ISceneNode> SceneNodePtr;

extern Structs::PerfProfile *gPhonePerf;
extern SceneNodePtr gOceanScene;
extern float g_WaveUSpeed, g_WaveUSpeedLow, g_WaveVSpeed, g_WaveVSpeedLow, g_NormalTiling, g_NormalTilingLow;
extern float g_WaveUSpeed2, g_WaveUSpeed2Low, g_WaveVSpeed2, g_WaveVSpeed2Low, g_NormalTiling2, g_NormalTiling2Low;
extern float g_DistortionFactor, g_SpecPower;

class GS3DStuff {
public:
    static void UpdateWaterShaders();
};

template boost::intrusive_ptr<glitch::video::CMaterial>::~intrusive_ptr();
template glitch::scene::ISceneNode *boost::intrusive_ptr<glitch::scene::ISceneNode>::operator->() const;

void *CustomAlloc(unsigned int size, const char *file, int line, int category);

inline void *operator new(size_t size, const char *file, int line, int category)
{
    return CustomAlloc(size, file, line, category);
}

// Constructed on first use. Member meanings are unknown except where another
// verified function shows them.
struct MemBlock;

class MemMgr {
public:
    MemMgr()
        : block(0), used(-1), unknown_08(0), unknown_0c(0), unknown_1c(0), unknown_24(0),
          unknown_28(0), unknown_2c(0), unknown_30(0), unknown_34(0)
    {
        unknown_20 = 0;
    }
    ~MemMgr();

private:
    MemBlock *block;
    int used;
    int unknown_08;
    int unknown_0c;
    unsigned char unknown_10[12];
    int unknown_1c;
    int unknown_20;
    int unknown_24;
    int unknown_28;
    int unknown_2c;
    int unknown_30;
    int unknown_34;
};

MemMgr *GetMemMgr()
{
    static MemMgr sMemMgr;
    return &sMemMgr;
}

namespace glf {
namespace debugger {

class Tweakable {
public:
    Tweakable();
    virtual ~Tweakable();
    virtual const char *GetInstanceName() const = 0;
    virtual void *GetXML() const;
    virtual void WriteValues(std::string &values);
    virtual void OnSetValue(const std::string &name) = 0;

protected:
    // A node of the tree that groups the tweaks.
    struct Group {
        unsigned char unknown_00[28];
        Group *parent;
    };

    unsigned char unknown_04[56];
    Group *currentGroup;
    std::string instanceName;
    unsigned char unknown_44[16];
};
}
}

namespace glitch {
namespace debugger {

class CTweakable : public glf::debugger::Tweakable {
public:
    CTweakable(void *instance) : instance(instance) {}
    virtual ~CTweakable() {}
    virtual const char *GetInstanceName() const;
    virtual void OnSetValue(const std::string &name);
    virtual const char *getInstanceName() const;
    virtual void onSetValue(const std::string &name);

protected:
    void registerVariable(const char *name, bool &value);
    void registerVariable(const char *name, int &value);
    void registerVariable(const char *name, float &value);
    void setRangeDesc(const char *name, const char *range, const char *unit);
    void pushGroup(const char *name);
    void popGroup() { currentGroup = currentGroup->parent; }

    void *instance;
};
}
}

extern bool gDisableCameraSwitch;
extern bool gDisableCameraUpdate;
extern bool g_cameraSmoothHardlocking;
extern float g_cameraSmoothHardlockingSwitchTime;
extern float g_cameraSmoothHardlockingFreelookTime;
extern float g_cameraDistance;
extern float g_cameraElevation;
extern float g_lookAtHeight;
extern float g_lookAtDepth;
extern float g_minCameraAngle;
extern float g_maxCameraAngle;
extern bool g_debugLookAt;
extern bool g_lockFreelook;
extern int g_cameraKeyboardPanSpeed;
extern bool g_invertHorizontal;
extern bool g_invertVertical;
extern float g_horizontalFactor;
extern float g_verticalFactor;
extern float g_wobbleFactor;
extern float g_inertiaFactor;
extern float g_recoilReturnInertiaFactor;
extern float g_recoilReturnCutoff;
extern float g_recoilX;
extern float g_recoilReturnRatioX;
extern float g_recoilY;
extern float g_recoilReturnRatioY;

class CameraDebugs : public glitch::debugger::CTweakable {
public:
    static CameraDebugs *Create(glitch::IDevice *device);
    CameraDebugs(glitch::IDevice *device);
    virtual ~CameraDebugs() {}
};

CameraDebugs *CameraDebugs::Create(glitch::IDevice *device)
{
    return new ("e:\\HRP\\GangstarRio\\project_vs2008/../sources/Core/tweak.cpp", 1198, 1) CameraDebugs(device);
}

CameraDebugs::CameraDebugs(glitch::IDevice *device) : CTweakable(device)
{
    instanceName = "Camera";
    pushGroup("Camera");
    registerVariable("Disable camera switch", gDisableCameraSwitch);
    registerVariable("Disable camera update", gDisableCameraUpdate);
    pushGroup("Hardlock Smoothing");
    registerVariable("Use smoothing", g_cameraSmoothHardlocking);
    registerVariable("Switch target time", g_cameraSmoothHardlockingSwitchTime);
    setRangeDesc("Switch target time", "[0.0f,1.0f]", "seconds");
    registerVariable("Freelook end time", g_cameraSmoothHardlockingFreelookTime);
    setRangeDesc("Freelook end time", "[0.0f,1.0f]", "seconds");
    popGroup();
    registerVariable("camera distance", g_cameraDistance);
    registerVariable("camera elevation", g_cameraElevation);
    registerVariable("look-at height", g_lookAtHeight);
    registerVariable("look-at depth", g_lookAtDepth);
    registerVariable("min angle", g_minCameraAngle);
    registerVariable("max angle", g_maxCameraAngle);
    registerVariable("debug look-at", g_debugLookAt);
    registerVariable("lock freelook mode", g_lockFreelook);
    registerVariable("keyboard pan speed", g_cameraKeyboardPanSpeed);
    popGroup();
    pushGroup("FreeLook");
    registerVariable("Invert horizontal", g_invertHorizontal);
    registerVariable("Invert vertical", g_invertVertical);
    registerVariable("Horizontal factor", g_horizontalFactor);
    setRangeDesc("Horizontal factor", "[0.0f,100.0f]", "");
    registerVariable("Vertical factor", g_verticalFactor);
    setRangeDesc("Vertical factor", "[0.0f,100.0f]", "");
    registerVariable("Min vertical angle", g_minCameraAngle);
    setRangeDesc("Min vertical angle", "[-90.0f,90.0f]", "");
    registerVariable("Max vertical angle", g_maxCameraAngle);
    setRangeDesc("Max vertical angle", "[-90.0f,90.0f]", "");
    popGroup();
    pushGroup("FPSCamera");
    registerVariable("g_wobbleFactor", g_wobbleFactor);
    setRangeDesc("g_wobbleFactor", "[0.0f,100.0f]", "");
    registerVariable("g_inertiaFactor", g_inertiaFactor);
    setRangeDesc("g_inertiaFactor", "[0.0f,1.0f]", "");
    registerVariable("g_recoilReturnInertiaFactor", g_recoilReturnInertiaFactor);
    setRangeDesc("g_recoilReturnInertiaFactor", "[0.0f,1.0f]", "");
    registerVariable("g_recoilReturnCutoff", g_recoilReturnCutoff);
    setRangeDesc("g_recoilReturnCutoff", "[0.0f,100.0f]", "");
    registerVariable("g_recoilX", g_recoilX);
    setRangeDesc("g_recoilX", "[0.0f,100.0f]", "");
    registerVariable("g_recoilReturnRatioX", g_recoilReturnRatioX);
    setRangeDesc("g_recoilReturnRatioX", "[0.0f,1.0f]", "");
    registerVariable("g_recoilY", g_recoilY);
    setRangeDesc("g_recoilY", "[0.0f,100.0f]", "");
    registerVariable("g_recoilReturnRatioY", g_recoilReturnRatioY);
    setRangeDesc("g_recoilReturnRatioY", "[0.0f,1.0f]", "");
    popGroup();
}

extern float g_cubeMapMaxColorFactor;

class CubeMapTweaks : public glitch::debugger::CTweakable {
public:
    static CubeMapTweaks *Create(glitch::IDevice *device);
    CubeMapTweaks(glitch::IDevice *device);
    virtual ~CubeMapTweaks() {}
};

inline CubeMapTweaks::CubeMapTweaks(glitch::IDevice *device) : CTweakable(device)
{
    instanceName = "Cube Map";
    registerVariable("Max Night Color Factor", g_cubeMapMaxColorFactor);
}

CubeMapTweaks *CubeMapTweaks::Create(glitch::IDevice *device)
{
    return new ("e:\\HRP\\GangstarRio\\project_vs2008/../sources/Core/tweak.cpp", 1691, 1) CubeMapTweaks(device);
}

extern bool gRoundRobinManagerActivated;
extern bool gTestSkippableAnimation;
extern int gNumberOfNPCPerFrame;
extern float gAnimationSkippingFarDistance;

class RoundRobinTweaks : public glitch::debugger::CTweakable {
public:
    static RoundRobinTweaks *Create(glitch::IDevice *device);
    RoundRobinTweaks(glitch::IDevice *device);
    virtual ~RoundRobinTweaks() {}
};

inline RoundRobinTweaks::RoundRobinTweaks(glitch::IDevice *device) : CTweakable(device)
{
    instanceName = "Round Robin";
    pushGroup("Round Robin Manager tweaking (for current phone profile only)");
    registerVariable("Round Robin Manager Activated", gRoundRobinManagerActivated);
    registerVariable("Test Skippable Animation", gTestSkippableAnimation);
    registerVariable("Number of NPCs to update per frame", gNumberOfNPCPerFrame);
    registerVariable("Distance (in meters) For Animation skipping", gAnimationSkippingFarDistance);
    popGroup();
}

RoundRobinTweaks *RoundRobinTweaks::Create(glitch::IDevice *device)
{
    return new ("e:\\HRP\\GangstarRio\\project_vs2008/../sources/Core/tweak.cpp", 1794, 1) RoundRobinTweaks(device);
}

void GS3DStuff::UpdateWaterShaders()
{
    std::vector<boost::intrusive_ptr<glitch::scene::ISceneNode>,
                glitch::core::SAllocator<boost::intrusive_ptr<glitch::scene::ISceneNode>, glitch::memory::EMH_DEFAULT> >
        nodes;
    gOceanScene->getSceneNodesFromType(glitch::scene::ESNT_DAEM, nodes);
    for (unsigned int i = 0; i < nodes.size(); ++i) {
        boost::intrusive_ptr<glitch::video::CMaterial> material = nodes[i]->getMaterial(0);
        material->technique = gPhonePerf->useHDWaterShaders;
        material->setParameter(material->renderer->getParameterID("WaveUSpeed"), 0,
                               gPhonePerf->useHDWaterShaders ? g_WaveUSpeed : g_WaveUSpeedLow);
        material->setParameter(material->renderer->getParameterID("WaveVSpeed"), 0,
                               gPhonePerf->useHDWaterShaders ? g_WaveVSpeed : g_WaveVSpeedLow);
        material->setParameter(material->renderer->getParameterID("WaterNormalTiling"), 0,
                               gPhonePerf->useHDWaterShaders ? g_NormalTiling : g_NormalTilingLow);
        material->setParameter(material->renderer->getParameterID("WaveUSpeed2"), 0,
                               gPhonePerf->useHDWaterShaders ? g_WaveUSpeed2 : g_WaveUSpeed2Low);
        material->setParameter(material->renderer->getParameterID("WaveVSpeed2"), 0,
                               gPhonePerf->useHDWaterShaders ? g_WaveVSpeed2 : g_WaveVSpeed2Low);
        material->setParameter(material->renderer->getParameterID("WaterNormalTiling2"), 0,
                               gPhonePerf->useHDWaterShaders ? g_NormalTiling2 : g_NormalTiling2Low);
        material->setParameter(material->renderer->getParameterID("DistortionFactor"), 0, g_DistortionFactor);
        material->setParameter(material->renderer->getParameterID("Glossiness"), 0, g_SpecPower);
    }
}
