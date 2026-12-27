// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// The class views follow CLightFactory.cpp.
extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);
extern "C" char *strstr(const char *text, const char *part);

// The parts of boost's intrusive_ptr that this file uses. Its checked operator->
// reports the original header path.
namespace boost {

template <class T> class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
    intrusive_ptr(T *p) : px(p)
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
    T *operator->() const
    {
        if (!px)
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__, "px != 0");
        return px;
    }
    T *get() const { return px; }
    void swap(intrusive_ptr &other)
    {
        T *object = px;
        px = other.px;
        other.px = object;
    }
    operator bool() const { return px != 0; }

private:
    T *px;
};

}

namespace glitch {

class IReferenceCounted {
public:
    virtual ~IReferenceCounted();

    mutable int referenceCount;
};

inline void intrusive_ptr_add_ref(const IReferenceCounted *object)
{
    __sync_add_and_fetch(&object->referenceCount, 1);
}
void intrusive_ptr_release(const IReferenceCounted *object);

namespace scene {

class IMesh : public IReferenceCounted {
};

}

namespace video {

class IVideoDriver;
class CMaterial;
class CMaterialRenderer;

enum E_TEXTURE_FILTER_TYPE {
    ETFT_LINEAR = 1,
    ETFT_LINEAR_MIPMAP_LINEAR = 5
};

class ITexture : public IReferenceCounted {
public:
    void setMagFilter(E_TEXTURE_FILTER_TYPE filter);
    void setMinFilter(E_TEXTURE_FILTER_TYPE filter);
    void setAnisotropy(float anisotropy);

    unsigned char unknown_08[51];
    unsigned char mipmapCount; // Name inferred from the filter choice.
};

void intrusive_ptr_add_ref(CMaterial *material);
void intrusive_ptr_release(CMaterial *material);
void intrusive_ptr_add_ref(CMaterialRenderer *renderer);
void intrusive_ptr_release(CMaterialRenderer *renderer);

}

namespace collada {

class CColladaDatabase;
class CRootSceneNode;
void intrusive_ptr_add_ref(CRootSceneNode *root);
void intrusive_ptr_release(CRootSceneNode *root);
struct SController;
struct SEffect;
struct SImage;
struct SMaterial;

class CColladaFactory {
public:
    explicit CColladaFactory(bool unknown_04) : unknown_04(unknown_04) {}
    virtual ~CColladaFactory();
    virtual boost::intrusive_ptr<video::ITexture> createImage(const CColladaDatabase &database,
                                                              video::IVideoDriver *driver, SImage *image);
    virtual boost::intrusive_ptr<video::CMaterialRenderer> createMaterialRenderer(
        const CColladaDatabase &database, video::IVideoDriver *driver, SEffect *effect, const char *platform,
        const char *technique, CRootSceneNode *root);
    virtual boost::intrusive_ptr<video::CMaterial> createMaterial(const CColladaDatabase &database,
                                                                  video::IVideoDriver *driver, SMaterial *material,
                                                                  CRootSceneNode *root);
    virtual boost::intrusive_ptr<scene::IMesh> createMorph(const CColladaDatabase &database,
                                                           video::IVideoDriver *driver, SController *controller,
                                                           CRootSceneNode *root);
    virtual boost::intrusive_ptr<CRootSceneNode> createScene(const CColladaDatabase &database);

private:
    bool unknown_04;
};

}
}

namespace glitch {
namespace collada {

class CResFile : public IReferenceCounted {
public:
    unsigned char unknown_08[4];
    const char *unknown_0c;
};

class CColladaDatabase {
public:
    explicit CColladaDatabase(CColladaFactory *factory = &DefaultFactory)
        : m_resource(0), m_factory(factory), unknown_08(0), unknown_0c(0), unknown_10(0)
    {
    }
    CColladaDatabase(const char *path, CColladaFactory *factory);
    CColladaDatabase(const CColladaDatabase &other)
        : m_resource(other.m_resource), m_factory(other.m_factory), unknown_08(0), unknown_0c(0), unknown_10(0)
    {
    }
    ~CColladaDatabase();

    CColladaDatabase &operator=(const CColladaDatabase &other)
    {
        CColladaDatabase(other).swap(*this);
        return *this;
    }
    void swap(CColladaDatabase &other)
    {
        m_resource.swap(other.m_resource);
        CColladaFactory *factory = m_factory;
        m_factory = other.m_factory;
        other.m_factory = factory;
    }

    const char *getPlatform() const { return m_resource.get() ? m_resource.get()->unknown_0c : 0; }
    SEffect *getEffect(const char *name) const;

    static CColladaFactory DefaultFactory;

private:
    boost::intrusive_ptr<CResFile> m_resource;
    CColladaFactory *m_factory;
    int unknown_08;
    int unknown_0c;
    int unknown_10;
};

}
}

class CLightFactory : public glitch::collada::CColladaFactory {
public:
    explicit CLightFactory(bool unknown);
    virtual ~CLightFactory() {}
    virtual boost::intrusive_ptr<glitch::video::ITexture> createImage(
        const glitch::collada::CColladaDatabase &database, glitch::video::IVideoDriver *driver,
        glitch::collada::SImage *image);
    virtual boost::intrusive_ptr<glitch::video::CMaterialRenderer> createMaterialRenderer(
        const glitch::collada::CColladaDatabase &database, glitch::video::IVideoDriver *driver,
        glitch::collada::SEffect *effect, const char *platform, const char *technique,
        glitch::collada::CRootSceneNode *root);
    virtual boost::intrusive_ptr<glitch::video::CMaterial> createMaterial(
        const glitch::collada::CColladaDatabase &database, glitch::video::IVideoDriver *driver,
        glitch::collada::SMaterial *material, glitch::collada::CRootSceneNode *root);
    virtual boost::intrusive_ptr<glitch::scene::IMesh> createMorph(
        const glitch::collada::CColladaDatabase &database, glitch::video::IVideoDriver *driver,
        glitch::collada::SController *controller, glitch::collada::CRootSceneNode *root);
    virtual boost::intrusive_ptr<glitch::collada::CRootSceneNode> createScene(const glitch::collada::CColladaDatabase &database);
};

class CHijackWithFadeFactoy : public CLightFactory {
public:
    CHijackWithFadeFactoy();
    __attribute__((used)) virtual ~CHijackWithFadeFactoy() {}
    virtual boost::intrusive_ptr<glitch::video::CMaterialRenderer> createMaterialRenderer(
        const glitch::collada::CColladaDatabase &database, glitch::video::IVideoDriver *driver,
        glitch::collada::SEffect *effect, const char *platform, const char *technique,
        glitch::collada::CRootSceneNode *root);
};

// Replaces the water effect with the wave effect of the common profile.
boost::intrusive_ptr<glitch::video::CMaterialRenderer> CHijackWithFadeFactoy::createMaterialRenderer(
    const glitch::collada::CColladaDatabase &database, glitch::video::IVideoDriver *driver,
    glitch::collada::SEffect *effect, const char *platform, const char *technique,
    glitch::collada::CRootSceneNode *root)
{
    glitch::collada::CColladaDatabase common;
    if (strstr(platform, "rio_water")) {
        common = glitch::collada::CColladaDatabase("./_packRes/ProfileCommonHijack.bdae", 0);
        platform = "wave-fx";
        technique = common.getPlatform();
        effect = common.getEffect(platform);
    }
    return CLightFactory::createMaterialRenderer(database, driver, effect, platform, technique, root);
}
