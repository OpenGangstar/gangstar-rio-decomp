// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Partial layouts; members named unknown_ have no confirmed use and most other member names are inferred.
typedef __SIZE_TYPE__ size_t;

void CustomFree(void *memory, int hint);
void operator delete(void *memory);

namespace __gnu_cxx {
int __exchange_and_add(volatile int *value, int amount); // Not named in retail.
}

template <typename T>
class GameAllocator {
};

namespace std {

template <typename T>
class allocator {
};

template <typename T>
struct less {
};

template <typename T>
struct _Identity {
};

template <typename Char>
struct char_traits;

// The copy-on-write string of the library; only the destructor is needed.
template <typename Char, typename Traits, typename Alloc>
class basic_string {
    struct _Rep {
        size_t length;
        size_t capacity;
        int references;

        static size_t _S_empty_rep_storage[];
        void dispose()
        {
            if (__builtin_expect(this != reinterpret_cast<_Rep *>(&_S_empty_rep_storage), false))
                if (__gnu_cxx::__exchange_and_add(&references, -1) <= 0)
                    CustomFree(this, 0);
        }
    };

public:
    ~basic_string() { (reinterpret_cast<_Rep *>(data) - 1)->dispose(); }

private:
    Char *data;
};

template <typename T, typename Alloc>
class vector {
public:
    ~vector();

private:
    T *first;
    T *last;
    T *limit;
};

template <typename T>
struct _Rb_tree_node;

template <typename Key, typename Value, typename KeyOfValue, typename Compare, typename Alloc>
class _Rb_tree {
public:
    ~_Rb_tree() { _M_erase(root); }
    void _M_erase(_Rb_tree_node<Value> *node);

private:
    int compare;
    int color;
    _Rb_tree_node<Value> *root;
    void *leftmost;
    void *rightmost;
    size_t count;
};

template <typename T, typename Compare = less<T>, typename Alloc = allocator<T> >
class set {
    _Rb_tree<T, T, _Identity<T>, Compare, Alloc> tree;
};

// The library's deque for elements that need no destruction.
template <typename T>
class dequeBase {
protected:
    enum { NODE_ELEMENTS = 512 / sizeof(T) };

    struct iterator {
        T *current;
        T *first;
        T *last;
        T **node;

        void setNode(T **newNode)
        {
            node = newNode;
            first = *newNode;
            last = first + NODE_ELEMENTS;
        }
    };

    ~dequeBase()
    {
        if (map) {
            destroyNodes(start.node, finish.node + 1);
            ::operator delete(map);
        }
    }
    void destroyNodes(T **first, T **last)
    {
        for (T **node = first; node < last; ++node)
            ::operator delete(*node);
    }

    T **map;
    size_t mapSize;
    iterator start;
    iterator finish;
};

template <typename T, typename Alloc = allocator<T> >
class deque : protected dequeBase<T> {
public:
    bool empty() const { return this->finish.current == this->start.current; }
    T &front() { return *this->start.current; }
    void pop_front()
    {
        if (this->start.current != this->start.last - 1) {
            ++this->start.current;
        } else {
            ::operator delete(this->start.first);
            this->start.setNode(this->start.node + 1);
            this->start.current = this->start.first;
        }
    }
};

template <typename T, typename Sequence = deque<T> >
class queue {
public:
    bool empty() const { return container.empty(); }
    T &front() { return container.front(); }
    void pop() { container.pop_front(); }

private:
    Sequence container;
};

}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > String;

namespace glitch {

class IReferenceCounted {
public:
    virtual ~IReferenceCounted();
};

void intrusive_ptr_release(const IReferenceCounted *object);

namespace memory {
enum E_MEMORY_HINT { EMH_DEFAULT };
}

namespace core {
template <typename T, memory::E_MEMORY_HINT Hint>
class SAllocator {
};
}

namespace collada {
class CColladaFactory {
public:
    virtual ~CColladaFactory();
};
}

}

namespace boost {

template <typename T>
class intrusive_ptr {
public:
    ~intrusive_ptr()
    {
        if (px)
            intrusive_ptr_release(px);
    }

private:
    T *px;
};

}

namespace glitch {
namespace scene {

// Name unknown: a first base with virtual functions of its own.
class SceneNodeBase {
public:
    virtual void unknown_00();
};

class ISceneNode : public SceneNodeBase, public virtual IReferenceCounted {
};

typedef std::vector<boost::intrusive_ptr<ISceneNode>,
                    core::SAllocator<boost::intrusive_ptr<ISceneNode>, memory::EMH_DEFAULT> >
    SceneNodeList;

class ILodChangeCallback {
public:
    virtual ~ILodChangeCallback() {}
    virtual void operator()(unsigned int, unsigned int, unsigned int) = 0;
};

class IOnBatchEventCallback {
public:
    virtual ~IOnBatchEventCallback() {}
    virtual void unknown_08() = 0;

private:
    int unknown_04[2];
};

}
}

class CCustomResFactory : public glitch::collada::CColladaFactory {
public:
    virtual ~CCustomResFactory() {}
    virtual void unknown_08();
};

class SegmentHandle {
public:
    void SetVisible(bool visible);
};

class SSegmentExt {
public:
    enum { STATE_LOADED = 2 };
    enum { FLAG_UNKNOWN_20 = 0x20, FLAG_UNKNOWN_40 = 0x40 };

    bool hasFlag(int flag) const { return (flags & flag) == flag; }
    void LoadBody();
    void Restore();

    short state;
    short flags;
    int unknown_04[3];
    SegmentHandle handle;
};

struct WorldDescriptor {
    int unknown_00;
    String unknown_04;
    String unknown_08;
    String unknown_0c;
    int unknown_10;
    String unknown_14;
};

// Deletes its object, as boost::scoped_ptr does.
template <typename T>
class OwnedPointer {
public:
    ~OwnedPointer() { delete object; }

private:
    T *object;
};

class IOwned {
public:
    virtual ~IOwned();
};

// The batched part of a world map.
class WorldPart : public WorldDescriptor, public glitch::scene::ILodChangeCallback {
public:
    // Defined here because retail has no base destructor; the deleting one calls this one.
    __attribute__((noinline)) virtual ~WorldPart() {}
    virtual void operator()(unsigned int, unsigned int, unsigned int);

    void buildCollisions(std::queue<SSegmentExt *> &segments, bool unknown);

private:
    class BatchCallback : public glitch::scene::IOnBatchEventCallback {
    public:
        virtual void unknown_08();
    };

    OwnedPointer<IOwned> unknown_1c;
    boost::intrusive_ptr<glitch::IReferenceCounted> unknown_20;
    boost::intrusive_ptr<glitch::scene::ISceneNode> unknown_24;
    OwnedPointer<IOwned> unknown_28;
    OwnedPointer<IOwned> unknown_2c;
    CCustomResFactory resourceFactory;
    glitch::scene::SceneNodeList nodes;
    BatchCallback unknown_40;
    BatchCallback unknown_4c;
    String unknown_58;
    std::set<SSegmentExt *> unknown_5c;
    std::queue<SSegmentExt *> unknown_74;
    std::queue<SSegmentExt *> unknown_9c;
    std::queue<SSegmentExt *> unknown_c4;
    std::queue<SSegmentExt *> unknown_ec;
};

void WorldPart::operator()(unsigned int, unsigned int, unsigned int)
{
}

// Loads the queued segments and shows those that no flag keeps hidden.
void WorldPart::buildCollisions(std::queue<SSegmentExt *> &segments, bool)
{
    while (!segments.empty()) {
        SSegmentExt *segment = segments.front();
        segments.pop();
        segment->LoadBody();
        if (segment->state == SSegmentExt::STATE_LOADED) {
            segment->Restore();
            if (!segment->hasFlag(SSegmentExt::FLAG_UNKNOWN_20) && !segment->hasFlag(SSegmentExt::FLAG_UNKNOWN_40))
                segment->handle.SetVisible(true);
        }
    }
}
