// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector --param large-unit-insns=0 --param inline-unit-growth=48
// Searches a cinematic for the nodes that it moves.
// Does not match yet: same size, and the registers r4 and r7 are exchanged for the address of sGom and that of the second
// mapping (6 words). All calls and releases are expanded as in retail, and the order of the blocks is right.
// The function secondCallerOfAssignment is a stand-in and the reason why this file cannot move to src/game. With one caller,
// GCC expands intrusive_ptr::operator= early, and its releases then stay calls. With a second caller it expands it late.
// In retail the second caller is probably vector<CineMeshMapping>::push_back (0x55b538), which has the assignments of
// _M_insert_aux expanded in it. push_back from LibraryContainers.h with GAME_VECTOR_GROWTH in its place gives
// -140 to +832 bytes, because its many small functions change the budget. An explicit instance of operator= does not help.
// The growth limit is fitted: 48 to 52 give the same code. -fno-early-inlining is no longer needed.
// Round 9, seven attempts (one more than the limit, for push_back): a separate drop() with "used"; five forms of the assignment with five of drop(); copies and
// "used" on the assignment; the second caller; the function in one file with cleanCinematicNode, which assigns the same type,
// but on the declarations of ScriptManager.h (-176 to +32 bytes); push_back as above. Seven forms of the
// second branch do not change the two registers.
// Before: every combination of explicit instances of the destructor, copy constructor and assignment, five forms of the child
// loop, a constructor for CineMeshMapping, and "used" or extern template for the destructor and intrusive_ptr_release.
#include "../../src/game/core/LibraryContainers.h"

extern "C" {
size_t strlen(const char *text);
char *strchr(const char *text, int character);
char *strstr(const char *text, const char *pattern);
char *strcat(char *text, const char *addition);
char *strncat(char *text, const char *addition, size_t count);
int sprintf(char *text, const char *format, ...);
}
const char *stristr(const char *text, const char *pattern);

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
    int release() const { return atomicSubtract(&references, 1); }
};

inline void intrusive_ptr_release(const IReferenceCounted *object) 
{
    if (object->release() == 0) {
        const_cast<IReferenceCounted *>(object)->onDelete();
        delete object;
    }
}
template <typename T>
inline void intrusive_ptr_add_ref(const T *object) { object->grab(); }

}

namespace boost {

template <typename T>
class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
    intrusive_ptr(T *p) : px(p)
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
    intrusive_ptr &operator=(const intrusive_ptr &other)
    {
        intrusive_ptr(other).swap(*this);
        return *this;
    }
    T *get() const { return px; }
    void swap(intrusive_ptr &other)
    {
        T *const old = px;
        px = other.px;
        other.px = old;
    }

private:
    T *px;
};

}

namespace glitch {

namespace collada {
class CColladaFactory;
}

namespace scene {

struct ChildLink {
    ChildLink *next;
    ChildLink *previous;
};

class ISceneNode;

// The children form a circular list through each node's own link, as in boost::intrusive::list.
class ChildList {
public:
    class iterator {
    public:
        explicit iterator(ChildLink *link) : link(link) {}
        bool operator!=(const iterator &other) const { return link != other.link; }
        iterator operator++(int)
        {
            iterator current(*this);
            link = link->next;
            return current;
        }
        ISceneNode &operator*() const
        {
            return *reinterpret_cast<ISceneNode *>(reinterpret_cast<char *>(link) - 4);
        }

    private:
        ChildLink *link;
    };

    iterator begin() { return iterator(root.next); }
    iterator end() { return iterator(&root); }

private:
    ChildLink root;
};

// Partial layout.
class ISceneNode : public virtual IReferenceCounted, public ChildLink {
public:
    virtual ~ISceneNode();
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
    virtual const char *getName() const;  // +0x38; name inferred

    boost::intrusive_ptr<ISceneNode> getSceneNodeFromName(const char *name);
    bool isVisible() const { return (flags & 0x18) == 0x18; }  // name inferred

    unsigned char unknown_0c[204];
    ISceneNode *parent;  // name inferred
    ChildList children;
    unsigned char unknown_e4[20];
    unsigned int flags;
};

}
}

using glitch::scene::ISceneNode;
typedef boost::intrusive_ptr<ISceneNode> SceneNodePointer;

SceneNodePointer ConstructScene(const char *file, glitch::collada::CColladaFactory *factory);
ISceneNode *FindBipNode(ISceneNode *node);

class LevelObject;

// Takes an object out of the world; the name of the class is inferred.
class ObjectPlace {
public:
    virtual ~ObjectPlace();
    virtual void slot_08();
    virtual void remove(LevelObject *object);
};

// Partial layout.
class LevelObject {
public:
    virtual ~LevelObject();

    unsigned char unknown_04[32];
    ISceneNode *sceneNode;
    unsigned char unknown_28[12];
    ObjectPlace *place;
};

class GameObjectManager {
public:
    static GameObjectManager sGom;

    LevelObject *GetGameObjectByName(const char *name, bool unknown) const;
    void Add(LevelObject *object, int list);
};

class Character : public LevelObject {
public:
    void Dress(ISceneNode *node);
};

class Player : public Character {
public:
    static Player *s_player;
};

// Connects a node of a cinematic with the mesh or object that it moves.
struct CineMeshMapping {
    SceneNodePointer source;
    ISceneNode *unknown_04;
    ISceneNode *target;
    ISceneNode *parent;
    LevelObject *object;
    ObjectPlace *place;
    bool wasVisible;
    bool isMainCharacter;
};

// Kept out of line, as in retail.
namespace std {
template <>
void vector<CineMeshMapping>::push_back(const CineMeshMapping &mapping);
}

// Stand-in for a caller that the unit has in retail; see above.
void secondCallerOfAssignment(SceneNodePointer &first, const SceneNodePointer &second) { first = second; }

// Searches a cinematic for its markers. "marker_NAME" stands for the scene NAME.bdae, where the name may end in
// two more characters that number its copies; "go_NAME" stands for an object of the game.
void FindMarkers(ISceneNode *cinematic, ISceneNode *node, std::vector<CineMeshMapping> &meshes)
{
    for (glitch::scene::ChildList::iterator child = node->children.begin(); child != node->children.end();)
        FindMarkers(cinematic, &*child++, meshes);

    const char *const nodeName = node->getName();
    char markerPrefix[] = "marker_";
    char objectPrefix[] = "go_";
    if (stristr(nodeName, markerPrefix)) {
        char number[16] = {0};
        const char *name = strchr(nodeName, '_');
        if (name)
            ++name;
        const int length = strlen(name);
        char text[256];
        sprintf(text, "%s.bdae", name);
        SceneNodePointer scene = ConstructScene(text, 0);
        if (!scene.get()) {
            text[0] = 0;
            strncat(text, name, length - 2);
            strcat(text, ".bdae");
            number[0] = name[length - 2];
            number[1] = name[length - 1];
            number[2] = 0;
            scene = ConstructScene(text, 0);
        }
        if (scene.get()) {
            char bipName[256];
            sprintf(bipName, "Bip01_%s", name);
            ISceneNode *const bip = FindBipNode(scene.get());
            if (bip) {
                char targetName[256];
                sprintf(targetName, "%s%s", bip->getName(), number);
                ISceneNode *const target = cinematic->getSceneNodeFromName(targetName).get();
                if (target) {
                    CineMeshMapping mapping = {scene};
                    mapping.unknown_04 = target;
                    mapping.target = bip;
                    mapping.parent = node->parent;
                    if (strstr(nodeName, "maincharacter")) {
                        Player::s_player->Dress(scene.get());
                        mapping.isMainCharacter = true;
                    }
                    meshes.push_back(mapping);
                }
            }
        }
    } else if (stristr(nodeName, objectPrefix)) {
        LevelObject *const object = GameObjectManager::sGom.GetGameObjectByName(nodeName + 3, false);
        if (object) {
            CineMeshMapping mapping = {0};
            mapping.object = object;
            mapping.place = object->place;
            mapping.wasVisible = object->sceneNode->isVisible();
            meshes.push_back(mapping);
            object->place->remove(object);
            GameObjectManager::sGom.Add(object, 2);
        }
    }
}
template boost::intrusive_ptr<ISceneNode>::~intrusive_ptr();
