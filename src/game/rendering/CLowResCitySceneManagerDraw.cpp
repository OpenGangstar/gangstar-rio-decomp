// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Adapted from gangstar-mv-decomp src/game/rendering/CCustomSceneManager.cpp. Rio holds the camera
// in a smart pointer and overlaps the low-resolution near plane with the city's far plane.

extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);

namespace glitch {

class IReferenceCounted;

void intrusive_ptr_release(const IReferenceCounted *object);
void atomicAdd(volatile int *value, int change); // unnamed in retail

// The count sits in a base class, as the address arithmetic of retail shows.
class ReferenceCounter {
public:
    void grab() const { atomicAdd(&references, 1); }

private:
    mutable int references;
};

class IReferenceCounted : public ReferenceCounter {
public:
    virtual ~IReferenceCounted();
};

template<class T> inline void intrusive_ptr_add_ref(const T *object)
{
    object->grab();
}

}

namespace boost {

template<class T> class intrusive_ptr {
public:
    intrusive_ptr(T *object = 0) : px(object)
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    intrusive_ptr(const intrusive_ptr &other) : px(other.px)
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    ~intrusive_ptr()
    {
        if (px)
            intrusive_ptr_release(px);
    }

    T *get() const { return px; }
    T *operator->() const;

private:
    T *px;
};

template<class T> inline T *intrusive_ptr<T>::operator->() const
{
    if (!px)
        __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__, "px != 0");
    return px;
}

}

namespace std {

template<class T, class Allocator> class vector {
public:
    unsigned int size() const;
    T &operator[](unsigned int index) { return first[index]; }

private:
    T *first;
    T *last;
    T *limit;
};

}

namespace glitch {

namespace memory {
enum E_MEMORY_HINT { EMH_DEFAULT = 0 };
}

namespace core {

template<class T, memory::E_MEMORY_HINT Hint> class SAllocator;
template<class T> void heapsort(T *array, int count);

}

namespace video {

class IVideoDriver {
public:
    virtual void slot_0();
    virtual void slot_4();
    virtual void slot_8();
    virtual void slot_c();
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
    virtual void setOption(int option, bool enabled); // name inferred

    bool isOptionEnabled(unsigned int option) const { return (options & option) != 0; }

private:
    unsigned char unknown_04[116];
    unsigned int options; // name inferred
};

}

namespace scene {

class ISceneNode;

// The camera names come from Miami Vindication; the slots come from the retail calls.
class ICameraSceneNode : public virtual IReferenceCounted {
public:
    virtual void slot_0();
    virtual void slot_4();
    virtual void slot_8();
    virtual void slot_c();
    virtual void slot_10(int unknown);
    virtual void slot_14();
    virtual void slot_18();
    virtual void slot_1c();
    virtual void slot_20();
    virtual void slot_24();
    virtual void render(void *unknown);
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
    virtual void slot_8c();
    virtual void slot_90();
    virtual void slot_94();
    virtual void slot_98();
    virtual void slot_9c();
    virtual void slot_a0();
    virtual void slot_a4();
    virtual void slot_a8();
    virtual void slot_ac();
    virtual void slot_b0();
    virtual void slot_b4();
    virtual void slot_b8();
    virtual void slot_bc();
    virtual void slot_c0();
    virtual void slot_c4();
    virtual void slot_c8();
    virtual void slot_cc();
    virtual void slot_d0();
    virtual void slot_d4();
    virtual void slot_d8();
    virtual void slot_dc();
    virtual void slot_e0();
    virtual void slot_e4();
    virtual void slot_e8();
    virtual void slot_ec();
    virtual void slot_f0();
    virtual void slot_f4();
    virtual void slot_f8();
    virtual void slot_fc();
    virtual void slot_100();
    virtual void slot_104();
    virtual void slot_108();
    virtual void slot_10c();
    virtual void slot_110();
    virtual float getNearValue() const;
    virtual float getFarValue() const;
    virtual void slot_11c();
    virtual void slot_120();
    virtual void slot_124();
    virtual void setNearValue(float value);
    virtual void setFarValue(float value);
};

struct RegistrationState { // name inferred
    unsigned char unknown_00[40];
    bool unknown_28;
};

class CSceneManager {
public:
    struct SDefaultNodeEntry {
        unsigned int unknown_00[4];
    };
    typedef std::vector<SDefaultNodeEntry, core::SAllocator<SDefaultNodeEntry, memory::EMH_DEFAULT> > DefaultNodeList;

    virtual void slot_0();
    virtual void slot_4();
    virtual void slot_8();
    virtual void slot_c();
    virtual void slot_10();
    virtual void slot_14();
    virtual void slot_18();
    virtual void slot_1c();
    virtual void slot_20();
    virtual void slot_24();
    virtual void slot_28();
    virtual void registerSceneNodes(const boost::intrusive_ptr<ISceneNode> &root); // name from Miami Vindication

    void setActiveCamera(const boost::intrusive_ptr<ICameraSceneNode> &camera);
    const boost::intrusive_ptr<ICameraSceneNode> &getActiveCamera() const { return activeCamera; }

protected:
    void renderListAutoBatching(DefaultNodeList &nodes, bool clear); // unnamed in retail

    boost::intrusive_ptr<ISceneNode> root;
    unsigned char unknown_08[8];
    video::IVideoDriver *driver;
    unsigned char unknown_14[20];
    RegistrationState *registrationState;
    unsigned char unknown_2c[76];
    DefaultNodeList defaultNodes;
    unsigned char unknown_84[84];
    boost::intrusive_ptr<ICameraSceneNode> activeCamera;
    unsigned char unknown_dc[160];

public:
    ~CSceneManager();
};

}

}

class CLowResCitySceneManager : public glitch::scene::CSceneManager {
public:
    void setFarPlane(float value);
    void drawAllLowRes(glitch::scene::CSceneManager *source);

private:
    float farPlane;
};

extern bool gDisplayLowRes;

float GetLowResFarPlane();

// Draws the low-resolution city behind the normal one. The camera's near plane becomes the old far plane and its far
// plane the low-resolution one; the default nodes are sorted and drawn, and then the camera is restored.
void CLowResCitySceneManager::drawAllLowRes(glitch::scene::CSceneManager *source)
{
    registrationState->unknown_28 = false;
    if (!gDisplayLowRes)
        return;
    setFarPlane(GetLowResFarPlane());
    const bool option = driver->isOptionEnabled(2);
    if (option)
        driver->setOption(2, false);
    boost::intrusive_ptr<glitch::scene::ICameraSceneNode> camera = source->getActiveCamera();
    if (camera.get()) {
        source->setActiveCamera(boost::intrusive_ptr<glitch::scene::ICameraSceneNode>());
        const float nearValue = camera->getNearValue();
        const float farValue = camera->getFarValue();
        camera->setNearValue(farValue - 2000.0f);
        camera->setFarValue(farPlane);
        camera->slot_10(0);
        camera->render(0);
        setActiveCamera(camera);
        registerSceneNodes(root);
        if (defaultNodes.size() > 1)
            glitch::core::heapsort(&defaultNodes[0], defaultNodes.size());
        renderListAutoBatching(defaultNodes, true);
        camera->setNearValue(nearValue);
        camera->setFarValue(farValue);
        camera->slot_10(0);
        camera->render(0);
        source->setActiveCamera(camera);
    }
    if (option)
        driver->setOption(2, true);
}
