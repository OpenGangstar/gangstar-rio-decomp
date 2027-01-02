// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// GS3DStuff::UpdateWaterShaders. The class views are partial; members named unknown_ have no confirmed use.
//
// Not matching: 22 of 703 words, first at +0x68. The size, the instructions, their order and the registers agree.
// Only the stack slots of the spilled literal addresses differ.
//
// Cause: GCC orders the hoisted literal addresses by a hash of their label, and the label holds the number of the
// string literal in the translation unit (.LC12). The slots therefore depend on how many literals the functions
// before this one use. As an experiment, a dummy function with 56 or with 266 different literals was put before this
// function; both give the exact retail bytes, and no other count from 1 to 329 does. The dummy is not part of this
// source, because it is not retail code. The functions that precede this one in the retail unit (load, update and
// draw, still open) hold the real literals, so this function should be tried again in one file with them.
// Round 8: the hash also holds the number of the PIC label. Two positions with exact bytes are known (above), so the
// source is complete and also the last 8 words of other positions only depend on the position. The labels and literals
// of the 30 matching GS3DStuff functions that stand before this one in retail were counted and simulated in retail's
// order: 10 words differ with all of them, 16 to 22 with the last ones only, and none of 2,300 selections in that order
// gives 0. Retail compiled this class as a part of a much larger file (docs/UNITS.md, unit 2), with more literals.
// Round 11: a model of the hash (147 buckets) gives the positions that lead to retail's order. The first literal of this
// function must be .LCn with n = 8 mod 10 and n >= 18, and the number of labels before it, modulo 147, must be in a
// window of six values: 126-131 for n = 18, 144-2 for 28, 15-20 for 38, 33-38 for 48, 51-56 for 58 and 69-74 for 68.
// One file with ChangeMaterialType does not give such a position and breaks that function.
// Round 14: solved by position. GS3DStuffWaterShadersNeighbours.cpp holds this function behind real functions of the
// class in retail's order; there all of its 2812 bytes match. This file remains as the version that stands alone.
extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);

void operator delete(void *memory);

namespace boost {
template <class T>
class intrusive_ptr {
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
        if (!px)
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__, "px != 0");
        return px;
    }

private:
    T *px;
};

template <bool Condition, class T = void>
struct enable_if_c {
    typedef T type;
};
template <class T>
struct enable_if_c<false, T> {
};
template <class Condition, class T = void>
struct enable_if : public enable_if_c<Condition::value, T> {
};
}

namespace std {
// The engine's vector; only what this file needs.
template <class T, class Alloc>
class vector {
public:
    vector() : first(0), last(0), limit(0) {}
    ~vector();
    unsigned int size() const { return last - first; }
    T &operator[](unsigned int index) { return first[index]; }

private:
    T *first;
    T *last;
    T *limit;
};
}

namespace glitch {
namespace memory {
enum E_MEMORY_HINT { EMH_DEFAULT };
}
namespace core {
template <class T, memory::E_MEMORY_HINT Hint>
class SAllocator {
};
}

template <class T>
class ISharedMemoryBlockHeader {
};

namespace video {
namespace detail {
template <class T>
struct SIsValidSetMaterialParamaterOverload {
    static const bool value = true;
};

template <class Material, class Header>
class IMaterialParameters {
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

void intrusive_ptr_release(const CMaterialRenderer *renderer);

// The root scene node holds one reference of its own.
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
enum E_SCENE_NODE_TYPE {
    ESNT_DAEM = 0x6d656164 // 'daem'
};

class ISceneNode {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void unknown_10();
    virtual void unknown_14();
    virtual void unknown_18();
    virtual void unknown_1c();
    virtual void unknown_20();
    virtual void unknown_24();
    virtual void unknown_28();
    virtual void unknown_2c();
    virtual void unknown_30();
    virtual void unknown_34();
    virtual void unknown_38();
    virtual void unknown_3c();
    virtual void unknown_40();
    virtual void unknown_44();
    virtual void unknown_48();
    virtual void unknown_4c();
    virtual void unknown_50();
    virtual void unknown_54();
    virtual void unknown_58();
    virtual void unknown_5c();
    virtual void unknown_60();
    virtual void unknown_64();
    virtual void unknown_68();
    virtual void unknown_6c();
    virtual void unknown_70();
    virtual void unknown_74();
    virtual void unknown_78();
    virtual void unknown_7c();
    virtual void unknown_80();
    virtual void unknown_84();
    virtual void unknown_88();
    virtual boost::intrusive_ptr<video::CMaterial> getMaterial(unsigned int index);
    void getSceneNodesFromType(
        E_SCENE_NODE_TYPE type,
        std::vector<boost::intrusive_ptr<ISceneNode>,
                    core::SAllocator<boost::intrusive_ptr<ISceneNode>, memory::EMH_DEFAULT> > &nodes);
};
}
}

// The other functions of the retail unit have copies of these members too. The copy of the destructor is needed for
// the size and the order of the blocks.
template glitch::video::CMaterial *boost::intrusive_ptr<glitch::video::CMaterial>::operator->() const;
template glitch::video::CMaterialRenderer *boost::intrusive_ptr<glitch::video::CMaterialRenderer>::operator->() const;
template glitch::scene::ISceneNode *boost::intrusive_ptr<glitch::scene::ISceneNode>::operator->() const;
template boost::intrusive_ptr<glitch::video::CMaterial>::~intrusive_ptr();

struct PhonePerf {
    unsigned char unknown_000[266];
    bool highQualityWater; // Inferred: also the technique of the water material.
};

extern PhonePerf *gPhonePerf;
extern boost::intrusive_ptr<glitch::scene::ISceneNode> gOceanScene;
extern float g_WaveUSpeed, g_WaveUSpeedLow;
extern float g_WaveVSpeed, g_WaveVSpeedLow;
extern float g_NormalTiling, g_NormalTilingLow;
extern float g_WaveUSpeed2, g_WaveUSpeed2Low;
extern float g_WaveVSpeed2, g_WaveVSpeed2Low;
extern float g_NormalTiling2, g_NormalTiling2Low;
extern float g_DistortionFactor;
extern float g_SpecPower;

class GS3DStuff {
public:
    static void UpdateWaterShaders();
};

// Copies the water settings to the materials of the ocean, with a lower set for slow devices.
void GS3DStuff::UpdateWaterShaders()
{
    std::vector<boost::intrusive_ptr<glitch::scene::ISceneNode>,
                glitch::core::SAllocator<boost::intrusive_ptr<glitch::scene::ISceneNode>, glitch::memory::EMH_DEFAULT> >
        nodes;
    gOceanScene->getSceneNodesFromType(glitch::scene::ESNT_DAEM, nodes);
    for (unsigned int i = 0; i < nodes.size(); ++i) {
        boost::intrusive_ptr<glitch::video::CMaterial> material = nodes[i]->getMaterial(0);
        material->technique = gPhonePerf->highQualityWater;
        material->setParameter(material->renderer->getParameterID("WaveUSpeed"), 0,
                               gPhonePerf->highQualityWater ? g_WaveUSpeed : g_WaveUSpeedLow);
        material->setParameter(material->renderer->getParameterID("WaveVSpeed"), 0,
                               gPhonePerf->highQualityWater ? g_WaveVSpeed : g_WaveVSpeedLow);
        material->setParameter(material->renderer->getParameterID("WaterNormalTiling"), 0,
                               gPhonePerf->highQualityWater ? g_NormalTiling : g_NormalTilingLow);
        material->setParameter(material->renderer->getParameterID("WaveUSpeed2"), 0,
                               gPhonePerf->highQualityWater ? g_WaveUSpeed2 : g_WaveUSpeed2Low);
        material->setParameter(material->renderer->getParameterID("WaveVSpeed2"), 0,
                               gPhonePerf->highQualityWater ? g_WaveVSpeed2 : g_WaveVSpeed2Low);
        material->setParameter(material->renderer->getParameterID("WaterNormalTiling2"), 0,
                               gPhonePerf->highQualityWater ? g_NormalTiling2 : g_NormalTiling2Low);
        material->setParameter(material->renderer->getParameterID("DistortionFactor"), 0, g_DistortionFactor);
        material->setParameter(material->renderer->getParameterID("Glossiness"), 0, g_SpecPower);
    }
}
