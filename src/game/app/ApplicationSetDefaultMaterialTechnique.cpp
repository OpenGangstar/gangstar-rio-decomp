// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Application::setDefaultMaterialTechnique selects the technique "default" of the first material of a node.
// Member names are inferred from use; unknown_ members are padding.

extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);

namespace std {

template <typename Char>
struct char_traits;

template <typename T>
class allocator;

template <typename Char, typename Traits, typename Alloc>
class basic_string {
public:
    basic_string(const basic_string &other);
    ~basic_string();
    const Char *c_str() const { return data; }

private:
    Char *data;
};

typedef basic_string<char, char_traits<char>, allocator<char> > string;

}

namespace boost {

template <class T>
class intrusive_ptr {
public:
    intrusive_ptr(const intrusive_ptr &other);
    ~intrusive_ptr()
    {
        if (px)
            intrusive_ptr_release(px);
    }

    T *get() const { return px; }
    T *operator->() const
    {
        if (!px)
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__,
                      "px != 0");
        return px;
    }

private:
    T *px;
};

}

namespace glitch {

class IReferenceCounted {
public:
    virtual ~IReferenceCounted();
    virtual void onDelete();

    mutable int references;
};

inline void intrusive_ptr_release(const IReferenceCounted *object)
{
    if (__sync_sub_and_fetch(&object->references, 1) == 0) {
        const_cast<IReferenceCounted *>(object)->onDelete();
        delete object;
    }
}

namespace video {

class CMaterialRenderer {
public:
    unsigned char getTechniqueID(const char *name) const;
};

class CMaterial {
public:
    ~CMaterial();
    void removeFromRootSceneNode() const;

    mutable int references;
    boost::intrusive_ptr<CMaterialRenderer> renderer;
    unsigned char technique;
};

void intrusive_ptr_release(const CMaterialRenderer *renderer);

// The repeated null tests here and in the release of a node fold away. They only change how often GCC expects the
// releases, and with that the order of the blocks; their form in the original is not known.
inline void intrusive_ptr_release(const CMaterial *material)
{
    if (material) {
        if (material->references == 2)
            material->removeFromRootSceneNode();
        if (__sync_sub_and_fetch(&material->references, 1) != 0 || !material)
            return;
        delete material;
    }
}

}

namespace scene {

class ISceneNode;

inline void intrusive_ptr_release(const ISceneNode *object);

class ISceneNode : public virtual IReferenceCounted {
public:
    virtual void unknown_v000(); virtual void unknown_v004(); virtual void unknown_v008();
    virtual void unknown_v00c(); virtual void unknown_v010(); virtual void unknown_v014();
    virtual void unknown_v018(); virtual void unknown_v01c(); virtual void unknown_v020();
    virtual void unknown_v024(); virtual void unknown_v028(); virtual void unknown_v02c();
    virtual void unknown_v030(); virtual void unknown_v034(); virtual void unknown_v038();
    virtual void unknown_v03c(); virtual void unknown_v040(); virtual void unknown_v044();
    virtual void unknown_v048(); virtual void unknown_v04c(); virtual void unknown_v050();
    virtual void unknown_v054(); virtual void unknown_v058(); virtual void unknown_v05c();
    virtual void unknown_v060(); virtual void unknown_v064(); virtual void unknown_v068();
    virtual void unknown_v06c(); virtual void unknown_v070(); virtual void unknown_v074();
    virtual void unknown_v078(); virtual void unknown_v07c(); virtual void unknown_v080();
    virtual void unknown_v084(); virtual void unknown_v088();
    virtual boost::intrusive_ptr<video::CMaterial> getMaterial(unsigned int index);

    boost::intrusive_ptr<ISceneNode> getSceneNodeFromUID(const char *uid);
};

// Name inferred. A pointer of another class than the one of the temporary keeps the second null test of the node.
class CMeshSceneNode : public ISceneNode {
};

inline void intrusive_ptr_release(const ISceneNode *object)
{
    const IReferenceCounted *const counted = object;
    if (__sync_sub_and_fetch(&counted->references, 1) == 0 && object) {
        const_cast<IReferenceCounted *>(counted)->onDelete();
        delete counted;
    }
}

}

}

// Retail holds a shared copy of this member. With the instance GCC expands it here only after it has estimated the
// branches.
template glitch::video::CMaterialRenderer *boost::intrusive_ptr<glitch::video::CMaterialRenderer>::operator->() const;

class Application {
public:
    static void setDefaultMaterialTechnique(boost::intrusive_ptr<glitch::scene::ISceneNode> root, std::string nodeUid);
};

void Application::setDefaultMaterialTechnique(boost::intrusive_ptr<glitch::scene::ISceneNode> root,
                                              std::string nodeUid)
{
    glitch::scene::CMeshSceneNode *node =
        static_cast<glitch::scene::CMeshSceneNode *>(root->getSceneNodeFromUID(nodeUid.c_str()).get());
    if (!node)
        return;
    glitch::video::CMaterial *material = node->getMaterial(0).get();
    if (!material)
        return;
    const int technique = material->renderer->getTechniqueID("default");
    if (technique != 0xff)
        material->technique = technique;
}
