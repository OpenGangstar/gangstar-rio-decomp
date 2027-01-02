// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
//
// WorldTweak::SwitchSelector, 0x3f0214: 2608 bytes, equal to retail; 3 of 652 words differ.
//
// Sections by retail offset:
//   0x000-0x190  entry, map lookup, far plane                       exact
//   0x190-0x34c  first registration and Mapping                     exact
//   0x34c-0x464  first SetRangeDesc                                 exact but for the minimum of two lengths
//   0x464-0x634  second registration and Mapping                    exact
//   0x634-0x770  second SetRangeDesc, UpdateSelectors               exact
//   0x770-0xa30  push_back of new names, string releases, literals  exact
//
// What is left is one operand order: the minimum of the two lengths in the loop of the first SetRangeDesc is
// "cmp r4, r7" with two moves in retail and has its operands exchanged here (+0x3a4, three words). It follows the
// numbers of SSA versions that inlining reuses.
//
// Round 14, six attempts (searches of 32 to 48 forms). The six exchanged compares of a string's _Rep are gone since the
// distances are limited by a conditional expression instead of std::min(). With std::min() for just one of the two
// distances the three words above agree, but five of those compares are exchanged again. No effect on that: an explicit
// instance of vector<string>::size(), "used" on or off for the helpers, accessors for the distances, other forms of the
// tests, of the range text and of the entry. Dividing farPlane by 100 before the loop also changes which compares agree.
//
// Round 17, six attempts (searches of 42 to 48 forms), none below 3 words. No effect: seven ways to limit the distances
// that keep a conditional, registerVariable() and setRangeDesc() of CTweakable as the helpers, in one or two levels (retail
// has both out of line at 0x38b7fc and 0x38bb2c), and the place of the buffers, of the range values and of the first test.
// What changes the set of exchanged compares is the kind of loop together with the place of the division by 100. A do
// loop with "const float limit = farPlane / 100" in front of it has the minimum at +0x3a4 right, but four other words
// differ from +0x610 on.
//
// Round 18, two attempts (48 forms each), none below 3 words: the do loop with and without a limit in front of it, each
// with a conditional or std::min() on either distance, and with an unsigned index, a reference to the ranges, a reference
// to the distance or a local for the limited distance. These names have no effect. An "if" that stores only the larger
// distances is 4 to 12 bytes shorter. -fno-unit-at-a-time exchanges other compares, but leaves the best forms at 3 and 4.
//
// Round 13: with the real headers of libstdc++ 4.4.3 the registers of the sizes in all four finds agree, and 9 words
// are left instead of 16. The cause is one line of the library, "extern template class basic_string<char>", together
// with compare() as it is in the library, own size first. The same line made the constructor of PhysicTweaks match.
// Attempts after that (six): the constructor of Mapping per type, an early return and the negated == in SetRangeDesc,
// currentRanges assigned first, empty() for the first test, the buffers outside the loop, vector<string> as an extern
// template: all give the same 9 words. currentRanges read again in the loop: 2560 bytes.
//
// From earlier rounds: what brought it from 2596 bytes is that early inlining stays enabled, World's instance is an
// object and not a pointer, and _Rb_tree has the library's separate _S_value and _S_key for links and for base
// pointers, which settles all stack slots. No effect: either order of the end() compares, a named Group or Mapping, a
// base class for _Rep, the bounds checks in _S_compare, -fno-toplevel-reorder, the constructor of Update2Debugs in front.
//
// Round 23 (w13), four attempts (searches of 42, 42, 42 and 36 forms), none below 3 words. Explicit instances of min(),
// less, operator<, find(), end(), the iterator's == and vector<string>::size(): only operator< and _M_lower_bound() have an
// effect. Instances of find() and _M_lower_bound() together give the minimum at +0x3a4 right, but exchange seven compares
// of a string's _Rep with the empty one. The same set comes from a do loop with an integer limit in front of it. Both
// with other limits of the distances, "used" on or off for the three helpers, and other forms of _M_dispose(), the lower
// bound, find() and compare(): 6 words or more.
//
// The debugger panels: glf's Tweakable, glitch's CTweakable and the parts of the standard library that they expand
// in line. The names of the members are inferred. The containers follow the layout of the GNU library.
// Round 15, six attempts (searches of 47 or 48 forms), still three words. The compares depend only on the values that
// this function itself names: an integer limit in front of the loop, std::min() on one or both distances, and members that
// limit or return a distance move the difference between the compare of the lengths (+0x3a4), the releases of the strings
// (+0x294, +0x324, +0x420) and back. Layers inside the string, the map, Mapping and the two registration helpers do not
// matter. The best forms have three words, always with the compare of the lengths among them.
//
// Further round (w05), four attempts (searches of 45, 36, 40 and 45 forms), none below 3 words. The cause of +0x3a4:
// reassoc2 puts the higher SSA number first in MIN_EXPR, and the hoisted length of the search key gets its number in PRE
// ("pretmp.333", the 28th temporary) from the names that phicprop1 released. Retail needs a number below that of the
// length in the node (212); here it is 491, and the next one in the list would be 179. So one released name too many
// stands between the 6th (the empty _Rep, 344, which has to stay between 172 and 351) and the 28th. Those names are
// merges of the four lengths that the alias pass leaves outside its partition, four per block, and of the partition.
// The do loop with a float limit gives the 34 that is needed there, but 413 to the empty _Rep, hence its four words.
// No effect on the names: locals or references for the distances, pointers for the name and World, arrays by pointer
// (36 to 39 words, other stack slots), Mapping with a type argument, empty(), references as arguments of the helpers, an
// early return in SetRangeDesc. RegisterVariableName written out in the caller changes the stack slots (22 words).
//
// Round 23 (w08), two attempts (searches of 8 and 35 forms), none below 3 words. No effect on the three words: one of
// the distances limited through a predicate or a function, by value or by reference (the other one plain), the range
// limit through a function, Mapping filled through a reference or a function, and the test for the end as a member.
// The search for a name as a member that returns a bool gives 17 words in one statement and 53 or 59 with two
// returns; one that returns a pointer gives 2624 bytes. The names that PRE takes do not move: with the test for the
// end or the search in one statement as a member the key's length still gets 491 and the node's length 212.
//
// Round 30 (w13), six attempts (39, 32, 45, 44, 40 and 45 forms), none below 3 words. The form of the addresses does change the
// compares: with "ranges->distances + i" in place of "&ranges->distances[i]" for one of the two arguments the minimum at +0x3a4
// is right, but four compares of a _Rep (+0x610, +0x620, +0x630, +0x848) are exchanged. Crossed with the kind of loop, a float
// or integer limit in front of it, and std::min(), these forms only move between about ten fixed sets of compares, and the
// set without any was not among them. Other forms of the assignment for both distances change the stack slots (36 words).
// No effect: size and type of the empty _Rep's storage and of World, a volatile counter, finer flags (-fwrapv,
// -finline-limit=300, -funswitch-loops). Worse: strict aliasing (122 words), -O2, -ffast-math.
// Single probes without effect: the reference or the untyped pointer as the argument of the helper, a reference to the
// Mapping in SetRangeDesc, and other forms of _Select1st, operator-> and operator[]. Other code: count() in place of find(),
// a named Mapping, and the division after the conversion to int.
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
        const size_t ownSize = this->size();
        const size_t otherSize = other.size();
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

// As in the library: the members of std::string are compiled there and only expanded in line here.
extern template class basic_string<char, char_traits<char>, allocator<char> >;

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
        Mapping(float *variable) : type(TYPE_FLOAT), variable(variable) {}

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
    void registerInline(const char *name, float *variable)
    {
        RegisterVariableName(name);
        variables[name] = Mapping(variable);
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
            ranges->distances[i] = ranges->distances[i] < farPlane ? ranges->distances[i] : farPlane;
            registerInline(variable, &ranges->distances[i]);
            sprintf(range, "[%d,%d]", 0, static_cast<int>(farPlane / 100.0f));
            SetRangeDesc(variable, range, "");
            sprintf(variable, "lod%d(driving)", i);
            ranges->drivingDistances[i] = ranges->drivingDistances[i] < farPlane ? ranges->drivingDistances[i] : farPlane;
            registerInline(variable, &ranges->drivingDistances[i]);
            SetRangeDesc(variable, range, "");
        }
        World::sWorld.UpdateSelectors(name);
    }
}
