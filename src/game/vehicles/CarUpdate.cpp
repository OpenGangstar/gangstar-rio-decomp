// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Car::Update, apart from Car.cpp because it needs the glitch material and resource types.
// The views of the classes are partial.
extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);

void *CustomAlloc(unsigned int size, const char *file, int line, int pool);
void operator delete(void *memory);

inline void *operator new(unsigned int size, const char *file, int line)
{
    return CustomAlloc(size, file, line, 1);
}

namespace boost {
template <class T> class intrusive_ptr {
public:
    ~intrusive_ptr()
    {
        if (px)
            intrusive_ptr_release(px);
    }

    T *get() const { return px; }
    T *operator->() const
    {
        px != 0 ? (void)0
                : __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__, "px != 0");
        return px;
    }

private:
    T *px;
};
}

namespace glitch {
namespace core {
template <class T> struct vector3d {
    vector3d(const vector3d &other) : X(other.X), Y(other.Y), Z(other.Z) {}

    T X;
    T Y;
    T Z;
};

typedef vector3d<float> vector3df;
}

namespace video {
class CMaterial;

// The retail function has no symbol (0x386c78); its name is inferred.
extern int lowerReferences(const CMaterial *material, int amount);

class CMaterial {
public:
    ~CMaterial();
    void removeFromRootSceneNode() const;

    int references;
};

// Two references remain when only the root scene node still shares the material.
inline void intrusive_ptr_release(CMaterial *material)
{
    if (material->references == 2)
        material->removeFromRootSceneNode();
    // A delete expression would set up its argument before the test, unlike retail.
    if (lowerReferences(material, 1) == 0) {
        material->~CMaterial();
        operator delete(material);
    }
}
}

namespace collada {
struct SMaterialLibrary {
    unsigned char unknown_00[100];
    int materialCount; // name inferred from the loop in Car::Update
};

struct SResource {
    unsigned char unknown_00[32];
    SMaterialLibrary *library;
};

class CResFile {
public:
    unsigned char unknown_00[16];
    SResource *resource;
};
}

namespace scene {
class ISceneNode {
public:
    virtual void slot_000();
    virtual void slot_004();
    virtual void slot_008();
    virtual void slot_00c();
    virtual void slot_010();
    virtual void slot_014();
    virtual void slot_018();
    virtual void slot_01c();
    virtual void slot_020();
    virtual void slot_024();
    virtual void slot_028();
    virtual void slot_02c();
    virtual void slot_030();
    virtual void slot_034();
    virtual void slot_038();
    virtual void slot_03c();
    virtual void slot_040();
    virtual void slot_044();
    virtual void slot_048();
    virtual void slot_04c();
    virtual void slot_050();
    virtual void slot_054();
    virtual void slot_058();
    virtual void slot_05c();
    virtual void slot_060();
    virtual void slot_064();
    virtual void slot_068();
    virtual void slot_06c();
    virtual void slot_070();
    virtual void slot_074();
    virtual void slot_078();
    virtual void slot_07c();
    virtual void slot_080();
    virtual void slot_084();
    virtual void slot_088();
    virtual boost::intrusive_ptr<video::CMaterial> getMaterial(unsigned int index);

    core::vector3df getAbsolutePosition() const;
    int getMaterialCount() const { return file->resource->library->materialCount; }

private:
    unsigned char unknown_004[288];
    boost::intrusive_ptr<collada::CResFile> file;
};
}
}

namespace vox {
class VoxEngine {
public:
    static VoxEngine &GetVoxEngine();
};

class EmitterHandle {
public:
    EmitterHandle &operator=(const EmitterHandle &other);
    ~EmitterHandle();

private:
    unsigned char unknown_00[8];
    long long id; // its 8-byte alignment is observed, the name is inferred
    unsigned char unknown_10[24];
};
}

class SoundManager {
public:
    SoundManager(vox::VoxEngine &engine);
    static SoundManager *getInstance()
    {
        if (!s_soundManager)
            s_soundManager = new ("../../sources_spec/IO/Audio/SoundManager.h", 479)
                SoundManager(vox::VoxEngine::GetVoxEngine());
        return s_soundManager;
    }
    bool isSoundPlaying(vox::EmitterHandle &handle);
    void stop(vox::EmitterHandle &handle, float fadeTime);
    void setSourcePos(vox::EmitterHandle &handle, const glitch::core::vector3df &position);
    void resetEmitterHandle(vox::EmitterHandle &handle);
    // Unnamed in retail: 0x51d268.
    vox::EmitterHandle play(const char *label, const glitch::core::vector3df &position, bool loop, bool unknown, float fadeTime);

    static SoundManager *s_soundManager;

private:
    unsigned int unknown_00[86];
};

class Vehicle {
public:
    virtual void Update(int elapsed);

protected:
    unsigned char unknown_004[32];
    glitch::scene::ISceneNode *sceneNode;
    unsigned char unknown_028[44];
    bool unknown_054;
    unsigned char unknown_055[340];
    bool unknown_1a9;
    unsigned char unknown_1aa[66];
    glitch::scene::ISceneNode *unknown_1ec;
    unsigned char unknown_1f0[1004];
    int unknown_5dc;
    unsigned char unknown_5e0[435];
    bool unknown_793;
    unsigned char unknown_794[164];
    vox::EmitterHandle failingSound;
};

class Car : public Vehicle {
public:
    virtual void Update(int elapsed);
};

void Car::Update(int elapsed)
{
    Vehicle::Update(elapsed);
    if (!unknown_054 && unknown_1a9) {
        glitch::scene::ISceneNode *const node = sceneNode;
        for (int i = 0; i < node->getMaterialCount(); ++i)
            node->getMaterial(i);
    }

    SoundManager *const manager = SoundManager::getInstance();
    if (unknown_793 && unknown_5dc > 0) {
        if (!manager->isSoundPlaying(failingSound))
            failingSound = manager->play("car_failing", unknown_1ec->getAbsolutePosition(), true, true, 0.2f);
        else
            manager->setSourcePos(failingSound, unknown_1ec->getAbsolutePosition());
    } else if (manager->isSoundPlaying(failingSound)) {
        manager->stop(failingSound, 0.2f);
        manager->resetEmitterHandle(failingSound);
    }
}
