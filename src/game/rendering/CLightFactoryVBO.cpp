// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// The class views follow CLightFactory.cpp.
extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);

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
struct SGeometry;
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

// The meaning of the members is unknown.
struct BufferConfig {
    BufferConfig(int unknown_00, bool unknown_04, int unknown_08)
        : unknown_00(unknown_00), unknown_04(unknown_04), unknown_08(unknown_08)
    {
    }

    int unknown_00;
    bool unknown_04;
    int unknown_08;
};

class CLightFactoryVBO : public CLightFactory {
public:
    CLightFactoryVBO() : CLightFactory(false) {}
    __attribute__((used)) virtual ~CLightFactoryVBO() {}
    virtual BufferConfig getVertexBufferConfig(const glitch::collada::CColladaDatabase &database,
                                               glitch::collada::SGeometry *geometry);
    virtual BufferConfig getIndexBufferConfig(const glitch::collada::CColladaDatabase &database,
                                              glitch::collada::SGeometry *geometry);

    __attribute__((used)) static CLightFactoryVBO *getInstance()
    {
        static CLightFactoryVBO sLightFactory;
        return &sLightFactory;
    }
};

BufferConfig CLightFactoryVBO::getVertexBufferConfig(const glitch::collada::CColladaDatabase &,
                                                     glitch::collada::SGeometry *)
{
    return BufferConfig(0, false, 6);
}

BufferConfig CLightFactoryVBO::getIndexBufferConfig(const glitch::collada::CColladaDatabase &,
                                                    glitch::collada::SGeometry *)
{
    return BufferConfig(0, false, 6);
}
