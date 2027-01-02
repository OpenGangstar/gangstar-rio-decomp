#ifndef GANGSTAR_RIO_CSCENE_MANAGER_H
#define GANGSTAR_RIO_CSCENE_MANAGER_H

// The engine's scene manager with all virtual functions in the order of retail's vtable (200 bytes, two virtual bases).
// Names and parameters come from the symbols that the vtable names. Return types are not part of them: void stands where
// the type is unknown. The enumerators are placeholders, no file of the game uses them.
//
// The including file defines io::IAttributeExchangingObject, core::vector3d and boost::intrusive_ptr.

namespace std {
template <class T, class Allocator> class vector;
}

namespace glitch {

namespace core {
template <class T, memory::E_MEMORY_HINT Hint> class SAllocator;
}

namespace video {
class CMaterial;
class IVideoDriver;
}

namespace io {
class IFileSystem;
class IReadFile;
class IWriteFile;
}

namespace gui {
class ICursorControl;
class IGUIEnvironment;
}

namespace scene {

class ICuller;
class IMeshCache;
class ISceneNode;
class ISceneUserDataSerializer;
struct dummy_to_cause_error;
enum E_SCENE_NODE_RENDER_PASS { ESNRP_UNKNOWN = 0 };
enum E_SCENE_NODE_TYPE { ESNT_UNKNOWN = 0 };

// Retail has the vtable of this class. It is the first base: its two functions come before those of CSceneManager.
class INodeRegisterer {
public:
    virtual ~INodeRegisterer() {}
    virtual void registerNode(ISceneNode *node, const void *data, const boost::intrusive_ptr<video::CMaterial> &material,
                              void *renderData, E_SCENE_NODE_RENDER_PASS pass, const core::vector3d<float> *position,
                              int layer) = 0;
};

class CSceneManager : public INodeRegisterer, public virtual io::IAttributeExchangingObject {
public:
    typedef std::vector<boost::intrusive_ptr<ISceneNode>,
                        core::SAllocator<boost::intrusive_ptr<ISceneNode>, memory::EMH_DEFAULT> > SceneNodeList;

    CSceneManager(const boost::intrusive_ptr<video::IVideoDriver> &driver,
                  const boost::intrusive_ptr<io::IFileSystem> &fileSystem, const boost::intrusive_ptr<ICuller> &culler,
                  const boost::intrusive_ptr<gui::ICursorControl> &cursorControl,
                  const boost::intrusive_ptr<IMeshCache> &meshCache,
                  const boost::intrusive_ptr<gui::IGUIEnvironment> &gui);
    virtual ~CSceneManager();
    virtual void registerNode(ISceneNode *node, const void *data, const boost::intrusive_ptr<video::CMaterial> &material,
                              void *renderData, E_SCENE_NODE_RENDER_PASS pass, const core::vector3d<float> *position,
                              int layer);
    virtual void serializeAttributes(io::IAttributes *out, io::SAttributeReadWriteOptions *options) const;
    virtual void deserializeAttributes(io::IAttributes *in, io::SAttributeReadWriteOptions *options);
    virtual void getSceneNodeFromId(int id, const boost::intrusive_ptr<ISceneNode> &start);
    virtual void getSceneNodeFromUID(const char *uid, const boost::intrusive_ptr<ISceneNode> &start);
    virtual void getSceneNodeFromName(const char *name, const boost::intrusive_ptr<ISceneNode> &start);
    virtual void getSceneNodeFromType(E_SCENE_NODE_TYPE type, const boost::intrusive_ptr<ISceneNode> &start);
    virtual void getSceneNodesFromType(E_SCENE_NODE_TYPE type, SceneNodeList &nodes,
                                       const boost::intrusive_ptr<ISceneNode> &start);
    virtual void registerNodeForRendering(dummy_to_cause_error *unused, ISceneNode *node,
                                          const boost::intrusive_ptr<video::CMaterial> &material, void *renderData,
                                          E_SCENE_NODE_RENDER_PASS pass, const core::vector3d<float> *position,
                                          int layer);
    virtual void registerSceneNodes(const boost::intrusive_ptr<ISceneNode> &root);
    virtual void registerSceneNodes(const SceneNodeList &roots);
    virtual void registerSceneNodesCompile(const boost::intrusive_ptr<ISceneNode> &root);
    virtual void registerSceneNodesCompile(const SceneNodeList &roots);
    virtual void drawAll(const SceneNodeList &roots, bool unknown, bool unknown2);
    virtual void drawAll(const boost::intrusive_ptr<ISceneNode> &root, bool unknown, bool unknown2);
    virtual void drawInit(video::IVideoDriver *driver);
    virtual void setupCamera();
    virtual void renderLists(video::IVideoDriver *driver, bool unknown);
    virtual void renderListsCompile(video::IVideoDriver *driver);
    virtual void drawShadowReceivers();
    virtual void update(float time, bool force);
    virtual void clear();
    virtual void addSceneNode(const char *type, ISceneNode *parent);
    virtual void saveScene(const char *file, ISceneUserDataSerializer *serializer);
    virtual void saveScene(const boost::intrusive_ptr<io::IWriteFile> &file, ISceneUserDataSerializer *serializer);
    virtual void loadScene(const char *file, ISceneUserDataSerializer *serializer);
    virtual void loadScene(const boost::intrusive_ptr<io::IReadFile> &file, ISceneUserDataSerializer *serializer);

    ISceneNode *getRootSceneNode() { return root.operator->(); }

    boost::intrusive_ptr<ISceneNode> root;
    unsigned char unknown_008[8];
    video::IVideoDriver *driver;
    unsigned char unknown_014[4];
    char fileSystem[4];    // An intrusive_ptr<io::IFileSystem>.
    char gui[4];           // An intrusive_ptr<gui::IGUIEnvironment>.
    char cursorControl[4]; // An intrusive_ptr<gui::ICursorControl>.
    unsigned char unknown_024[228];
    char meshCache[4]; // An intrusive_ptr<IMeshCache>.
    unsigned char unknown_10c[52];
};

}
}

#endif
