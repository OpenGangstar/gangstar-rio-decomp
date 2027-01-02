// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// NONMATCHING: 1140 bytes, retail 1132. The attribute "used" on _M_check_length, _M_disjunct and the destructor of the
// string delays their expansion until after branch prediction, which puts nearly all blocks in retail's order (1176
// bytes without it). What is left: retail keeps node in r9 and spills the address of a string literal, GCC spills
// node here.
// Tried: other loop forms, getChildren(), append(), an early return, a sum of its own for the children, a reference to
// the list of children, a named literal, a string made at the start, the pass and register-allocator flags. A counter
// that runs down gives 1132 bytes, but retail counts up. "used" on char_traits::length as well gives 1132 bytes with
// 218 different words. Round 8: "used" on each other member of the string, alone and in pairs, changes nothing or brings
// back calls (944 to 1144 bytes), and the literals and PIC labels before the function have no influence. The register
// allocator stores node around the loop over depth, because that costs less than the three uses of the literal "  " in
// the cold blocks of the loop; in retail those blocks must be rarer or the loop must be entered more often.
// Round 9 (4 attempts, about 85 forms): the first test written with != puts the last three releases in retail's order, so
// the spill is the only difference left. GCC puts the literal at 1900 and the node at 1800. The original
// headers of libstdc++ 4.4.3 give 1176 bytes, exactly the draft without "used"; flags and other loops do not help.
// GS3DStuff::PrintNodeProperties, a debug dump of a scene graph. It has its own file because retail inlines the
// whole string append here. The string follows libstdc++ 4.4.3; the other class views are partial.
// The function follows gangstar-mv-decomp, src/game/rendering/GS3DStuff.cpp.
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
    __attribute__((used)) ~basic_string() { _M_rep()->_M_dispose(this->get_allocator()); }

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
    __attribute__((used)) void _M_check_length(size_t removed, size_t added, const char *message) const
    {
        if (this->max_size() - (this->size() - removed) < added)
            __throw_length_error(message);
    }
    __attribute__((used)) bool _M_disjunct(const Char *text) const
    {
        return less<const Char *>()(text, _M_data()) || less<const Char *>()(_M_data() + this->size(), text);
    }

    mutable _Alloc_hider _M_dataplus;
};
}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > String;

namespace glf {
class Console {
public:
    static void Println(const char *format, ...);
};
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
    virtual void unknown_54();
    virtual void unknown_58();
    virtual void unknown_5c();
    virtual void unknown_60();
    virtual void unknown_64();
    virtual void unknown_68();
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
