// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Adapted from gangstar-mv-decomp src/game/rendering/CCustomSceneManager.cpp.

void GlitchFree(void *memory);

namespace boost {

template<class T> class intrusive_ptr;

}

namespace glitch {

// The count sits in a base so that it is set before the virtual table pointer, as in retail.
class ReferenceCount {
protected:
    ReferenceCount() : references(0) {}

    mutable int references;
};

class IReferenceCounted : public ReferenceCount {
public:
    IReferenceCounted() {}
    virtual ~IReferenceCounted() {}
};

namespace video {
class IVideoDriver;
}

namespace io {
class IFileSystem;
}

namespace gui {
class ICursorControl;
class IGUIEnvironment;
}

namespace scene {

class IMeshCache;

// Name uncertain; the slot order comes from the retail vtable and thunk offsets.
class ISceneManagerInterface : public virtual IReferenceCounted {
public:
    virtual void unknownFirst();
    virtual void unknownSecond();
    virtual ~ISceneManagerInterface() {}
    virtual void unknownThird();
};

}

}

// Retail keeps a non-virtual polymorphic base first; its name is unknown.
class SceneManagerRoot {
public:
    virtual void unknownRoot();
};

namespace glitch {

namespace scene {

class CSceneManager : public SceneManagerRoot, public virtual ISceneManagerInterface {
public:
    virtual ~CSceneManager();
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

private:
    unsigned char unknown_04[364];
};

}

}

class CCustomSceneManager : public glitch::scene::CSceneManager {
public:
    CCustomSceneManager(const boost::intrusive_ptr<glitch::video::IVideoDriver> &driver,
                        const boost::intrusive_ptr<glitch::io::IFileSystem> &fileSystem,
                        const boost::intrusive_ptr<glitch::gui::ICursorControl> &cursorControl,
                        const boost::intrusive_ptr<glitch::scene::IMeshCache> &meshCache,
                        const boost::intrusive_ptr<glitch::gui::IGUIEnvironment> &gui);
    virtual ~CCustomSceneManager();
};

class CLowResCitySceneManager : public CCustomSceneManager {
public:
    CLowResCitySceneManager(const boost::intrusive_ptr<glitch::video::IVideoDriver> &driver,
                            const boost::intrusive_ptr<glitch::io::IFileSystem> &fileSystem,
                            const boost::intrusive_ptr<glitch::gui::ICursorControl> &cursorControl,
                            const boost::intrusive_ptr<glitch::scene::IMeshCache> &meshCache,
                            const boost::intrusive_ptr<glitch::gui::IGUIEnvironment> &gui);
    __attribute__((used, noinline)) virtual ~CLowResCitySceneManager() {}

    float getFarPlane();
    void setFarPlane(float value);

private:
    class NodeList {
    public:
        NodeList() : first(0), last(0), limit(0) {}
        ~NodeList()
        {
            if (first)
                GlitchFree(first);
        }

    private:
        void *first;
        void *last;
        void *limit;
    };

    NodeList nodes; // name inferred
    float farPlane;
};

CLowResCitySceneManager::CLowResCitySceneManager(
    const boost::intrusive_ptr<glitch::video::IVideoDriver> &driver,
    const boost::intrusive_ptr<glitch::io::IFileSystem> &fileSystem,
    const boost::intrusive_ptr<glitch::gui::ICursorControl> &cursorControl,
    const boost::intrusive_ptr<glitch::scene::IMeshCache> &meshCache,
    const boost::intrusive_ptr<glitch::gui::IGUIEnvironment> &gui)
    : CCustomSceneManager(driver, fileSystem, cursorControl, meshCache, gui)
{
    farPlane = 20000.0f;
}

float CLowResCitySceneManager::getFarPlane()
{
    return farPlane;
}

void CLowResCitySceneManager::setFarPlane(float value)
{
    farPlane = value;
}
