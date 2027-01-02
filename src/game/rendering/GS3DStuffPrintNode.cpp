// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// GS3DStuff::PrintNodeProperties, a debug dump of a scene graph. It has its own file because retail inlines the
// whole string append here. The string follows libstdc++ 4.4.3; the other class views are partial.
// The function follows gangstar-mv-decomp, src/game/rendering/GS3DStuff.cpp.
// Virtual functions carry the names and parameters of retail's vtables. Return types are not part of those names: they
// are inferred, and void may also stand for an unknown one.
typedef __SIZE_TYPE__ size_t;

extern "C" void *memcpy(void *destination, const void *source, size_t size);

void CustomFree(void *memory, int flags);

template <class T>
class GameAllocator {
public:
    template <class U>
    struct rebind {
        typedef GameAllocator<U> other;
    };

    GameAllocator() {}
    GameAllocator(const GameAllocator &) {}
    template <class U>
    GameAllocator(const GameAllocator<U> &) {}
    ~GameAllocator() {}

    void deallocate(T *memory, size_t) { CustomFree(memory, 0); }
};

namespace __gnu_cxx {
int __exchange_and_add(volatile int *value, int amount);

inline int __exchange_and_add_dispatch(int *value, int amount) { return __exchange_and_add(value, amount); }
}

namespace std {
void __throw_length_error(const char *message) __attribute__((noreturn));

template <class T>
struct less {
    bool operator()(const T &left, const T &right) const { return left < right; }
};

template <class Char>
struct char_traits;
template <>
struct char_traits<char> {
    static void assign(char &left, const char &right) { left = right; }
    static size_t length(const char *text) { return __builtin_strlen(text); }
    static char *copy(char *target, const char *source, size_t count)
    {
        return static_cast<char *>(__builtin_memcpy(target, source, count));
    }
};

template <class Char, class Traits, class Alloc>
class basic_string {
    struct _Rep_base {
        size_t _M_length;
        size_t _M_capacity;
        int _M_refcount;
    };

    struct _Rep : _Rep_base {
        static const size_t _S_max_size = 0x3ffffffc;
        static const Char _S_terminal = Char();
        static size_t _S_empty_rep_storage[];

        static _Rep &_S_empty_rep()
        {
            void *storage = reinterpret_cast<void *>(&_S_empty_rep_storage);
            return *reinterpret_cast<_Rep *>(storage);
        }
        bool _M_is_shared() const { return this->_M_refcount > 0; }
        void _M_set_sharable() { this->_M_refcount = 0; }
        void _M_set_length_and_sharable(size_t length)
        {
            this->_M_set_sharable();
            this->_M_length = length;
            Traits::assign(this->_M_refdata()[length], Char());
        }
        Char *_M_refdata() throw() { return reinterpret_cast<Char *>(this + 1); }
        void _M_dispose(const Alloc &allocator)
        {
            if (__builtin_expect(this != &_S_empty_rep(), false))
                if (__gnu_cxx::__exchange_and_add_dispatch(&this->_M_refcount, -1) <= 0)
                    _M_destroy(allocator);
        }
        void _M_destroy(const Alloc &allocator) throw()
        {
            const size_t size = sizeof(_Rep_base) + (this->_M_capacity + 1) * sizeof(Char);
            typename Alloc::template rebind<char>::other(allocator).deallocate(reinterpret_cast<char *>(this), size);
        }
        Char *_M_clone(const Alloc &allocator, size_t extra = 0);
    };

    struct _Alloc_hider : Alloc {
        _Alloc_hider(Char *text, const Alloc &allocator) : Alloc(allocator), _M_p(text) {}

        Char *_M_p;
    };

public:
    basic_string() : _M_dataplus(_S_empty_rep()._M_refdata(), Alloc()) {}
    ~basic_string() { _M_rep()->_M_dispose(this->get_allocator()); }

    size_t size() const { return _M_rep()->_M_length; }
    size_t max_size() const { return _Rep::_S_max_size; }
    size_t capacity() const { return _M_rep()->_M_capacity; }
    Alloc get_allocator() const { return _M_dataplus; }

    void reserve(size_t count)
    {
        if (count != this->capacity() || _M_rep()->_M_is_shared()) {
            if (count < this->size())
                count = this->size();
            const Alloc allocator = get_allocator();
            Char *text = _M_rep()->_M_clone(allocator, count - this->size());
            _M_rep()->_M_dispose(allocator);
            _M_data(text);
        }
    }
    basic_string &operator+=(const Char *text) { return this->append(text); }
    basic_string &append(const Char *text) { return this->append(text, Traits::length(text)); }
    basic_string &append(const Char *text, size_t count)
    {
        if (count) {
            _M_check_length(size_t(0), count, "basic_string::append");
            const size_t length = count + this->size();
            if (length > this->capacity() || _M_rep()->_M_is_shared()) {
                if (_M_disjunct(text)) {
                    this->reserve(length);
                } else {
                    const size_t offset = text - _M_data();
                    this->reserve(length);
                    text = _M_data() + offset;
                }
            }
            _M_copy(_M_data() + this->size(), text, count);
            _M_rep()->_M_set_length_and_sharable(length);
        }
        return *this;
    }

private:
    static _Rep &_S_empty_rep() { return _Rep::_S_empty_rep(); }
    static void _M_copy(Char *target, const Char *source, size_t count)
    {
        if (count == 1)
            Traits::assign(*target, *source);
        else
            Traits::copy(target, source, count);
    }
    Char *_M_data() const { return _M_dataplus._M_p; }
    Char *_M_data(Char *text) { return (_M_dataplus._M_p = text); }
    _Rep *_M_rep() const { return &((reinterpret_cast<_Rep *>(_M_data()))[-1]); }
    void _M_check_length(size_t removed, size_t added, const char *message) const
    {
        if (this->max_size() - (this->size() - removed) < added)
            __throw_length_error(message);
    }
    bool _M_disjunct(const Char *text) const
    {
        return less<const Char *>()(text, _M_data()) || less<const Char *>()(_M_data() + this->size(), text);
    }

    mutable _Alloc_hider _M_dataplus;
};
}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > String;

// Retail has operator+=(const char *) as a separate function, and other functions of this unit call it. The explicit
// instance stands for them: GCC then expands the append late, which gives retail's branch frequencies.
template String &String::operator+=(const char *);

namespace glf {
class Console {
public:
    static void Println(const char *format, ...);
};
}

namespace glitch {
namespace memory {
enum E_MEMORY_HINT { EMH_DEFAULT = 0 };
}
namespace scene {
enum E_CULLING_TYPE { EAC_OFF = 0 };
}
}
namespace boost {
template <class T> class intrusive_ptr;
}
namespace glitch {
namespace core {
class quaternion;
template <class T, glitch::memory::E_MEMORY_HINT Hint> class SAllocator;
template <class T> class CMatrix4;
template <class T> class aabbox3d;
template <class T> class vector3d;
}
namespace io {
class IAttributes;
class SAttributeReadWriteOptions;
}
namespace scene {
class ICullingDataConsumer;
class ISceneNodeAnimator;
class ITriangleSelector;
class SRenderTree;
}
}

namespace glitch {
class IReferenceCounted {
public:
    virtual ~IReferenceCounted();
};

namespace scene {
// Scene node types are four characters.
enum E_SCENE_NODE_TYPE {
    ESNT_COLLADA_MESH = 0x6d656164,    // "daem"
    ESNT_COLLADA_SKINNED = 0x73656164, // "daes"
    ESNT_EMPTY = 0x79746d65,           // "emty"
    ESNT_COLLADA_NODE = 0x6e656164,    // "daen"
    ESNT_MESH_GROUP = 0x72676d73       // "smgr"
};

// A link of the intrusive list that holds the children of a node.
struct SChildLink {
    SChildLink *next;
    SChildLink *previous;
};

class ISceneNode;

class ISceneNodeList {
public:
    class iterator {
    public:
        explicit iterator(SChildLink *link) : link(link) {}
        ISceneNode *operator*() const;
        iterator &operator++()
        {
            link = link->next;
            return *this;
        }
        bool operator==(const iterator &other) const { return link == other.link; }
        bool operator!=(const iterator &other) const { return link != other.link; }

    private:
        SChildLink *link;
    };

    iterator begin() const { return iterator(head.next); }
    iterator end() const { return iterator(const_cast<SChildLink *>(&head)); }

private:
    SChildLink head;
};

class ISceneNodeBase {
public:
    virtual void serializeAttributes(io::IAttributes *, io::SAttributeReadWriteOptions *) const;
    virtual void deserializeAttributes(io::IAttributes *, io::SAttributeReadWriteOptions *);
    virtual ~ISceneNodeBase();
    virtual bool onRegisterSceneNode(const void *pass);
    virtual void onRegisterSceneNodeCompile(const void *pass);
    virtual void onAnimate(float time);
    virtual void onAnimate(unsigned int);
    virtual void onUpdateTime(float time);
    virtual void onUpdateTime(unsigned int);
    virtual void render(void *pass);
    virtual void renderCompile(void *pass);
    virtual void getRenderTree(SRenderTree *tree);
    virtual unsigned int getRenderVertexCount(void *pass) const;
    virtual const char *getName() const;
    virtual void setName(const char *name);
    virtual void setName(
        const std::basic_string<char, std::char_traits<char>, core::SAllocator<char, memory::EMH_DEFAULT> > &);
    virtual const core::aabbox3d<float> &getBoundingBox() const;
    virtual core::aabbox3d<float> getTransformedBoundingBox() const;
    virtual void getTransformedBoundingBox(const void *, core::aabbox3d<float> &) const;
    virtual const core::CMatrix4<float> &getAbsoluteTransformation() const;
    virtual void setVisible(bool visible);
    virtual bool isVisible(const void *pass) const;
    virtual void getCullingData(ICullingDataConsumer &consumer);
    virtual int getID() const;
    virtual void setID(int id);
    virtual const char *getUID() const;
    virtual unsigned int getScopeID() const;
    virtual void addChild(const boost::intrusive_ptr<ISceneNode> &child);
    virtual bool removeChild(const boost::intrusive_ptr<ISceneNode> &child);
    virtual void removeAll();
    virtual void remove();
    virtual void addAnimator(const boost::intrusive_ptr<ISceneNodeAnimator> &animator);
    virtual void removeAnimator(const boost::intrusive_ptr<ISceneNodeAnimator> &animator);
    virtual void removeAnimators();
    virtual void getMaterial(unsigned int) const;
    virtual unsigned int getMaterialCount() const;
    virtual void getScale() const;
    virtual void setScale(const core::vector3d<float> &scale);
    virtual const core::quaternion &getRotation() const;
    virtual void setRotation(const core::quaternion &rotation);
    virtual const core::vector3d<float> &getPosition() const;
    virtual void setPosition(const core::vector3d<float> &position);
    virtual void setAutomaticCulling(const void *, E_CULLING_TYPE);
    virtual E_CULLING_TYPE getAutomaticCulling(const void *pass) const;
    virtual void *getUserProperty() const;
    virtual const char *getUserPropertyStr() const;
    virtual void setTriangleSelector(const boost::intrusive_ptr<ITriangleSelector> &);
    virtual void updateAbsolutePositionInternal();
    virtual int getType() const;
};

class ISceneNode : public ISceneNodeBase, public SChildLink {
public:
    const ISceneNodeList &getChildren() const;

    unsigned char unknown_0c[208];
    ISceneNodeList children;
};

inline ISceneNode *ISceneNodeList::iterator::operator*() const { return static_cast<ISceneNode *>(link); }
}
}

class GS3DStuff {
public:
    static int PrintNodeProperties(glitch::scene::ISceneNode *node, bool recursive, int depth);
};

// Writes the type of a node as text.
#define PRINT_NODE_TYPE(format, node)                                                                                \
    glf::Console::Println(format, static_cast<char>((node)->getType()), static_cast<char>((node)->getType() >> 8),   \
                          static_cast<char>((node)->getType() >> 16), static_cast<char>((node)->getType() >> 24))

// Prints the nodes of unexpected types below a node and returns the number of the others.
int GS3DStuff::PrintNodeProperties(glitch::scene::ISceneNode *node, bool recursive, int depth)
{
    int count = 0;
    if (node->getType() != glitch::scene::ESNT_EMPTY && node->getType() != glitch::scene::ESNT_COLLADA_NODE
        && node->getType() != glitch::scene::ESNT_MESH_GROUP)
        PRINT_NODE_TYPE("Node->getType(): %c%c%c%c\n", node);
    else
        count = 1;

    if (node->getChildren().begin() == node->getChildren().end()
        && node->getType() != glitch::scene::ESNT_COLLADA_MESH
        && node->getType() != glitch::scene::ESNT_COLLADA_SKINNED)
        PRINT_NODE_TYPE("LEAF: %c%c%c%c\n", node);

    String indent;
    for (int i = 0; i < depth; ++i)
        indent += "  ";

    if (recursive) {
        for (glitch::scene::ISceneNodeList::iterator child = node->children.begin(); child != node->children.end();
             ++child)
            count += PrintNodeProperties(*child, true, depth + 1);
    }
    return count;
}
