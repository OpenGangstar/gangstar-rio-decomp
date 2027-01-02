// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// grabAllInOne takes an unused scene that holds the character mesh `name`, or creates one. It is adapted
// from gangstar-mv-decomp src/game/characters/Character.cpp; the classes follow AllInOneInfo.cpp.
//
// What decides the registers and the order of the blocks:
// - The loop over the six nodes is a do-while loop and the loop over the meshes a member of AllInOneInfo.
// - The mesh test is a positive condition without "continue", which GCC estimates at 27 instead of 47 percent.
// - The path that creates begins with a call, which balances the call of Unlock behind the "continue" in front of it.
//   So the mutex is in its own function, marked "used"; without that GCC expands it before the estimates.
// - Leaving with "break" from a block would make the path that creates count as a loop exit.

#include "../core/LibraryContainers.h"

void *operator new(size_t size, const char *file, int line, int hint);
inline void *operator new(size_t size, const char *file, int line, int hint)
{
    return CustomAlloc(size, file, line, hint);
}
extern "C" const char *strstr(const char *text, const char *part);
const char *stristr(const char *text, const char *part);
extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);

namespace glf {
enum MutexType { NORMAL, RECURSIVE };  // names inferred

class Mutex {
public:
    explicit Mutex(MutexType type);
    ~Mutex();
    void Lock();
    void Unlock();

private:
    int unknown_00[12];
};
}

namespace glitch {

int atomicAdd(int *value, int amount);

class ReferenceCounter {
public:
    void grab() const { atomicAdd(&references, 1); }

protected:
    mutable int references;
};

class IReferenceCounted : public ReferenceCounter {
public:
    virtual ~IReferenceCounted();
    virtual void onDelete();
};

void intrusive_ptr_release(const IReferenceCounted *object);
template <typename T>
inline void intrusive_ptr_add_ref(const T *object)
{
    object->grab();
}

class IUserData {
public:
    virtual ~IUserData() {}
    virtual void grab() = 0;
    virtual void drop() = 0;
};

}

namespace boost {

template <typename T>
class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
    // Retail calls this constructor here even for null.
    __attribute__((noinline)) intrusive_ptr(T *p) : px(p)
    {
        if (px != 0)
            intrusive_ptr_add_ref(px);
    }
    intrusive_ptr(const intrusive_ptr &other) : px(other.px)
    {
        if (px != 0)
            intrusive_ptr_add_ref(px);
    }
    ~intrusive_ptr()
    {
        if (px != 0)
            intrusive_ptr_release(px);
    }
    T *get() const { return px; }
    T *operator->() const
    {
// Retail keeps the failure path in line, unlike the other functions; the hint reproduces that.
        if (__builtin_expect(!px, 1))
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__,
                      "px != 0");
        return px;
    }

private:
    T *px;
};

}

namespace glitch {
namespace scene {

class ISceneNode;
typedef boost::intrusive_ptr<ISceneNode> SceneNodePointer;

// Partial layout.
class ISceneNode : public virtual IReferenceCounted {
public:
    virtual ~ISceneNode();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void unknown_10();
    virtual void unknown_14();
    virtual void unknown_18();
    virtual void unknown_1c();
    virtual void unknown_20();
    virtual void unknown_24();
    virtual void unknown_28();
    virtual void unknown_2c();
    virtual void unknown_30();
    virtual void unknown_34();
    virtual void unknown_38();
    virtual void unknown_3c();
    virtual void unknown_40();
    virtual void unknown_44();
    virtual void unknown_48();
    virtual void unknown_4c();
    virtual void unknown_50();
    virtual void setVisible(bool visible);
    virtual void unknown_58();
    virtual void unknown_5c();
    virtual void unknown_60();
    virtual void unknown_64();
    virtual void unknown_68();
    virtual void unknown_6c();
    virtual void addChild(const SceneNodePointer &child);
    virtual void unknown_74();
    virtual void unknown_78();
    virtual void remove();

    void setUserData(IUserData *data)
    {
        if (data)
            data->grab();
        IUserData *const old = userData;
        userData = data;
        if (old)
            old->drop();
    }
    void setFlag(unsigned int flag, bool on)
    {
        if (on)
            flags |= flag;
        else
            flags &= ~flag;
    }

private:
    unsigned char unknown_04[244];
    unsigned int flags;
    IUserData *userData;
};

}
}

typedef glitch::scene::SceneNodePointer SceneNodePointer;

class SceneAnimationSet {
public:
    SceneAnimationSet();
    ~SceneAnimationSet();

private:
    int unknown_00[17];
};

class AnimatorTree {
public:
    AnimatorTree();
    ~AnimatorTree();
    void reset();

private:
    int unknown_00[4];
};

// Six scene nodes with a value each; the meaning of the value is unknown.
struct AllInOneParts {
    struct Part {
        SceneNodePointer node;
        int unknown_04;
    };

    // Shows the nodes of the requested mesh and takes those of all the others out of the scene.
    static void select(glitch::scene::ISceneNode *node, int index, int selected)
    {
        if (!node)
            return;
        if (index == selected) {
            node->setVisible(true);
            node->setFlag(8192, true);
        } else {
            node->remove();
            node->setVisible(false);
            node->setFlag(8192, false);
        }
    }

    Part parts[6];
};

class CharacterAnimator {
public:
    class AnimationInfo : public glitch::IUserData {
    public:
        AnimationInfo() : unknown_04(0), unknown_0c(0), unknown_1c(0), unknown_20(0), unknown_24(-1) {}
        virtual void grab();
        virtual void drop();

        int unknown_04;
        AllInOneParts *parts;
        int unknown_0c;
        int unknown_10[3];
        int unknown_1c;
        int unknown_20;
        int unknown_24;
    };
};

class AllInOneDefinition;

// Partial layout; most names of the members are inferred.
class AllInOneInfo : public glitch::IUserData {
public:
    AllInOneInfo() { inUse = false; parentNode = 0; }
    virtual ~AllInOneInfo();
    virtual void grab();
    virtual void drop();
    void Construct(AllInOneDefinition &definition);

    // Name inferred; retail has no symbol for it.
    void selectMesh(int mesh)
    {
        for (unsigned int j = 0; j < this->parts.size(); ++j) {
            AllInOneParts &parts = this->parts[j];
            int k = 0;
            do {
                AllInOneParts::select(parts.parts[k].node.get(), j, mesh);
            } while (++k < 6);
        }
    }

    bool inUse;
    glitch::scene::ISceneNode *parentNode;
    SceneNodePointer node;
    SceneAnimationSet animations;
    AnimatorTree animators;
    std::vector<AllInOneParts, GameAllocator<AllInOneParts> > parts;
    CharacterAnimator::AnimationInfo animationInfo;
};

// Partial layout.
class AllInOneDefinition {
public:
    struct Mesh {
        const char *name;
        int unknown_04[5];
    };

    int findMesh(const char *name) const
    {
        for (unsigned int i = 0; i < meshes.size(); ++i) {
            if (stristr(name, meshes[i].name))
                return i;
        }
        return -1;
    }
    int findFree() const
    {
        const unsigned int count = infos.size();
        for (int i = 0; static_cast<unsigned int>(i) < count; ++i) {
            if (!infos[i]->inUse)
                return i;
        }
        return -1;
    }

    unsigned char unknown_00[16];
    glf::Mutex *mutex;
    unsigned char unknown_14[20];
    std::vector<Mesh, GameAllocator<Mesh> > meshes;
    std::vector<AllInOneInfo *, GameAllocator<AllInOneInfo *> > infos;
};

extern AllInOneDefinition gAllInOneDefinitions[16];

class SceneNodeManager {
public:
    static SceneNodeManager *getInstance();
    void reclaimGarbage(bool force);
};

class MutexLock {
public:
    explicit MutexLock(glf::Mutex &mutex) : mutex(mutex) { mutex.Lock(); }
    ~MutexLock() { mutex.Unlock(); }

private:
    glf::Mutex &mutex;
};

// Other users in the retail file keep the body of the destructor, so the cold path calls it.
template boost::intrusive_ptr<glitch::scene::ISceneNode>::~intrusive_ptr();

// The function and its name are inferred. "used": GCC expands it after the branch estimates, see above.
__attribute__((used)) static inline glf::Mutex &getReclaimMutex()
{
    static glf::Mutex s_mutex(glf::RECURSIVE);
    return s_mutex;
}

SceneNodePointer grabAllInOne(const char *name, bool create, bool)
{
    if (!strstr(name, "char_"))
        return 0;
    for (int i = 0; i < 16; ++i) {
        MutexLock lock(*gAllInOneDefinitions[i].mutex);
        const int mesh = gAllInOneDefinitions[i].findMesh(name);
        if (mesh >= 0) {
            int slot = gAllInOneDefinitions[i].findFree();
            if (slot < 0) {
                AllInOneDefinition &definition = gAllInOneDefinitions[i];
                std::vector<AllInOneInfo *, GameAllocator<AllInOneInfo *> > &infos = gAllInOneDefinitions[i].infos;
                if (!create)
                    continue;
                {
                    // The first attempt frees unused scene nodes and starts again.
                    static bool s_reclaiming;
                    MutexLock reclaimLock(getReclaimMutex());
                    if (!s_reclaiming) {
                        SceneNodeManager::getInstance()->reclaimGarbage(true);
                        s_reclaiming = true;
                        SceneNodePointer node = grabAllInOne(name, true, false);
                        s_reclaiming = false;
                        if (node.get())
                            return node;
                    }
                }
                slot = gAllInOneDefinitions[i].infos.size();
                infos.resize(slot + 1);
                AllInOneInfo *const created =
                    new ("../../project_vs2008/../sources_spec/Game/Gangstar/Character.cpp", 709, 1) AllInOneInfo();
                gAllInOneDefinitions[i].infos[slot] = created;
                created->Construct(definition);
            }
            AllInOneInfo *const info = gAllInOneDefinitions[i].infos[slot];
            info->selectMesh(mesh);
            AllInOneParts &parts = info->parts[mesh];
            for (int k = 0; k < 6; ++k) {
                if (parts.parts[k].node.get())
                    info->node->addChild(parts.parts[k].node);
            }
            parts.parts[0].node.get()->setUserData(info);
            info->inUse = true;
            info->animators.reset();
            info->animationInfo.parts = &info->parts[mesh];
            return info->node;
        }
    }
    return 0;
}
