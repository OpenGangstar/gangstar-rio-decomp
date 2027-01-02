// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Adapted from gangstar-mv-decomp src/game/rendering/CCustomSceneManager.cpp.

void GlitchFree(void *memory);

namespace boost {

// Only for the members of CSceneManager that this file does not use.
template <class T> class intrusive_ptr {
public:
    T *operator->() const;

private:
    T *px;
};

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
    virtual void onDelete();
};

namespace memory {
enum E_MEMORY_HINT { EMH_DEFAULT = 0 };
}

namespace core {
template <class T> class vector3d;
}

namespace io {
class IAttributes;
struct SAttributeReadWriteOptions;

class IAttributeExchangingObject : public virtual IReferenceCounted {
public:
    virtual void serializeAttributes(IAttributes *out, SAttributeReadWriteOptions *options) const;
    virtual void deserializeAttributes(IAttributes *in, SAttributeReadWriteOptions *options);
    virtual ~IAttributeExchangingObject() {}
};
}

}

#include "CSceneManager.h"

class CCustomSceneManager : public glitch::scene::CSceneManager {
public:
    CCustomSceneManager(const boost::intrusive_ptr<glitch::video::IVideoDriver> &driver,
                        const boost::intrusive_ptr<glitch::io::IFileSystem> &fileSystem,
                        const boost::intrusive_ptr<glitch::gui::ICursorControl> &cursorControl,
                        const boost::intrusive_ptr<glitch::scene::IMeshCache> &meshCache,
                        const boost::intrusive_ptr<glitch::gui::IGUIEnvironment> &gui);
    virtual ~CCustomSceneManager();
    virtual void drawAll(const boost::intrusive_ptr<glitch::scene::ISceneNode> &root, bool unknown, bool unknown2);
    virtual void update(float time, bool force);

private:
    unsigned char unknown_140[44];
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

    unsigned char unknown_16c[4];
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
