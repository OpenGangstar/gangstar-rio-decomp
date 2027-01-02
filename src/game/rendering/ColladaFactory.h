#ifndef GANGSTAR_RIO_COLLADA_FACTORY_H
#define GANGSTAR_RIO_COLLADA_FACTORY_H

// The factory of the engine's Collada loader, with all virtual functions in the order of retail's vtable (184 bytes).
// Names and parameters come from the symbols that the vtable names. Return types are not part of them: those written here are
// read from the matched overrides, bool where retail's function only returns 0 or 1. Where no file of the game overrides
// or calls the function, the type stands as void and is unknown.
//
// The including file defines boost::intrusive_ptr and the classes that it uses.

namespace boost {
template <class T> class intrusive_ptr;
}

namespace std {
template <class T> struct char_traits;
template <class T, class Traits, class Allocator> class basic_string;
}

namespace glitch {

namespace memory {
enum E_MEMORY_HINT { EMH_DEFAULT = 0 };
}

namespace core {
template <class T, memory::E_MEMORY_HINT Hint> class SAllocator;
}

namespace res {
template <class T> struct vector;
struct String;
}

namespace video {
class CMaterial;
class CMaterialRenderer;
class ITexture;
class IVideoDriver;
}

namespace collada {

class CColladaDatabase;
class CMesh;
class CRootSceneNode;
class IMesh;
class SEffectList;
class SEffectTechniqueMap;
class SPlatformTechniqueMap;
struct SCamera;
struct SController;
struct SCoronas;
struct SEffect;
struct SEmitter;
struct SForce;
struct SGeometry;
struct SGNPSEmitter;
struct SImage;
struct SInstanceMaterial;
struct SInstanceModularSkin;
struct SLibraryAnimationClips;
struct SLight;
struct SMaterial;
class SNode;
struct SRenderStatesProgrammable;
template <class T> struct SPass;
template <class T> struct STechnique;

// The meaning of the members is unknown.
struct SBufferConfig {
    SBufferConfig(int unknown_00, bool unknown_04, int unknown_08)
        : unknown_00(unknown_00), unknown_04(unknown_04), unknown_08(unknown_08)
    {
    }

    int unknown_00;
    bool unknown_04;
    int unknown_08;
};

class CColladaFactory {
public:
    typedef std::basic_string<char, std::char_traits<char>, core::SAllocator<char, memory::EMH_DEFAULT> > CompilerOptions;
    typedef SPass<SRenderStatesProgrammable> ProgrammablePass;

    explicit CColladaFactory(bool unknown_04) : unknown_04(unknown_04) {}
    virtual ~CColladaFactory();
    virtual void createAnimator(const CColladaDatabase &database, SLibraryAnimationClips *clips);
    virtual void createAnimator(const CColladaDatabase &database);
    virtual void createLight(const CColladaDatabase &database, SLight *light);
    virtual bool useImageIDAsTextureHashName(const CColladaDatabase &database, SImage *image);
    virtual boost::intrusive_ptr<video::ITexture> createImage(const CColladaDatabase &database,
                                                              video::IVideoDriver *driver, SImage *image);
    virtual void getAdditionalEffects(const CColladaDatabase &database, SEffect *effect, SEffectList &effects);
    virtual void getEffectName(const CColladaDatabase &database, const char *file, const char *name);
    virtual void getEffectPlatform(const CColladaDatabase &database, SEffect *effect, SPlatformTechniqueMap &techniques);
    virtual void getEffectPlatformTechniqueMap(const CColladaDatabase &database, SEffect *effect,
                                               SPlatformTechniqueMap &platforms, SEffectTechniqueMap &techniques);
    virtual void createMaterialRenderer(const CColladaDatabase &database, video::IVideoDriver *driver, SEffect *effect,
                                        CRootSceneNode *root);
    virtual boost::intrusive_ptr<video::CMaterialRenderer> createMaterialRenderer(
        const CColladaDatabase &database, video::IVideoDriver *driver, SEffect *effect, const char *platform,
        const char *technique, CRootSceneNode *root);
    virtual boost::intrusive_ptr<video::CMaterial> createMaterial(const CColladaDatabase &database,
                                                                  video::IVideoDriver *driver, SMaterial *material,
                                                                  CRootSceneNode *root);
    virtual void createMaterial(const CColladaDatabase &database, video::IVideoDriver *driver,
                                const boost::intrusive_ptr<video::CMaterialRenderer> &renderer, SMaterial *material,
                                CRootSceneNode *root);
    virtual void createMaterialVertexAttributeMap(const CColladaDatabase &database, SInstanceMaterial *instance,
                                                  const boost::intrusive_ptr<IMesh> &mesh,
                                                  const boost::intrusive_ptr<video::CMaterial> &material,
                                                  unsigned int index, bool unknown);
    virtual SBufferConfig getVertexBufferConfig(const CColladaDatabase &database, SGeometry *geometry);
    virtual SBufferConfig getIndexBufferConfig(const CColladaDatabase &database, SGeometry *geometry);
    virtual bool isSharingMeshBuffers(const CColladaDatabase &database, SGeometry *geometry);
    virtual bool isSharingSkinningBuffer(const CColladaDatabase &database, SController *controller);
    virtual bool isSharingMorphingBuffer(const CColladaDatabase &database, SController *controller);
    virtual boost::intrusive_ptr<CMesh> createGeometry(const CColladaDatabase &database, video::IVideoDriver *driver,
                                                       SGeometry *geometry);
    virtual boost::intrusive_ptr<IMesh> createMorph(const CColladaDatabase &database, video::IVideoDriver *driver,
                                                    SController *controller, CRootSceneNode *root);
    virtual void createNode(const CColladaDatabase &database, SNode *node);
    virtual void createBillboard(const CColladaDatabase &database, SNode *node);
    virtual void createCameraNode(const CColladaDatabase &database, SCamera *camera);
    virtual void createMeshNode(const CColladaDatabase &database, const boost::intrusive_ptr<IMesh> &mesh, void *unknown);
    virtual void createSkinNode(const CColladaDatabase &database, const boost::intrusive_ptr<IMesh> &mesh, void *unknown);
    virtual void createModularSkinNode(const CColladaDatabase &database, const boost::intrusive_ptr<IMesh> &mesh,
                                       void *unknown);
    virtual boost::intrusive_ptr<CRootSceneNode> createScene(const CColladaDatabase &database);
    virtual void createSkin(const CColladaDatabase &database, video::IVideoDriver *driver, SController *controller,
                            CRootSceneNode *root);
    virtual void createLodSelector(const CColladaDatabase &database, SController *controller, CRootSceneNode *root);
    virtual void createModularSkin(const CColladaDatabase &database, SInstanceModularSkin *skin, CRootSceneNode *root);
    virtual void createCoronas(const CColladaDatabase &database, video::IVideoDriver *driver, SCoronas *coronas,
                               CRootSceneNode *root);
    virtual void createGlitchNewParticleSystem(const CColladaDatabase &database, video::IVideoDriver *driver,
                                               SGNPSEmitter *emitter, res::vector<res::String> *names,
                                               CRootSceneNode *root);
    virtual void createParticleSystem(const CColladaDatabase &database, video::IVideoDriver *driver, SEmitter *emitter,
                                      res::vector<res::String> *names, CRootSceneNode *root);
    virtual void createParticleSystemGravityForce(const CColladaDatabase &database, SForce *force);
    virtual void createParticleSystemWindForce(const CColladaDatabase &database, SForce *force);
    virtual void createParticleSystemDeflectorForce(const CColladaDatabase &database, SForce *force);
    virtual void createParticleSystemVortexForce(const CColladaDatabase &database, SForce *force);
    virtual void getExternalLightSceneNode(const CColladaDatabase &database,
                                           const boost::intrusive_ptr<const video::CMaterial> &material,
                                           unsigned short parameter, unsigned int index, const char *name);
    virtual void getExternalLightSceneNode(const CColladaDatabase &database,
                                           const boost::intrusive_ptr<const video::CMaterialRenderer> &renderer,
                                           unsigned short parameter, unsigned int index, const char *name);
    virtual void getShaderCompilerOptions(const CColladaDatabase &database, SEffect &effect,
                                          STechnique<ProgrammablePass> &technique, ProgrammablePass &pass,
                                          CompilerOptions &vertexOptions, CompilerOptions &fragmentOptions);
    virtual bool getCreateAndAddAnimatorsForExternEmitters();

private:
    bool unknown_04;
};

}
}

#endif
