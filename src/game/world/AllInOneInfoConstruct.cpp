// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// AllInOneInfo::Construct, which builds the shared character scene of a definition. It is apart from AllInOneInfo.cpp
// because it needs the layouts of the scene and animation classes. Partial layouts; most member names are inferred.

extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);

void CustomFree(void *memory, int type);

namespace glitch {

// Retail reaches the counter in one step from a virtual base, as for a second base class.
class ReferenceCounter {
public:
    void grab() const { __sync_add_and_fetch(&references, 1); }

protected:
    mutable int references;
};

class IReferenceCounted : public ReferenceCounter {
public:
    virtual ~IReferenceCounted();
    virtual void onDelete();
    void drop() const
    {
        if (__sync_sub_and_fetch(&references, 1) == 0) {
            const_cast<IReferenceCounted *>(this)->onDelete();
            delete this;
        }
    }
};

inline void intrusive_ptr_release(const IReferenceCounted *object) { object->drop(); }

class IUserData {
public:
    virtual ~IUserData() {}
    virtual void grab() = 0;
    virtual void drop() = 0;
};

}

namespace boost {

template <class T>
class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
    intrusive_ptr(T *pointer) : px(pointer)
    {
        if (px)
            px->grab();
    }
    intrusive_ptr(const intrusive_ptr &other) : px(other.px)
    {
        if (px)
            px->grab();
    }
    template <class U>
    intrusive_ptr(const intrusive_ptr<U> &other) : px(other.get())
    {
        if (px)
            px->grab();
    }
    ~intrusive_ptr()
    {
        if (px)
            intrusive_ptr_release(px);
    }
    intrusive_ptr &operator=(const intrusive_ptr &other)
    {
        intrusive_ptr(other).swap(*this);
        return *this;
    }
    template <class U>
    intrusive_ptr &operator=(const intrusive_ptr<U> &other)
    {
        intrusive_ptr(other).swap(*this);
        return *this;
    }
    T *get() const { return px; }
    // As in Boost: the block order and frequencies of retail need this form of the test.
    typedef T *intrusive_ptr::*unspecified_bool_type;
    operator unspecified_bool_type() const { return px == 0 ? 0 : &intrusive_ptr::px; }
    T *operator->() const
    {
        if (!px)
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__, "px != 0");
        return px;
    }
    void swap(intrusive_ptr &other)
    {
        T *old = px;
        px = other.px;
        other.px = old;
    }

private:
    T *px;
};

}

template <typename T>
class GameAllocator {
};

namespace __gnu_cxx {

template <class Iterator, class Container>
class __normal_iterator {
public:
    explicit __normal_iterator(const Iterator &current) : current(current) {}

private:
    Iterator current;
};

}

namespace std {

// The storage has a destructor of its own, as in libstdc++.
template <typename T, typename Alloc>
class _Vector_base {
public:
    _Vector_base() : first(0), last(0), endOfStorage(0) {}
    ~_Vector_base()
    {
        if (first)
            CustomFree(first, 0);
    }

protected:
    T *first;
    T *last;
    T *endOfStorage;
};

inline void _Destroy(const char **, const char **) {}

template <class T>
inline void _Destroy(T *first, T *last)
{
    for (; first != last; ++first)
        first->~T();
}

template <typename T, typename Alloc>
class vector : protected _Vector_base<T, Alloc> {
public:
    typedef __gnu_cxx::__normal_iterator<T *, vector> iterator;

    ~vector() { _Destroy(this->first, this->last); }
    unsigned int size() const { return this->last - this->first; }
    T &operator[](unsigned int index) { return this->first[index]; }
    const T &operator[](unsigned int index) const { return this->first[index]; }
    T &back() { return *(this->last - 1); }
    void push_back(const T &value);
    void resize(unsigned int count, T value = T())
    {
        if (count < size())
            _M_erase_at_end(this->first + count);
        else
            _M_fill_insert(iterator(this->last), count - size(), value);
    }

private:
    void _M_erase_at_end(T *position)
    {
        _Destroy(position, this->last);
        this->last = position;
    }
    void _M_fill_insert(iterator position, unsigned int count, const T &value);
};

// Partial declaration of the reference-counted string.
template <class T> struct char_traits;
template <class T, class Traits, class Alloc>
class basic_string {
public:
    unsigned int size() const { return reinterpret_cast<const unsigned int *>(text)[-3]; }
    bool empty() const { return size() == 0; }
    const T *c_str() const { return text; }

private:
    T *text;
};

}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

namespace glitch {

namespace video {
class IVideoDriver;
}

namespace scene {
class ISceneNode : public virtual IReferenceCounted {
public:
    virtual void slot_00();
    virtual void slot_04();
    virtual void slot_08();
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
    virtual void setVisible(bool visible);
    virtual void slot_58();
    virtual void slot_5c();
    virtual void slot_60();
    virtual void slot_64();
    virtual void slot_68();
    virtual void slot_6c();
    virtual void slot_70();
    virtual void slot_74();
    virtual void slot_78();
    virtual void remove();

    boost::intrusive_ptr<ISceneNode> getSceneNodeFromName(const char *name);
    boost::intrusive_ptr<ISceneNode> getSceneNodeFromUID(const char *uid);
    void setUserData(IUserData *data)
    {
        if (data)
            data->grab();
        IUserData *old = userData;
        userData = data;
        if (old)
            old->drop();
    }

private:
    unsigned char unknown_04[248];
    IUserData *userData;
};
}

namespace collada {

class ISceneNodeAnimator;

class CResFile : public IReferenceCounted {
};

class CRootSceneNode : public scene::ISceneNode {
};

class CColladaFactory {
public:
    virtual ~CColladaFactory();
};

class CColladaDatabase {
public:
    CColladaDatabase(const char *file, CColladaFactory *factory);
    CColladaDatabase(const CColladaDatabase &other)
        : file(other.file), factory(other.factory), unknown_08(0), unknown_0c(0), unknown_10(0)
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
        file.swap(other.file);
        CColladaFactory *oldFactory = factory;
        factory = other.factory;
        other.factory = oldFactory;
    }
    bool isLoaded() const { return file; }

    boost::intrusive_ptr<CRootSceneNode> constructScene(video::IVideoDriver *driver, unsigned int flags) const;

private:
    boost::intrusive_ptr<CResFile> file;
    CColladaFactory *factory;
    int unknown_08;
    int unknown_0c;
    int unknown_10;
};

}
}

typedef boost::intrusive_ptr<glitch::scene::ISceneNode> SceneNodePointer;

class CLightFactory : public glitch::collada::CColladaFactory {
public:
    CLightFactory(bool unknown_1 = false);
    virtual ~CLightFactory();

    static CLightFactory *getInstance()
    {
        static CLightFactory sLightFactory;
        return &sLightFactory;
    }

private:
    bool unknown_04;
};

class CustomSceneNodeAnimatorTrackBlender {
public:
    static void createFilter(glitch::collada::ISceneNodeAnimator *animator, int type,
                             const std::vector<const char *, GameAllocator<const char *> > &nodes, int filter);
};

class GS3DStuff {
public:
    static glitch::scene::ISceneNode *FindAMesh(glitch::scene::ISceneNode *node);
};

class SceneAnimationSet {
public:
    ~SceneAnimationSet();
    void setAnimDataBaseId(int id);

private:
    int unknown_00[17];
};

class AnimatorTree {
public:
    ~AnimatorTree();
    void createTree(glitch::scene::ISceneNode *node, SceneAnimationSet *animations);
    glitch::collada::ISceneNodeAnimator *getTrackBlender() const;

private:
    int unknown_00[4];
};

// A character mesh in its six levels of detail.
struct LodMesh {
    struct Level {
        SceneNodePointer node;
        glitch::scene::ISceneNode *mesh;
    };

    Level levels[6];
};

class AnimationInfo : public glitch::IUserData {
public:
    virtual void grab();
    virtual void drop();

    int unknown_04[6];
    SceneAnimationSet *animations;
    AnimatorTree *animators;
    int type;
};

// The names of the scene nodes for the six levels of detail of a mesh.
struct MeshInfo {
    GameString names[6];
};

class AllInOneDefinition {
public:
    const char *file;
    int type;
    int unknown_08[3];
    glitch::collada::CColladaDatabase database;
    std::vector<MeshInfo, GameAllocator<MeshInfo> > meshes;
};

// In retail the class probably derives from glitch::IUserData.
class AllInOneInfo {
public:
    virtual ~AllInOneInfo();
    virtual void grab();
    virtual void drop();
    void Construct(AllInOneDefinition &definition);

private:
    bool inUse;
    glitch::scene::ISceneNode *shadowNode;
    SceneNodePointer node;
    SceneAnimationSet animations;
    AnimatorTree animators;
    std::vector<LodMesh, GameAllocator<LodMesh> > meshes;
    AnimationInfo animationInfo;
};

typedef std::vector<const char *, GameAllocator<const char *> > NodeNames;

glitch::video::IVideoDriver *GetVideoDriver();

void AllInOneInfo::Construct(AllInOneDefinition &definition)
{
    if (!definition.database.isLoaded())
        definition.database = glitch::collada::CColladaDatabase(definition.file, CLightFactory::getInstance());
    inUse = false;
    node = definition.database.constructScene(GetVideoDriver(), 3);
    node->setUserData(&animationInfo);
    animationInfo.type = definition.type;
    animations.setAnimDataBaseId(definition.type);
    animators.createTree(node.get(), &animations);

    glitch::collada::ISceneNodeAnimator *blender = animators.getTrackBlender();
    if (blender) {
        NodeNames upperBody;
        upperBody.push_back("Bip01_Head-node");
        upperBody.push_back("Bip01_L_Clavicle-node");
        upperBody.push_back("Bip01_L_Forearm-node");
        upperBody.push_back("Bip01_L_Hand-node");
        upperBody.push_back("Bip01_L_UpperArm-node");
        upperBody.push_back("Bip01_Neck-node");
        upperBody.push_back("Bip01_R_Clavicle-node");
        upperBody.push_back("Bip01_R_Forearm-node");
        upperBody.push_back("Bip01_R_Hand-node");
        upperBody.push_back("Bip01_R_UpperArm-node");
        NodeNames upperBodyAndSpine;
        upperBodyAndSpine.push_back("Bip01_Head-node");
        upperBodyAndSpine.push_back("Bip01_L_Clavicle-node");
        upperBodyAndSpine.push_back("Bip01_L_Forearm-node");
        upperBodyAndSpine.push_back("Bip01_L_Hand-node");
        upperBodyAndSpine.push_back("Bip01_L_UpperArm-node");
        upperBodyAndSpine.push_back("Bip01_Neck-node");
        upperBodyAndSpine.push_back("Bip01_R_Clavicle-node");
        upperBodyAndSpine.push_back("Bip01_R_Forearm-node");
        upperBodyAndSpine.push_back("Bip01_R_Hand-node");
        upperBodyAndSpine.push_back("Bip01_R_UpperArm-node");
        upperBodyAndSpine.push_back("Bip01_Spine-node");
        upperBodyAndSpine.push_back("Bip01_Spine1-node");
        NodeNames rightArm;
        rightArm.push_back("Bip01_R_Clavicle-node");
        rightArm.push_back("Bip01_R_Forearm-node");
        rightArm.push_back("Bip01_R_Hand-node");
        NodeNames arms;
        arms.push_back("Bip01_L_Clavicle-node");
        arms.push_back("Bip01_L_Forearm-node");
        arms.push_back("Bip01_L_Hand-node");
        arms.push_back("Bip01_R_Clavicle-node");
        arms.push_back("Bip01_R_Forearm-node");
        arms.push_back("Bip01_R_Hand-node");
        NodeNames all;
        NodeNames none;
        if (definition.type == 0) {
            CustomSceneNodeAnimatorTrackBlender::createFilter(blender, 0, upperBody, 2);
            CustomSceneNodeAnimatorTrackBlender::createFilter(blender, 0, upperBodyAndSpine, 4);
            CustomSceneNodeAnimatorTrackBlender::createFilter(blender, 0, rightArm, 8);
            CustomSceneNodeAnimatorTrackBlender::createFilter(blender, 0, arms, 16);
            CustomSceneNodeAnimatorTrackBlender::createFilter(blender, 0, all, 1);
            CustomSceneNodeAnimatorTrackBlender::createFilter(blender, 0, none, 32);
        }
        if (definition.type == 1) {
            CustomSceneNodeAnimatorTrackBlender::createFilter(blender, 1, upperBody, 2);
            CustomSceneNodeAnimatorTrackBlender::createFilter(blender, 1, upperBodyAndSpine, 4);
            CustomSceneNodeAnimatorTrackBlender::createFilter(blender, 1, rightArm, 8);
            CustomSceneNodeAnimatorTrackBlender::createFilter(blender, 1, arms, 16);
            CustomSceneNodeAnimatorTrackBlender::createFilter(blender, 1, all, 1);
            CustomSceneNodeAnimatorTrackBlender::createFilter(blender, 1, none, 32);
        }
        if (definition.type == 2) {
            CustomSceneNodeAnimatorTrackBlender::createFilter(blender, 2, all, 2);
            CustomSceneNodeAnimatorTrackBlender::createFilter(blender, 2, all, 4);
            CustomSceneNodeAnimatorTrackBlender::createFilter(blender, 2, all, 8);
            CustomSceneNodeAnimatorTrackBlender::createFilter(blender, 2, all, 16);
            CustomSceneNodeAnimatorTrackBlender::createFilter(blender, 2, all, 1);
            CustomSceneNodeAnimatorTrackBlender::createFilter(blender, 2, all, 32);
        }
    }

    animationInfo.animations = &animations;
    animationInfo.animators = &animators;
    for (unsigned int i = 0; i < definition.meshes.size(); ++i) {
        const MeshInfo &names = definition.meshes[i];
        for (int level = 0; level < 6; ++level) {
            const GameString &name = names.names[level];
            if (name.empty())
                continue;
            SceneNodePointer mesh(node->getSceneNodeFromName(name.c_str()).get());
            if (!mesh)
                continue;
            mesh->setVisible(false);
            mesh->remove();
            if (level == 0)
                meshes.resize(meshes.size() + 1);
            LodMesh &lodMesh = meshes.back();
            lodMesh.levels[level].node = mesh;
            lodMesh.levels[level].mesh = GS3DStuff::FindAMesh(mesh.get());
        }
    }
    shadowNode = node->getSceneNodeFromUID("shadow-node").get();
}
