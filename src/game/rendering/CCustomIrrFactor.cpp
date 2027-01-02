// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Adapted from gangstar-mv-decomp src/game/rendering/CCustomIrrFactory.cpp.

void operator delete(void *memory);
void *CustomAlloc(unsigned int size, const char *file, int line, int flags);

inline void *operator new(unsigned int size, const char *file, int line, int flags)
{
    return CustomAlloc(size, file, line, flags);
}

#define FACTORY_HEADER "../../sources/Game/GLitchExtensions/CCustomIrrFactory.h"

namespace glf {
class Fs;
}

namespace glitch {

class ReferenceCounter {
public:
    void grab() const { __sync_add_and_fetch(&references, 1); }

    mutable int references;
};

class IReferenceCounted : public ReferenceCounter {
public:
    virtual ~IReferenceCounted();
};

inline void intrusive_ptr_add_ref(const ReferenceCounter *object)
{
    object->grab();
}
void intrusive_ptr_release(const IReferenceCounted *object);

}

namespace boost {

template <class T> class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
    intrusive_ptr(T *pointer) : px(pointer)
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    ~intrusive_ptr()
    {
        if (px)
            intrusive_ptr_release(px);
    }

private:
    T *px;
};

}

namespace glitch {
namespace io {
class IFileSystem : public IReferenceCounted {};
}
namespace gui {
class ICursorControl;
class IGUIEnvironment;
}
namespace video {
class IVideoDriver;
}
namespace scene {
// The reference count is the second virtual base of scene managers; the
// first one is unknown.
class UnknownBase {};
class IMeshCache : public IReferenceCounted {};
class ISceneManager : public virtual UnknownBase, public virtual IReferenceCounted {};
}

typedef boost::intrusive_ptr<io::IFileSystem> IFileSystemPtr;
typedef boost::intrusive_ptr<scene::ISceneManager> ISceneManagerPtr;
typedef boost::intrusive_ptr<video::IVideoDriver> IVideoDriverPtr;
typedef boost::intrusive_ptr<gui::ICursorControl> ICursorControlPtr;
typedef boost::intrusive_ptr<gui::IGUIEnvironment> IGUIEnvironmentPtr;
typedef boost::intrusive_ptr<scene::IMeshCache> IMeshCachePtr;

class IOSOperator;
class IResourceManager; // name inferred
namespace collada {
struct SSkin;
struct SSkinCache;
class ISkinTechnique; // name inferred
}

class CIrrFactory {
public:
    virtual ~CIrrFactory();
    virtual IFileSystemPtr createFileSystem(glf::Fs &fs);
    virtual ISceneManagerPtr createSceneManager(const IVideoDriverPtr &driver, const IFileSystemPtr &fileSystem,
                                                const ICursorControlPtr &cursor, const IGUIEnvironmentPtr &gui);
    // The return types of these four are inferred from the names.
    virtual IGUIEnvironmentPtr createGUIEnvironment(const IFileSystemPtr &fileSystem, const IVideoDriverPtr &driver,
                                                    const boost::intrusive_ptr<IOSOperator> &osOperator);
    virtual IResourceManager *createResourceManager();
    virtual collada::ISkinTechnique *createSoftwareSkinTechnique(collada::SSkin &skin, collada::SSkinCache &cache);
    virtual collada::ISkinTechnique *createHardwareMatrixSkinTechnique(collada::SSkin &skin,
                                                                       collada::SSkinCache &cache);
};

}

class CCustomFileSystem : public glitch::io::IFileSystem {
public:
    CCustomFileSystem(glf::Fs &fs);

private:
    unsigned char unknown_08[64];
};

class CCustomSceneManager : public glitch::scene::ISceneManager {
public:
    CCustomSceneManager(const glitch::IVideoDriverPtr &driver, const glitch::IFileSystemPtr &fileSystem,
                        const glitch::ICursorControlPtr &cursor, const glitch::IMeshCachePtr &meshCache,
                        const glitch::IGUIEnvironmentPtr &gui);

private:
    unsigned char unknown_04[364];
};

class CCustomIrrFactor : public glitch::CIrrFactory {
public:
    __attribute__((used)) virtual ~CCustomIrrFactor() {}
    virtual glitch::IFileSystemPtr createFileSystem(glf::Fs &fs);
    virtual glitch::ISceneManagerPtr createSceneManager(const glitch::IVideoDriverPtr &driver,
                                                        const glitch::IFileSystemPtr &fileSystem,
                                                        const glitch::ICursorControlPtr &cursor,
                                                        const glitch::IGUIEnvironmentPtr &gui);
};

glitch::ISceneManagerPtr CCustomIrrFactor::createSceneManager(const glitch::IVideoDriverPtr &driver,
                                                              const glitch::IFileSystemPtr &fileSystem,
                                                              const glitch::ICursorControlPtr &cursor,
                                                              const glitch::IGUIEnvironmentPtr &gui)
{
    return new (FACTORY_HEADER, 19, 1)
        CCustomSceneManager(driver, fileSystem, cursor, glitch::IMeshCachePtr(), gui);
}

glitch::IFileSystemPtr CCustomIrrFactor::createFileSystem(glf::Fs &fs)
{
    return new (FACTORY_HEADER, 24, 1) CCustomFileSystem(fs);
}
