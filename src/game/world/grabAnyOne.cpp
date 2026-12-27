// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "../core/LibraryContainers.h"

namespace glitch {

int atomicAdd(int *value, int amount);
int atomicSubtract(int *value, int amount);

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
    void drop() const
    {
        if (atomicSubtract(&references, 1) == 0) {
            const_cast<IReferenceCounted *>(this)->onDelete();
            delete this;
        }
    }
};

inline void intrusive_ptr_release(const IReferenceCounted *object) { object->drop(); }
template <typename T>
inline void intrusive_ptr_add_ref(const T *object) { object->grab(); }

}

namespace boost {

template <typename T>
class intrusive_ptr {
public:
    // Retail calls this constructor even for null.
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

private:
    T *px;
};

}

namespace glitch {
namespace scene {
class ISceneNode : public virtual IReferenceCounted {
};
}
}

typedef boost::intrusive_ptr<glitch::scene::ISceneNode> SceneNodePointer;

// Partial layout, as in grabAllInOne.cpp.
class AllInOneDefinition {
public:
    struct Mesh {
        const char *name;
        int unknown_04[5];
    };

    unsigned char unknown_00[40];
    std::vector<Mesh, GameAllocator<Mesh> > meshes;
    unsigned char unknown_34[12];
};

extern AllInOneDefinition gAllInOneDefinitions[16];

SceneNodePointer grabAllInOne(const char *name, bool create);

// Takes a scene with any character mesh that can be had. When create is false, only unused scenes count.
SceneNodePointer grabAnyOne(bool create)
{
    for (int i = 0; i < 16; ++i) {
        for (unsigned int j = 0; j < gAllInOneDefinitions[i].meshes.size(); ++j) {
            SceneNodePointer node = grabAllInOne(gAllInOneDefinitions[i].meshes[j].name, create);
            if (node.get())
                return node;
        }
    }
    return 0;
}

// Prefers an unused scene to a new one.
SceneNodePointer grabAnyOne()
{
    SceneNodePointer node = grabAnyOne(false);
    if (node.get())
        return node;
    return grabAnyOne(true);
}
