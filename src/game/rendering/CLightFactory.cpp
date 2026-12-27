// FLAGS: -fno-strict-aliasing
// Adapted from gangstar-mv-decomp, src/game/rendering/CGameFactory.cpp. Retail
// path: sources/Utils/CGameFactory.cpp. Only the virtual functions that this
// file defines or needs are declared, so the slot order is not modelled.

extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);

void *CustomAlloc(unsigned int size, const char *file, int line, int type);
inline void *operator new(unsigned int size, const char *file, int line, int type)
{
    return CustomAlloc(size, file, line, type);
}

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

class CCarMorphingMesh : public glitch::scene::IMesh {
public:
    CCarMorphingMesh(const glitch::collada::CColladaDatabase &database, glitch::video::IVideoDriver *driver,
                     glitch::collada::SController &controller, glitch::collada::CRootSceneNode *root);

private:
    unsigned char unknown_08[80];
};

class CLightFactory : public glitch::collada::CColladaFactory {
public:
    explicit CLightFactory(bool unknown);
    __attribute__((used)) virtual ~CLightFactory() {}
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

    __attribute__((used)) static CLightFactory *getInstance()
    {
        static CLightFactory sLightFactory(false);
        return &sLightFactory;
    }
};

using glitch::collada::CColladaFactory;

CLightFactory::CLightFactory(bool unknown)
    : CColladaFactory(unknown)
{
}

boost::intrusive_ptr<glitch::scene::IMesh> CLightFactory::createMorph(
    const glitch::collada::CColladaDatabase &database, glitch::video::IVideoDriver *driver,
    glitch::collada::SController *controller, glitch::collada::CRootSceneNode *root)
{
    return new ("e:\\HRP\\GangstarRio\\project_vs2008/../sources/Utils/CGameFactory.cpp", 246, 1)
        CCarMorphingMesh(database, driver, *controller, root);
}

boost::intrusive_ptr<glitch::collada::CRootSceneNode> CLightFactory::createScene(const glitch::collada::CColladaDatabase &database)
{
    return CColladaFactory::createScene(database);
}

boost::intrusive_ptr<glitch::video::CMaterial> CLightFactory::createMaterial(
    const glitch::collada::CColladaDatabase &database, glitch::video::IVideoDriver *driver,
    glitch::collada::SMaterial *material, glitch::collada::CRootSceneNode *root)
{
    return CColladaFactory::createMaterial(database, driver, material, root);
}

boost::intrusive_ptr<glitch::video::CMaterialRenderer> CLightFactory::createMaterialRenderer(
    const glitch::collada::CColladaDatabase &database, glitch::video::IVideoDriver *driver,
    glitch::collada::SEffect *effect, const char *platform, const char *technique,
    glitch::collada::CRootSceneNode *root)
{
    return CColladaFactory::createMaterialRenderer(database, driver, effect, platform, technique, root);
}

boost::intrusive_ptr<glitch::video::ITexture> CLightFactory::createImage(
    const glitch::collada::CColladaDatabase &database, glitch::video::IVideoDriver *driver,
    glitch::collada::SImage *image)
{
    boost::intrusive_ptr<glitch::video::ITexture> texture = CColladaFactory::createImage(database, driver, image);
    if (texture && texture->mipmapCount > 1) {
        texture->setMagFilter(glitch::video::ETFT_LINEAR);
        texture->setMinFilter(glitch::video::ETFT_LINEAR_MIPMAP_LINEAR);
        texture->setAnisotropy(4.0f);
    }
    return texture;
}
