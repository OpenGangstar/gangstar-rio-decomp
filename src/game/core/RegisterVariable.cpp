// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param large-unit-insns=192
// Retail reached GCC's inlining limit in this unit: one of the strings is released by a call and
// the others in line. The parameter is fitted and stands in for the size of the retail source file.
#include <stddef.h>

inline void *operator new(size_t, void *place) throw() { return place; }

namespace __gnu_cxx {

int __exchange_and_add(volatile int *value, int amount);

template <class Pointer, class Container>
class __normal_iterator {
public:
    explicit __normal_iterator(const Pointer &pointer) : current(pointer) {}

private:
    Pointer current;
};

}

// The parts of libstdc++ 4.4.3 that this file uses.
namespace std {

template <class T>
inline const T &min(const T &a, const T &b)
{
    return b < a ? b : a;
}

template <class T>
class allocator {
public:
    allocator() throw() {}
    allocator(const allocator &) throw() {}
    ~allocator() throw() {}
};

template <class T>
struct char_traits {
    static size_t length(const T *text) { return __builtin_strlen(text); }
    static int compare(const T *first, const T *second, size_t count) { return __builtin_memcmp(first, second, count); }
};

template <class T, class Traits, class Allocator>
class basic_string {
public:
    basic_string() : text(_Rep::_S_empty_rep().data()) {}
    basic_string(const T *text, const Allocator &allocator = Allocator());
    basic_string(const basic_string &other);
    ~basic_string() { rep()->_M_dispose(Allocator()); }

    basic_string &operator=(const basic_string &other) { return assign(other); }
    basic_string &operator=(const T *text) { return assign(text); }
    basic_string &assign(const basic_string &other);
    basic_string &assign(const T *text) { return assign(text, Traits::length(text)); }
    basic_string &assign(const T *text, size_t length);
    basic_string &append(const T *text);
    size_t size() const { return rep()->length; }
    const T *data() const { return text; }
    // Retail calls this function, except in the loop of the tree search.
    int compare(const basic_string &other) const;
    int compareInline(const basic_string &other) const
    {
        const size_t size = this->size();
        const size_t otherSize = other.size();
        const size_t length = std::min(size, otherSize);
        int result = Traits::compare(text, other.data(), length);
        if (!result)
            result = int(size - otherSize);
        return result;
    }

private:
    struct _Rep {
        size_t length;
        size_t capacity;
        int references;

        static size_t _S_empty_rep_storage[];
        static _Rep &_S_empty_rep() { return *reinterpret_cast<_Rep *>(&_S_empty_rep_storage); }
        T *data() { return reinterpret_cast<T *>(this + 1); }
        void _M_dispose(const Allocator &allocator)
        {
            if (__builtin_expect(this != &_S_empty_rep(), false))
                if (__gnu_cxx::__exchange_and_add(&references, -1) <= 0)
                    _M_destroy(allocator);
        }
        void _M_destroy(const Allocator &allocator) throw();
    };

    _Rep *rep() const { return reinterpret_cast<_Rep *>(text) - 1; }

    T *text;
};

typedef basic_string<char, char_traits<char>, allocator<char> > string;
// Stand-in for the same declaration in the library's header: without it void RegisterVariable<int> does not match.
extern template class basic_string<char, char_traits<char>, allocator<char> >;

template <class First, class Second>
struct pair {
    pair(const First &first, const Second &second) : first(first), second(second) {}

    First first;
    Second second;
};

template <class T>
inline void _Destroy(T *first, T *last)
{
    for (; first != last; ++first)
        first->~T();
}

template <class T, class Allocator = allocator<T> >
class vector {
public:
    typedef __gnu_cxx::__normal_iterator<T *, vector> iterator;

    iterator end() { return iterator(finish); }
    void clear()
    {
        _Destroy(start, finish);
        finish = start;
    }
    void push_back(const T &value);

private:
    void _M_insert_aux(iterator position, const T &value);

    T *start;
    T *finish;
    T *endOfStorage;
};

}

extern "C" size_t strlen(const char *text);

namespace std {

template <class T>
struct less {
    bool operator()(const T &left, const T &right) const { return left.compare(right) < 0; }
};

struct _Rb_tree_node_base {
    int color;
    _Rb_tree_node_base *parent;
    _Rb_tree_node_base *left;
    _Rb_tree_node_base *right;
};

template <class Value>
struct _Rb_tree_node : _Rb_tree_node_base {
    Value value;
};

template <class Value>
struct _Rb_tree_iterator {
    explicit _Rb_tree_iterator(_Rb_tree_node_base *node) : node(node) {}
    Value *operator->() const { return &static_cast<_Rb_tree_node<Value> *>(node)->value; }
    bool operator==(const _Rb_tree_iterator &other) const { return node == other.node; }
    bool operator!=(const _Rb_tree_iterator &other) const { return node != other.node; }

    _Rb_tree_node_base *node;
};

template <class Key, class T, class Compare = less<Key>, class Allocator = allocator<pair<const Key, T> > >
class map {
public:
    typedef pair<const Key, T> value_type;
    typedef _Rb_tree_iterator<value_type> iterator;

    iterator end() { return iterator(&header); }
    iterator find(const Key &key)
    {
        iterator position = _M_lower_bound(begin(), static_cast<Node *>(&header), key);
        return (position == end() || key.compare(position->first) < 0) ? end() : position;
    }
    T &operator[](const Key &key);

private:
    typedef _Rb_tree_node<value_type> Node;

    Node *begin() { return static_cast<Node *>(header.parent); }
    iterator _M_lower_bound(Node *node, Node *bound, const Key &key)
    {
        while (node != 0) {
            if (!(node->value.first.compareInline(key) < 0)) {
                bound = node;
                node = static_cast<Node *>(node->left);
            } else {
                node = static_cast<Node *>(node->right);
            }
        }
        return iterator(bound);
    }

    Compare compare;
    _Rb_tree_node_base header;
    size_t count;
};

}

namespace glf {
namespace debugger {

class Tweakable {
public:
    // Describes a variable that the debugger can change.
    struct Mapping {
        enum Type { INTEGER = 1 };

        Mapping(int *value) : type(INTEGER), value(value) {}

        Type type;
        void *value;
        std::string range; // Both names are inferred.
        std::string unit;
    };

    // A node of the tree that groups the variables.
    struct Group {
        int unknown_00;
        std::vector<std::string> names;
    };

    virtual ~Tweakable();

    void RegisterVariableName(const char *name)
    {
        if (mappings.find(name) == mappings.end())
            currentGroup->names.push_back(name);
    }
    void setRange(const char *name, const char *range) // Name inferred.
    {
        std::map<std::string, Mapping>::iterator mapping = mappings.find(name);
        if (mapping != mappings.end()) {
            mapping->second.range = range;
            mapping->second.unit = "";
        }
    }

    std::map<std::string, Mapping> mappings;
    unsigned char unknown_1c[32];
    Group *currentGroup;
};

}
}

namespace glitch {
namespace debugger {
class CTweakable : public glf::debugger::Tweakable {
};
}
}

// Registers an integer that the tweak menu can change, together with its range.
template <class T>
void RegisterVariable(glitch::debugger::CTweakable *tweakable, const char *name, T &value, const char *range)
{
    tweakable->RegisterVariableName(name);
    tweakable->mappings[name] = glf::debugger::Tweakable::Mapping(&value);
    tweakable->setRange(name, range);
}

// Retail has this instance as a separate function.
template void RegisterVariable<int>(glitch::debugger::CTweakable *tweakable, const char *name, int &value,
                                    const char *range);
