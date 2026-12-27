// FLAGS: -O3 -fno-strict-aliasing -fsigned-char

typedef __SIZE_TYPE__ size_t;

extern "C" char *strstr(const char *text, const char *part) throw();

namespace std {

// The parts of the library's vector and map that this file uses.
template <class T>
class allocator {
};

template <class T>
struct char_traits;

template <class Char, class Traits, class Allocator>
class basic_string {
    struct _Rep {
        size_t length;
        size_t capacity;
        int references;

        void _M_dispose(const Allocator &allocator);
    };

public:
    basic_string(const Char *text, const Allocator &allocator = Allocator());
    ~basic_string() { (reinterpret_cast<_Rep *>(data) - 1)->_M_dispose(get_allocator()); }
    Allocator get_allocator() const { return Allocator(); }

private:
    Char *data;
};

template <class T, class Allocator = allocator<T> >
class vector {
public:
    vector() : first(0), last(0), limit(0) {}
    ~vector();
    void push_back(const T &value);
    bool empty() const { return first == last; }

private:
    T *first;
    T *last;
    T *limit;
};

template <class First, class Second>
struct pair {
    First first;
    Second second;
};

template <class T>
struct less {
};

template <class Pair>
struct _Select1st {
};

struct _Rb_tree_node_base {
    int color;
    _Rb_tree_node_base *parent;
    _Rb_tree_node_base *left;
    _Rb_tree_node_base *right;
};

template <class Value>
struct _Rb_tree_node : public _Rb_tree_node_base {
    Value value;
};

template <class Key, class Value, class KeyOfValue, class Compare, class Allocator>
class _Rb_tree {
public:
    _Rb_tree() : header(), count(0)
    {
        header.color = 0;
        header.parent = 0;
        header.left = &header;
        header.right = &header;
    }
    ~_Rb_tree() { _M_erase(static_cast<_Rb_tree_node<Value> *>(header.parent)); }

private:
    void _M_erase(_Rb_tree_node<Value> *node);

    Compare compare;
    _Rb_tree_node_base header;
    size_t count;
};

template <class Key, class Value, class Compare = less<Key>, class Allocator = allocator<pair<const Key, Value> > >
class map {
public:
    Value &operator[](const Key &key);

private:
    typedef pair<const Key, Value> Entry;

    _Rb_tree<Key, Entry, _Select1st<Entry>, Compare, Allocator> tree;
};

}

template <class T>
class GameAllocator {
public:
    GameAllocator() {}
    GameAllocator(const GameAllocator &) {}
    ~GameAllocator() {}
};

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > String;

namespace boost {
template <class T>
class intrusive_ptr;
}

namespace glitch {

class IUserData {
public:
    virtual ~IUserData();
};

namespace video {
class CMaterial;
}

namespace collada {
class CLODMeshSceneNode;
}

namespace scene {

class CSceneManager;
class CAppendMeshBuffer;

// Partial interface; only the slots that are called have names, all inferred.
class ISceneNode {
public:
    virtual void unknown_00();
    virtual void unknown_04();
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
    virtual const char *getName();
    virtual void unknown_6c();
    virtual void unknown_70();
    virtual void unknown_74();
    virtual void unknown_78();
    virtual void unknown_7c();
    virtual void unknown_80();
    virtual void unknown_84();
    virtual void unknown_88();
    virtual void unknown_8c();
    virtual void unknown_90();
    virtual void unknown_94();
    virtual void unknown_98();
    virtual void unknown_9c();
    virtual void unknown_a0();
    virtual void unknown_a4();
    virtual void unknown_a8();
    virtual void unknown_ac();
    virtual void unknown_b0();
    virtual void unknown_b4();
    virtual void unknown_b8();
    virtual void unknown_bc();
    virtual void unknown_c0();
    virtual unsigned int getType();

    void setUserData(IUserData *data);
    IUserData *getUserData() const { return userData; }
    ISceneNode *getParent() const { return parent; }

private:
    unsigned char unknown_data[212];
    ISceneNode *parent;
    unsigned char unknown_dc[32];
    IUserData *userData;
};

struct SCompileInfo {
    ISceneNode *node;
    unsigned int unknown_04; // The high byte selects a group of batches.
    unsigned int segment;
    unsigned char unknown_0c[16];
    mutable unsigned short unknown_1c;
};

// The four callback interfaces of the batch compiler; their names are inferred.
class ISegmentCompileCallback {
public:
    virtual ~ISegmentCompileCallback() {}
    virtual void operator()(const SCompileInfo &info) = 0;
};

class ILodSegmentCompileCallback {
public:
    virtual ~ILodSegmentCompileCallback() {}
    virtual void operator()(const SCompileInfo &info, unsigned int first, unsigned int level, void *segment,
                            void *lodSegment, collada::CLODMeshSceneNode *node) = 0;
};

class IMaterialCompileCallback {
public:
    virtual ~IMaterialCompileCallback() {}
    virtual void operator()(const boost::intrusive_ptr<video::CMaterial> &material) = 0;
};

class IMeshBufferCompileCallback {
public:
    virtual ~IMeshBufferCompileCallback() {}
    virtual void operator()(const CAppendMeshBuffer &buffer,
                            const boost::intrusive_ptr<video::CMaterial> &material) = 0;
};

}

}

// Partial layout; the name is inferred.
struct SegmentCollisions {
    unsigned char unknown_00[60];
    std::vector<void *> unknown_3c;
};

// The extra data of one batch segment.
struct SSegmentExt {
    enum { TYPE_NONE = -1, TYPE_WALL = 0, TYPE_BILLBOARD = 1, TYPE_PROP = 2, TYPE_COVER = 3 }; // Names inferred.

    SSegmentExt();
    ~SSegmentExt();
    void setCollisions(glitch::scene::ISceneNode *node, bool circle);

    short type;
    unsigned short flags;
    unsigned char unknown_04[16];
    unsigned int segment;
    unsigned int unknown_18;
    SegmentCollisions *collisions;
    unsigned char unknown_20[12];
};

// The segments that belong to one scene node.
class BatchUserData : public glitch::IUserData {
public:
    enum { GROUP_COUNT = 10 };

    virtual ~BatchUserData();
    virtual void grab();
    virtual void drop();

    int level;
    std::vector<int> segments;
    std::vector<int> groups[GROUP_COUNT];
};

bool isBillboard(const char *name);
const char *stristr(const char *text, const char *part);
glitch::scene::ISceneNode *FindNodeByName(glitch::scene::ISceneNode *node, const char *name);
glitch::scene::ISceneNode *GetParentNode(glitch::scene::ISceneNode *node, const char *name);
void Hide(const glitch::scene::SCompileInfo &info);

// File-local in retail at 0x54eb48, so its real name is unknown. Finds or adds
// the segment index of a lamp, a light or a prop.
unsigned int &lightSegment(const String &name);

class SCustomSegmentCompileCallback : public glitch::scene::ISegmentCompileCallback,
                                      public glitch::scene::ILodSegmentCompileCallback,
                                      public glitch::scene::IMaterialCompileCallback,
                                      public glitch::scene::IMeshBufferCompileCallback {
public:
    SCustomSegmentCompileCallback(glitch::scene::CSceneManager *manager);
    virtual void operator()(const glitch::scene::SCompileInfo &info);
    virtual void operator()(const glitch::scene::SCompileInfo &info, unsigned int first, unsigned int level,
                            void *segment, void *lodSegment, glitch::collada::CLODMeshSceneNode *node);
    virtual void operator()(const boost::intrusive_ptr<glitch::video::CMaterial> &material);
    virtual void operator()(const glitch::scene::CAppendMeshBuffer &buffer,
                            const boost::intrusive_ptr<glitch::video::CMaterial> &material);

private:
    bool ProcessNode(const glitch::scene::SCompileInfo &info, glitch::scene::ISceneNode *node,
                     SSegmentExt &segment, SSegmentExt &lodSegment, int group);

    glitch::scene::CSceneManager *sceneManager;
    std::map<unsigned int, SSegmentExt *> segments;
};

SCustomSegmentCompileCallback::SCustomSegmentCompileCallback(glitch::scene::CSceneManager *manager)
    : sceneManager(manager)
{
}

bool SCustomSegmentCompileCallback::ProcessNode(const glitch::scene::SCompileInfo &info,
                                                glitch::scene::ISceneNode *node, SSegmentExt &segment,
                                                SSegmentExt &lodSegment, int group)
{
    node->getType();
    BatchUserData *data = static_cast<BatchUserData *>(node->getUserData());
    if (!data) {
        data = new BatchUserData();
        node->setUserData(data);
    }
    if (group == -1)
        data->segments.push_back(info.segment);
    else
        data->groups[group].push_back(info.segment);
    const char *name = node->getName();
    info.unknown_1c |= 1;
    if (strstr(name, "lamppost_") || strstr(name, "lampost_") || strstr(name, "light_") || strstr(name, "neon_")
        || strstr(name, "prop_"))
        lightSegment(name) = info.segment;
    if (stristr(name, "prop")) {
        glitch::scene::ISceneNode *mesh = FindNodeByName(FindNodeByName(node, "coll_wall"), "-mesh");
        if (mesh && !segment.collisions) {
            segment.setCollisions(mesh, false);
            if (!segment.collisions->unknown_3c.empty()) {
                segment.type = SSegmentExt::TYPE_PROP;
                return true;
            }
        }
    } else if (stristr(name, "cover")) {
        segment.type = SSegmentExt::TYPE_COVER;
        glitch::scene::ISceneNode *wall;
        if (node->getType() == 0x6c656164) // The characters "dael".
            wall = FindNodeByName(FindNodeByName(node, "coll_wall"), "-mesh");
        else
            wall = GetParentNode(node, "coll_wall");
        if (wall) {
            if (!segment.collisions)
                segment.setCollisions(wall, false);
            Hide(info);
            return segment.type != SSegmentExt::TYPE_NONE;
        }
    } else if (strstr(name, "coll_wall")) {
        bool found;
        glitch::scene::ISceneNode *parent = node;
        do {
            found = stristr(parent->getName(), "prop") || stristr(parent->getName(), "cover");
            parent = parent->getParent();
        } while (parent && !found);
        if (!found) {
            segment.type = SSegmentExt::TYPE_WALL;
            if (strstr(name, "coll_wall_circle")) {
                if (!segment.collisions)
                    segment.setCollisions(node, true);
            } else if (!segment.collisions) {
                segment.setCollisions(node, false);
            }
        }
        Hide(info);
        node->setVisible(false);
        return segment.type != SSegmentExt::TYPE_NONE;
    } else {
        if (isBillboard(name) && &segment == &lodSegment) {
            segment.type = SSegmentExt::TYPE_BILLBOARD;
            return true;
        }
        if ((strstr(name, "neon_") || strstr(name, "lamppost_") || strstr(name, "lampost_")
             || strstr(name, "light_"))
            && strstr(name, "-mesh"))
            return false;
    }
    return segment.type != SSegmentExt::TYPE_NONE;
}

void SCustomSegmentCompileCallback::operator()(const glitch::scene::SCompileInfo &info, unsigned int first,
                                               unsigned int level, void *segment, void *lodSegment,
                                               glitch::collada::CLODMeshSceneNode *lodNode)
{
    glitch::scene::ISceneNode *node = reinterpret_cast<glitch::scene::ISceneNode *>(lodNode);
    SSegmentExt **slot = static_cast<SSegmentExt **>(segment);
    SSegmentExt **lodSlot = static_cast<SSegmentExt **>(lodSegment);
    node->unknown_38();
    if (!*slot) {
        *slot = new SSegmentExt();
        (*slot)->segment = ~0u;
        (*slot)->flags |= 0x20;
    }
    if (!*lodSlot) {
        *lodSlot = new SSegmentExt();
        (*slot)->segment = info.segment;
        (*lodSlot)->flags |= 0x40;
    }
    SSegmentExt &extra = **slot;
    SSegmentExt &lodExtra = **lodSlot;
    ProcessNode(info, node, extra, lodExtra, level);
    if (extra.type == SSegmentExt::TYPE_NONE) {
        delete &extra;
        *slot = 0;
    }
    if (lodExtra.type == SSegmentExt::TYPE_NONE) {
        delete &lodExtra;
        *lodSlot = 0;
    }
    BatchUserData *data = static_cast<BatchUserData *>(node->getUserData());
    if (data)
        data->level = first;
}

void SCustomSegmentCompileCallback::operator()(const glitch::scene::SCompileInfo &info)
{
    glitch::scene::ISceneNode *node = info.node;
    const unsigned int group = info.unknown_04;
    node->unknown_38();
    const char *name = node->getName();
    if (node->getType() == 0x6c656164) { // The characters "dael".
        if (isBillboard(name)) {
            BatchUserData *data = static_cast<BatchUserData *>(node->getUserData());
            if (!data) {
                data = new BatchUserData();
                node->setUserData(data);
            }
            data->groups[group >> 24].push_back(info.segment);
            SSegmentExt *segment = new SSegmentExt();
            segment->type = SSegmentExt::TYPE_BILLBOARD;
            segment->segment = info.segment;
            segments[info.segment] = segment;
        }
    } else {
        SSegmentExt *segment = new SSegmentExt();
        segment->segment = info.segment;
        ProcessNode(info, node, *segment, *segment, -1);
        if (segment->type != SSegmentExt::TYPE_NONE)
            segments[info.segment] = segment;
        else
            delete segment;
    }
}

void SCustomSegmentCompileCallback::operator()(const boost::intrusive_ptr<glitch::video::CMaterial> &)
{
}

void SCustomSegmentCompileCallback::operator()(const glitch::scene::CAppendMeshBuffer &,
                                               const boost::intrusive_ptr<glitch::video::CMaterial> &)
{
}
