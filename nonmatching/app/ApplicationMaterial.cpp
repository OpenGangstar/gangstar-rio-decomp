// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Round 8, one attempt: the external atomicSubtract and a release function for ISceneNode that converts once, as in the
// matched files of the unit, give the same 368 bytes (retail 388). Retail tests the node again after the release of its
// temporary reference, so the compiler did not know there that both tests are of the same value.
//
// setDefaultMaterialTechnique does not match: 376 bytes, retail 388 (368 before round 18). Retail tests the node
// again after its temporary reference is released, and orders the release blocks differently.
// A second null test in the release of the node (reference count zero && object) gives the block order of retail, but
// leaves that test in the code; the last two assertion blocks stay exchanged. Tried without effect: the declaration and
// condition forms here, casts of the node, explicit instantiation of the intrusive_ptr members, and other null tests.
// Round 9, two attempts, 372 bytes each: the counter of IReferenceCounted as a base class with external functions for
// the decrement, and in addition the assertion of intrusive_ptr as a conditional expression. VRP1 still knows after the
// release that the node is not null.
// Round 13, two attempts: "used" on the destructor, get(), operator-> and both release functions in 24 sets, and the
// null test in intrusive_ptr_release() instead of the destructor or in both (364 to 372 bytes). In retail the cold path
// of the release also returns to the second test, so nothing before the register allocation knew that both values are
// the same.
// Member names are inferred from use; unknown_ members are padding.
// Round 18, six attempts: 376 bytes, 85 instead of 78 of retail's 90 instructions agree.
//   - Vehicle::setupSceneNode is the only other retail function that tests a node again after the release of its
//     temporary reference. What gives the test here is a pointer of another class: the static_cast to a derived node is
//     a new name for GCC 4.4, so VRP1 does not connect it with the pointer of the temporary. The class is inferred;
//     only its type matters.
//   - The release tests "object" again behind the counter. The test folds after the branches are estimated and gives
//     retail's order of the release blocks.
//   - Open: retail has the test of "renderer" a second time behind "delete material" (three instructions), and the
//     assertion of "renderer" stands in front of that of "root". A derived material, about 50 forms of its release, of
//     operator->, and of the technique as a setter, and -fno-early-inlining do not change that.
// Round 15, two attempts: -finline-limit=300 and -fno-toplevel-reorder change nothing; 32 sets of release forms in the
// destructor and of instances of intrusive_ptr members give 364 to 384 bytes, at most 78 of 97 words.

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

inline void intrusive_ptr_release(const CMaterial *material)
{
    if (material->references == 2)
        material->removeFromRootSceneNode();
    if (__sync_sub_and_fetch(&material->references, 1) == 0)
        delete material;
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
