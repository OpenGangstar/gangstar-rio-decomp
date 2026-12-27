// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
//
// WorldTweak::SwitchSelector, 0x3f0214: 2608 bytes, equal to retail; 16 of 652 words differ.
//
// Sections by retail offset:
//   0x000-0x190  entry, map lookup, far plane                       exact
//   0x190-0x34c  first registration and Mapping                     same shape, other registers
//   0x34c-0x464  first SetRangeDesc                                 same shape, other registers
//   0x464-0x634  second registration and Mapping                    same shape, other registers
//   0x634-0x770  second SetRangeDesc, UpdateSelectors               same shape, other registers
//   0x770-0xa30  push_back of new names, string releases, literals  exact
//
// In each of the four finds the last compare loads the two lengths into r7 and r5, where GCC takes r5 and r7. The
// loop of the first SetRangeDesc also reverses the operands of one length compare, and "position != end()" is
// "cmp r9, r1" in retail and "cmp r1, r9" here.
//
// What brought it from 2596 bytes: early inlining stays enabled, World's instance is an object and not a pointer,
// and _Rb_tree has the library's separate _S_value and _S_key for links and for base pointers, which settles all
// stack slots. No effect: either order of the end() compares, an early return in SetRangeDesc, a named Group or
// Mapping, a base class for _Rep, the bounds checks in _S_compare.
// Round 7, three searches: reading the size of the other string first in compare() brought 28 words to 16. No effect:
// the order of the operands in the iterator compares, other forms of find, min and SetRangeDesc,
// -fno-toplevel-reorder.
// Round 8, three attempts. (1) compare() as in the library, own size first: 28 words, but the operands of all four last
// compares then agree ("node < key") and only r5 and r7 are exchanged there. (2) Direct subtraction in place of
// _S_compare: the same code. (3) A constructor of Mapping per type, which PhysicTweaks needs: the same code. -fdump-rtl-ira shows why: both sizes have equal costs and conflicts, so the lower allocno
// number is coloured first and takes r5. IRA numbers in reverse order of the instructions and meets "key - node" first,
// which gives the node the lower number. In retail the key's size has it, as if the block with the minimum came after the
// block with the subtraction. The two operand orders that are left (the loop of the first SetRangeDesc and
// "position != end()") follow the numbers of SSA versions that inlining reuses.
//
// Round 9, one attempt: GCSE's hash buckets are not the cause. With the matching constructor of Update2Debugs in front, which
// moves every label number, GCSE numbers some shared registers differently, but the code stays the same, 16 words. The functions
// before this one in retail are those of World.
//
// The debugger panels: glf's Tweakable, glitch's CTweakable and the parts of the standard library that they expand
// in line. The names of the members are inferred. The containers follow the layout of the GNU library.
#include <stddef.h>

extern "C" {
size_t strlen(const char *text);
int memcmp(const void *left, const void *right, size_t size);
int sprintf(char *buffer, const char *format, ...);
}

namespace __gnu_cxx {
int __exchange_and_add(volatile int *value, int amount);

inline int __exchange_and_add_dispatch(int *value, int amount) { return __exchange_and_add(value, amount); }
}

namespace std {
template <class T> class new_allocator {
public:
    new_allocator() throw() {}
    new_allocator(const new_allocator &) throw() {}
    ~new_allocator() throw() {}
};
template <class T> class allocator : public new_allocator<T> {
public:
    allocator() throw() {}
    allocator(const allocator &other) throw() : new_allocator<T>(other) {}
    ~allocator() throw() {}
};

template <class T> inline const T &min(const T &left, const T &right)
{
    if (right < left)
        return right;
    return left;
}

template <class T> struct char_traits {
    static size_t length(const T *text) { return strlen(text); }
    static int compare(const T *left, const T *right, size_t size) { return memcmp(left, right, size); }
};

template <class Char, class Traits, class Alloc> class basic_string {
    struct _Rep {
        void _M_destroy(const Alloc &allocator) throw();
        void _M_dispose(const Alloc &allocator)
        {
            if (__builtin_expect(this != &_S_empty_rep(), false))
                if (__gnu_cxx::__exchange_and_add_dispatch(&references, -1) <= 0)
                    _M_destroy(allocator);
        }
        static _Rep &_S_empty_rep()
        {
            void *const storage = reinterpret_cast<void *>(&_S_empty_rep_storage);
            return *reinterpret_cast<_Rep *>(storage);
        }
        Char *_M_refdata() { return reinterpret_cast<Char *>(this + 1); }

        size_t length;
        size_t capacity;
        int references;
        static size_t _S_empty_rep_storage[];
    };

    struct _Alloc_hider : Alloc {
        _Alloc_hider(Char *text, const Alloc &allocator) : Alloc(allocator), _M_p(text) {}
        Char *_M_p;
    };

public:
    basic_string() : _M_dataplus(_Rep::_S_empty_rep()._M_refdata(), Alloc()) {}
    basic_string(const Char *text, const Alloc &allocator = Alloc());
    basic_string(const basic_string &other);
    ~basic_string() { _M_rep()->_M_dispose(this->get_allocator()); }
    basic_string &operator=(const Char *text) { return assign(text); }
    basic_string &operator=(const basic_string &other) { return assign(other); }
    basic_string &assign(const basic_string &other);
    basic_string &assign(const Char *text) { return assign(text, Traits::length(text)); }
    basic_string &assign(const Char *text, size_t count);
    size_t size() const { return _M_rep()->length; }
    const Char *data() const { return _M_data(); }
    // Compares the common part first, then the lengths.
    int compare(const basic_string &other) const
    {
        const size_t otherSize = other.size();
        const size_t ownSize = size();
        const size_t length = min(ownSize, otherSize);
        int result = Traits::compare(_M_data(), other.data(), length);
        if (!result)
            result = _S_compare(ownSize, otherSize);
        return result;
    }
    static int _S_compare(size_t left, size_t right)
    {
        const ptrdiff_t difference = ptrdiff_t(left - right);
        if (difference > 0x7fffffff)
            return 0x7fffffff;
        else if (difference < -0x7fffffff - 1)
            return -0x7fffffff - 1;
        else
            return int(difference);
    }
    const Char *c_str() const { return _M_dataplus._M_p; }
    Alloc get_allocator() const { return _M_dataplus; }

private:
    Char *_M_data() const { return _M_dataplus._M_p; }
    _Rep *_M_rep() const { return &((reinterpret_cast<_Rep *>(_M_data()))[-1]); }

    _Alloc_hider _M_dataplus;
};
typedef basic_string<char, char_traits<char>, allocator<char> > string;

template <class Char, class Traits, class Alloc>
inline bool operator<(const basic_string<Char, Traits, Alloc> &left, const basic_string<Char, Traits, Alloc> &right)
{
    return left.compare(right) < 0;
}

template <class T, class Alloc = allocator<T> > class vector {
public:
    void push_back(const T &value);
    size_t size() const { return last - first; }
    T *begin() const { return first; }
    T *end() const { return last; }
    bool empty() const { return first == last; }
    T &operator[](size_t index) { return first[index]; }

private:
    T *first;
    T *last;
    T *capacity;
};

template <class T> struct less {
    bool operator()(const T &left, const T &right) const { return left < right; }
};

template <class First, class Second> struct pair {
    First first;
    Second second;
};

struct _Rb_tree_node_base {
    int color;
    _Rb_tree_node_base *parent;
    _Rb_tree_node_base *left;
    _Rb_tree_node_base *right;
};

template <class Value> struct _Rb_tree_node : _Rb_tree_node_base {
    Value value;
};

template <class Value> struct _Rb_tree_iterator {
    _Rb_tree_iterator() : _M_node() {}
    explicit _Rb_tree_iterator(_Rb_tree_node<Value> *position) : _M_node(position) {}
    bool operator==(const _Rb_tree_iterator &other) const { return _M_node == other._M_node; }
    bool operator!=(const _Rb_tree_iterator &other) const { return _M_node != other._M_node; }

    Value *operator->() const { return &static_cast<_Rb_tree_node<Value> *>(_M_node)->value; }

    _Rb_tree_node_base *_M_node;
};

template <class Pair> struct _Select1st {
    template <class First, class Second> const First &operator()(const pair<First, Second> &value) const
    {
        return value.first;
    }
};

template <class Key, class Value, class KeyOfValue, class Compare, class Alloc = allocator<Value> > class _Rb_tree {
    typedef _Rb_tree_node<Value> *_Link_type;

public:
    typedef _Rb_tree_iterator<Value> iterator;
    iterator end() { return iterator(static_cast<_Link_type>(&_M_impl._M_header)); }
    iterator find(const Key &key)
    {
        iterator position = _M_lower_bound(_M_begin(), _M_end(), key);
        return (position == end() || _M_impl._M_key_compare(key, _S_key(position._M_node))) ? end() : position;
    }

private:
    typedef const _Rb_tree_node<Value> *_Const_Link_type;
    typedef const _Rb_tree_node_base *_Const_Base_ptr;
    static const Value &_S_value(_Const_Link_type node) { return node->value; }
    static const Key &_S_key(_Const_Link_type node) { return KeyOfValue()(_S_value(node)); }
    static const Value &_S_value(_Const_Base_ptr node) { return static_cast<_Const_Link_type>(node)->value; }
    static const Key &_S_key(_Const_Base_ptr node) { return KeyOfValue()(_S_value(node)); }
    static _Link_type _S_left(_Rb_tree_node_base *node) { return static_cast<_Link_type>(node->left); }
    static _Link_type _S_right(_Rb_tree_node_base *node) { return static_cast<_Link_type>(node->right); }
    _Link_type _M_begin() { return static_cast<_Link_type>(_M_impl._M_header.parent); }
    _Link_type _M_end() { return static_cast<_Link_type>(&_M_impl._M_header); }
    iterator _M_lower_bound(_Link_type node, _Link_type bound, const Key &key)
    {
        while (node != 0)
            if (!_M_impl._M_key_compare(_S_key(node), key)) {
                bound = node;
                node = _S_left(node);
            } else {
                node = _S_right(node);
            }
        return iterator(bound);
    }

    struct _Rb_tree_impl : Alloc {
        Compare _M_key_compare;
        _Rb_tree_node_base _M_header;
        size_t _M_node_count;
    };

    _Rb_tree_impl _M_impl;
};

template <class Key, class T, class Compare = less<Key>, class Alloc = allocator<pair<const Key, T> > > class map {
    typedef _Rb_tree<Key, pair<const Key, T>, _Select1st<pair<const Key, T> >, Compare, Alloc> _Rep_type;

public:
    typedef typename _Rep_type::iterator iterator;
    iterator end() { return _M_t.end(); }
    iterator find(const Key &key) { return _M_t.find(key); }
    size_t count(const Key &key) { return _M_t.find(key) == _M_t.end() ? 0 : 1; }
    T &operator[](const Key &key);

private:
    _Rep_type _M_t;
};
}

namespace glitch {
class IDevice;
}

namespace glf {
namespace debugger {
class Tweakable {
public:
    Tweakable();
    virtual ~Tweakable();
    virtual const char *GetInstanceName() const = 0;
    virtual void *GetXML() const;
    virtual void WriteValues(std::string &values);
    virtual void OnSetValue(const std::string &name) = 0;

protected:
    enum Type { TYPE_FLOAT = 2, TYPE_BOOL = 4 };

    // What the menu knows about one registered variable.
    struct Mapping {
        Mapping(Type type, void *variable) : type(type), variable(variable) {}

        Type type;
        void *variable;
        std::string range;
        std::string description;
    };

    // A node of the tree that groups the tweaks.
    struct Group {
        int unknown_00;
        std::vector<std::string> names;
        unsigned char unknown_10[12];
        Group *parent;

        void add(const char *name) { names.push_back(name); }
    };

    __attribute__((used)) void RegisterVariableName(const char *name)
    {
        if (variables.find(name) == variables.end())
            currentGroup->names.push_back(name);
    }
    void registerInline(const char *name, Type type, void *variable)
    {
        RegisterVariableName(name);
        variables[name] = Mapping(type, variable);
    }

    __attribute__((used)) void SetRangeDesc(const char *name, const char *range, const char *description)
    {
        std::map<std::string, Mapping>::iterator position = variables.find(name);
        if (position != variables.end()) {
            position->second.range = range;
            position->second.description = description;
        }
    }

    std::map<std::string, Mapping> variables;
    unsigned char unknown_1c[32];
    Group *currentGroup;
    std::string instanceName;
    unsigned char unknown_44[16];
};
}
}

namespace glitch {
namespace debugger {
class CTweakable : public glf::debugger::Tweakable {
public:
    CTweakable(void *instance) : instance(instance) {}
    virtual ~CTweakable() {}
    virtual const char *GetInstanceName() const;
    virtual void OnSetValue(const std::string &name);
    virtual const char *getInstanceName() const;
    virtual void onSetValue(const std::string &name);

protected:
    void registerVariable(const char *name, bool &value);
    void registerVariable(const char *name, int &value);
    void registerVariable(const char *name, float &value);
    void registerVariable(const char *name, std::string &value);
    void setRangeDesc(const char *name, const char *range, const char *description);
    void pushGroup(const char *name);
    void popGroup() { currentGroup = currentGroup->parent; }

    void *instance;
};
}
}

static const int LOD_COUNT = 10;

// The far distances of one kind of map segment. The names of the members are inferred.
class MyLodRanges {
public:
    unsigned char unknown_00[56];
    float distances[LOD_COUNT];
    float drivingDistances[LOD_COUNT];
};

class World {
public:
    static World sWorld;

    void UpdateSelectors(const std::string &selector);
};

float GetHiResFarPlaneDistance();

// Debugger panel for the draw distances of the world.
class WorldTweak : public glitch::debugger::CTweakable {
public:
    virtual ~WorldTweak();
    void SwitchSelector(unsigned int selector);

private:
    unsigned int currentSelector;
    MyLodRanges *currentRanges;
    std::map<std::string, MyLodRanges *> lodRanges;
    std::vector<std::string> selectors;
};

void WorldTweak::SwitchSelector(unsigned int selector)
{
    if (selectors.begin() != selectors.end()) {
        const std::string &name = selectors[selector];
        currentSelector = selector;
        MyLodRanges *ranges = lodRanges[name];
        currentRanges = ranges;
        const float farPlane = GetHiResFarPlaneDistance();
        for (int i = 0; i < LOD_COUNT; ++i) {
            char variable[32];
            char range[256];
            sprintf(variable, "lod%d", i);
            ranges->distances[i] = std::min(farPlane, ranges->distances[i]);
            registerInline(variable, TYPE_FLOAT, &ranges->distances[i]);
            sprintf(range, "[%d,%d]", 0, static_cast<int>(farPlane / 100.0f));
            SetRangeDesc(variable, range, "");
            sprintf(variable, "lod%d(driving)", i);
            ranges->drivingDistances[i] = std::min(farPlane, ranges->drivingDistances[i]);
            registerInline(variable, TYPE_FLOAT, &ranges->drivingDistances[i]);
            SetRangeDesc(variable, range, "");
        }
        World::sWorld.UpdateSelectors(name);
    }
}
