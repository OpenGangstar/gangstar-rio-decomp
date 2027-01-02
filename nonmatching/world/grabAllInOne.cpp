// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Does not match yet: the size (2444 bytes) and all instructions agree, but 108 words differ, first at +0x24c (round 13).
// Before round 13: the size (2444 bytes) and all instructions agree, but 150 words name other registers, first at
// +0xc. Retail keeps the address of the global offset table, the mutex and the loop index in r5, r6 and r7; here they
// are in r7, r5 and r6.
// Round 12, two attempts. The register allocator colours these three in the order of their weighted uses (-fdump-rtl-ira,
// "Popping"). Here the outer loop runs 2.9 times per call in the estimate (880 against 306), so the mutex and the
// loop index outweigh the table address; in retail the table address comes first. A joined test
// "slot < 0 && !create" before the creation gives 2,396 bytes, a positive condition around the rest 2,440.
// Round 13, six attempts. The first part up to +0x24c now has the registers of retail. Weighted uses needed: table address,
// mutex, loop index, in this order. Two estimates give it (228, 200, 189):
// - The mesh test is a positive condition without "continue", which GCC estimates at 27 instead of 47 percent.
// - The test of `create` stays at 50 percent. With one "continue" alone it falls to 29, because the block of that
//   "continue" then also holds the call of Unlock (2424 bytes). The path that creates must begin with a call to balance
//   this, so the mutex is in its own function. Without "used" GCC expands it before the estimates (2424 bytes).
// - Leaving with "break" from a block gives 2472 bytes: without "continue" the path that creates counts as a loop exit, 97 percent.
// The rest is the loop over the meshes. Retail: first element of the parts r7, j r8, offset r9, first node r11, other nodes r7;
// behind the loop the pointer to the parts r7 and its offset r4. Here: r10, r7, r9, r8, r8, r4, r7. Here j (1164) and the pointer
// (170) are coloured first, in retail the nodes (944) come before j and the offset (42) before the pointer. Retail also compares
// the mesh with j in all six copies, here the first copy has the other order. "selected == index" changes nothing; a bool
// for the comparison outside the loop over the parts turns the other five copies round as well (108 words each).
// Round 24, 5 attempts. Adopted: the loop over the meshes is a member of AllInOneInfo. All six comparisons then have the order of
// retail, because the index gets a later SSA name than mesh. The registers stay, so the 108 words do too. Without effect on them:
// 1: select() with other parameter types, its body in the loop, the reference to the parts (without it 2,528 bytes, a pointer
// 2,424). 2: select() and the loop over the nodes as members, "used" or not, with other forms of the tests. 3 and 4: that
// member with one, both or all parts of the rest; an int as loop index gives 2,448 bytes, as index of findMesh 2,440. 5: forms of the
// part behind the loop (animationInfo.parts from the reference gives 2,432 bytes).
// From -fdump-rtl-ira-details: no estimate can make one node outweigh j, because each copy uses j as often as a node does and the
// loop adds three more uses. So in retail the order must come from the step in which a register candidate becomes colourable,
// that is from the number of conflicts, and not from the weights.
//
// grabAllInOne takes an unused scene that holds the character mesh `name`, or creates one. It is adapted
// from gangstar-mv-decomp src/game/characters/Character.cpp; the classes follow AllInOneInfo.cpp.

#include "../../src/game/core/LibraryContainers.h"

void *operator new(size_t size, const char *file, int line, int hint);
inline void *operator new(size_t size, const char *file, int line, int hint) { return CustomAlloc(size, file, line, hint); }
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
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__, "px != 0");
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
            for (int k = 0; k < 6; ++k)
                AllInOneParts::select(parts.parts[k].node.get(), j, mesh);
        }
    }

    bool inUse;
    glitch::scene::ISceneNode *parentNode;
    SceneNodePointer node;
    SceneAnimationSet animations;
    AnimatorTree animators;
    std::vector<AllInOneParts, GameAllocator<AllInOneParts> > parts;
    AnimationInfo animationInfo;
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
