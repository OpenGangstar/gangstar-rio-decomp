// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector --param large-unit-insns=0 --param inline-unit-growth=40
// Not matching yet: 2,736 bytes as in retail since round 12. 658 of retail's 684 words have the same instruction, registers and
// stack places aside; the rest is five pairs of instructions in another order and the place of one block.
// Round 12, five attempts: without the explicit instance of lower_bound, growth 38 to 41 gives the copies of the found position and
// of the length that were missing. What is left:
//   - Retail places the allocation in push_back (0x888 to 0x898) where "length != 0" falls through to it; ours places it after the
//     test of the largest length. allocator::allocate() of the library also tests its argument against max_size(). That test
//     folds away but may change the estimate; here it also makes GCC expand _M_insert_unique before the release of the
//     strings: 2,704 bytes and 597 equal words at best. Instances of ~basic_string(), _M_dispose(), _M_check_len(), _M_insert_aux(),
//     push_back(), _M_allocate(), size() and max_size() do not change that order.
//   - Reads of the stream's tables in another order (0x408 to 0x464), and "sub r0, r2, #8" at 0x75c, which ours has at 0x694.
// The rounds before worked with growth 42 and the instance (2,728 bytes).
// Round 13, two attempts: instances of _M_insert_(), _M_insert_unique(), ~vector(), operator[] and push_back(), alone and together (the
// copy constructor needs GAME_VECTOR_COPY and was not tested), and 20 forms of _M_allocate() and _M_check_len(): the latter all
// give the same code, and no instance puts the allocation in front of the test of the largest length.
// Round 9 found, each by trial:
// 1. The three strings are one array. Retail places them between the 8-byte pairs and the 16-byte stream, and GCC sorts
//    the stack by size; the array also removes two temporary allocators (8 bytes of the frame).
// 2. "value" is declared before "line": variables of equal size take their places in the order of declaration.
// 3. The growth limit 42 to 44 gives retail's list of calls exactly; 46, used before, left out one _M_insert_ body.
// 4. The constructors of the tree iterators take the typed node, as in the library. The search loop then agrees.
// What is left, as retail words per section of 400 bytes that have no counterpart of the same shape:
//   0x000: 3    0x190: 0    0x320: 1    0x4b0: 4    0x640: 1    0x7d0: 5    0x960: 1, and the 14 words of literals
// Causes known so far, which could not be combined yet:
//   - Retail copies the found position once before the comparison (0x380). The library's map::insert between operator[]
//     and _M_insert_unique_, without the explicit instance of lower_bound and with growth 38 to 41, gives that copy and
//     the order of the three returned pairs, but then the stream's address takes the register of the tree.
//   - An explicit instance of vector::_M_check_len places the allocation of push_back (0x880) as in retail, but moves
//     other blocks.
// Round 10, the missing 8 bytes: retail has the copy of the found position (0x380) and, in the comparison after it, a second
// copy of the length and its spill (0x4b0 to 0x640); the draft has other instructions there. The rest only moves.
// Six attempts with the headers of the library itself (NDK r8e, GCC 4.4.3), limits read from -fdump-ipa-inline-details:
// a file with RescaleForIPhone5 and the real map of maps makes GCC emit the local copy of operator[] by itself. With
// findFlashFixes declared only, the copy constructor of the vector not expanded and limit 800, the two expanded
// _M_insert_ of retail follow, but the size is 2,748 bytes, the frame is larger and more instructions differ than here.
// findFlashFixes is in truth a local copy of map<string, FlashFixMap>::operator[] with a constant map.
// 26 written forms in round 9, for the whole function, and one search of 24 growth values. value_type(key, T()) with the copy constructor of
// vector in view gives fewer calls than retail.
// Reads the position and scale corrections that a wide screen needs. The library classes follow
// the headers of GCC 4.4.3; only the members that this file uses are declared.
#define GAME_VECTOR_GROWTH
#include "../../src/game/core/LibraryContainers.h"

void *operator new(size_t size);
void operator delete(void *memory) throw();

namespace std {

template <class T> class allocator {
public:
    allocator() throw() {}
    allocator(const allocator &) throw() {}
    template <class U> allocator(const allocator<U> &) throw() {}
    ~allocator() throw() {}
    size_t max_size() const throw() { return size_t(-1) / sizeof(T); }
    T *allocate(size_t count, const void * = 0) { return static_cast<T *>(::operator new(count * sizeof(T))); }
    void deallocate(T *memory, size_t) { ::operator delete(memory); }
    void construct(T *place, const T &value) { ::new (static_cast<void *>(place)) T(value); }
    void destroy(T *object) { object->~T(); }
};

// The string of the library, whose release retail keeps in line.
template <class T> class basic_string<char, char_traits<char>, allocator<T> > {
    typedef char Char;
    typedef char_traits<char> Traits;
    typedef allocator<T> Alloc;

    struct _Rep {
        void _M_destroy(const Alloc &allocator) throw();
        void _M_dispose(const Alloc &allocator)
        {
            if (__builtin_expect(this != &_S_empty_rep(), false))
                if (__gnu_cxx::__exchange_and_add(&references, -1) <= 0)
                    _M_destroy(allocator);
        }
        static _Rep &_S_empty_rep() { return *reinterpret_cast<_Rep *>(&_S_empty_rep_storage); }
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
    ~basic_string() { _M_rep()->_M_dispose(get_allocator()); }
    size_t size() const { return _M_rep()->length; }
    const Char *data() const { return _M_dataplus._M_p; }
    Alloc get_allocator() const { return _M_dataplus; }
    int compare(const basic_string &other) const
    {
        const size_t size = this->size();
        const size_t otherSize = other.size();
        const size_t length = std::min(size, otherSize);
        int result = Traits::compare(data(), other.data(), length);
        if (!result)
            result = _S_compare(size, otherSize);
        return result;
    }
    int compare(const Char *text) const;

private:
    static int _S_compare(size_t size, size_t otherSize) { return int(size - otherSize); }
    _Rep *_M_rep() const { return &(reinterpret_cast<_Rep *>(_M_dataplus._M_p)[-1]); }

    _Alloc_hider _M_dataplus;
};
typedef basic_string<char, char_traits<char>, allocator<char> > string;

template <class Char, class Traits, class Alloc>
inline bool operator<(const basic_string<Char, Traits, Alloc> &left, const basic_string<Char, Traits, Alloc> &right)
{
    return left.compare(right) < 0;
}

class locale {
public:
    locale() throw();
    ~locale() throw();

private:
    void *implementation;
};

class ios_base {
protected:
    ios_base();

public:
    virtual ~ios_base();

private:
    int unknown_04[27];
};

template <class Char, class Traits> class basic_streambuf {
public:
    virtual ~basic_streambuf() {}

protected:
    basic_streambuf();

private:
    Char *pointers[6];
    locale bufferLocale;
};

enum _Ios_Openmode { _S_in = 8 };

template <class Char, class Traits, class Alloc> class basic_stringbuf : public basic_streambuf<Char, Traits> {
public:
    explicit basic_stringbuf(const basic_string<Char, Traits, Alloc> &text, _Ios_Openmode mode);
    virtual ~basic_stringbuf() {}

private:
    _Ios_Openmode mode;
    basic_string<Char, Traits, Alloc> text;
};

template <class Char, class Traits> class basic_ios : public ios_base {
public:
    virtual ~basic_ios() {}

protected:
    basic_ios() : ios_base(), tie(0), fill(0), fillInit(false), buffer(0), ctype(0), numPut(0), numGet(0) {}
    void init(basic_streambuf<Char, Traits> *buffer);

private:
    void *tie;
    mutable Char fill;
    mutable bool fillInit;
    basic_streambuf<Char, Traits> *buffer;
    const void *ctype;
    const void *numPut;
    const void *numGet;
};

template <class Char, class Traits> class basic_istream : virtual public basic_ios<Char, Traits> {
public:
    explicit basic_istream(basic_streambuf<Char, Traits> *buffer) : count(0) { this->init(buffer); }
    virtual ~basic_istream() { count = 0; }
    basic_istream &operator>>(float &value) { return _M_extract(value); }
    template <class T> basic_istream &_M_extract(T &value);

protected:
    basic_istream() : count(0) { this->init(0); }

private:
    int count;
};

template <class Char, class Traits, class Alloc>
basic_istream<Char, Traits> &operator>>(basic_istream<Char, Traits> &stream, basic_string<Char, Traits, Alloc> &text);

template <class Char, class Traits, class Alloc> class basic_istringstream : public basic_istream<Char, Traits> {
public:
    explicit basic_istringstream(const basic_string<Char, Traits, Alloc> &text, _Ios_Openmode mode = _S_in)
        : basic_istream<Char, Traits>(), buffer(text, mode)
    {
        this->init(&buffer);
    }
    virtual ~basic_istringstream() {}

private:
    basic_stringbuf<Char, Traits, Alloc> buffer;
};
typedef basic_istringstream<char, char_traits<char>, allocator<char> > istringstream;

extern template class basic_string<char, char_traits<char>, allocator<char> >;
extern template class basic_streambuf<char, char_traits<char> >;
extern template class basic_stringbuf<char, char_traits<char>, allocator<char> >;
extern template class basic_ios<char, char_traits<char> >;
extern template class basic_istream<char, char_traits<char> >;
extern template class basic_istringstream<char, char_traits<char>, allocator<char> >;

template <class T> struct less {
    bool operator()(const T &left, const T &right) const { return left < right; }
};

template <class First, class Second> struct pair {
    pair() : first(), second() {}
    explicit pair(const First &first) : first(first), second() {}
    pair(const First &first, const Second &second) : first(first), second(second) {}

    First first;
    Second second;
};

enum _Rb_tree_color { _S_red, _S_black };

struct _Rb_tree_node_base {
    _Rb_tree_color _M_color;
    _Rb_tree_node_base *_M_parent;
    _Rb_tree_node_base *_M_left;
    _Rb_tree_node_base *_M_right;
};

_Rb_tree_node_base *_Rb_tree_increment(_Rb_tree_node_base *node);
const _Rb_tree_node_base *_Rb_tree_increment(const _Rb_tree_node_base *node);
_Rb_tree_node_base *_Rb_tree_decrement(_Rb_tree_node_base *node);
const _Rb_tree_node_base *_Rb_tree_decrement(const _Rb_tree_node_base *node);
void _Rb_tree_insert_and_rebalance(bool insertLeft, _Rb_tree_node_base *node, _Rb_tree_node_base *parent,
                                   _Rb_tree_node_base &header) throw();

template <class Value> struct _Rb_tree_node : _Rb_tree_node_base {
    Value _M_value_field;
};

template <class Value> struct _Rb_tree_iterator {
    _Rb_tree_iterator() : _M_node() {}
    explicit _Rb_tree_iterator(_Rb_tree_node<Value> *node) : _M_node(node) {}
    Value &operator*() const { return static_cast<_Rb_tree_node<Value> *>(_M_node)->_M_value_field; }
    _Rb_tree_iterator &operator--()
    {
        _M_node = _Rb_tree_decrement(_M_node);
        return *this;
    }
    bool operator==(const _Rb_tree_iterator &other) const { return _M_node == other._M_node; }

    _Rb_tree_node_base *_M_node;
};

template <class Value> struct _Rb_tree_const_iterator {
    explicit _Rb_tree_const_iterator(const _Rb_tree_node<Value> *node) : _M_node(node) {}
    _Rb_tree_const_iterator(const _Rb_tree_iterator<Value> &other) : _M_node(other._M_node) {}
    _Rb_tree_const_iterator &operator++()
    {
        _M_node = _Rb_tree_increment(_M_node);
        return *this;
    }
    _Rb_tree_const_iterator &operator--()
    {
        _M_node = _Rb_tree_decrement(_M_node);
        return *this;
    }

    const _Rb_tree_node_base *_M_node;
};

template <class Pair> struct _Select1st {
    template <class First, class Second> const First &operator()(const pair<First, Second> &value) const
    {
        return value.first;
    }
};

template <class Key, class Value, class KeyOfValue, class Compare, class Alloc = allocator<Value> > class _Rb_tree {
    typedef _Rb_tree_node_base *_Base_ptr;
    typedef const _Rb_tree_node_base *_Const_Base_ptr;
    typedef _Rb_tree_node<Value> *_Link_type;
    typedef const _Rb_tree_node<Value> *_Const_Link_type;

public:
    typedef _Rb_tree_iterator<Value> iterator;
    typedef _Rb_tree_const_iterator<Value> const_iterator;

    _Rb_tree() : _M_key_compare(), _M_header(), _M_node_count(0) { _M_initialize(); }
    _Rb_tree(const _Rb_tree &other) : _M_key_compare(other._M_key_compare), _M_header(), _M_node_count(0)
    {
        _M_initialize();
        if (other._M_root() != 0) {
            _M_root() = _M_copy(other._M_begin(), _M_end());
            _M_leftmost() = _S_minimum(_M_root());
            _M_rightmost() = _S_maximum(_M_root());
            _M_node_count = other._M_node_count;
        }
    }
    ~_Rb_tree() { _M_erase(_M_begin()); }

    iterator begin() { return iterator(static_cast<_Link_type>(_M_header._M_left)); }
    iterator end() { return iterator(static_cast<_Link_type>(&_M_header)); }
    size_t size() const { return _M_node_count; }
    iterator lower_bound(const Key &key) { return _M_lower_bound(_M_begin(), _M_end(), key); }
    iterator _M_insert_unique_(const_iterator position, const Value &value);

private:
    iterator _M_insert_(_Const_Base_ptr x, _Const_Base_ptr p, const Value &value);
    pair<iterator, bool> _M_insert_unique(const Value &value);

    void _M_initialize()
    {
        _M_header._M_color = _S_red;
        _M_header._M_parent = 0;
        _M_header._M_left = &_M_header;
        _M_header._M_right = &_M_header;
    }
    _Link_type _M_copy(_Const_Link_type x, _Link_type p);
    void _M_erase(_Link_type x);
    _Link_type _M_clone_node(_Const_Link_type x)
    {
        _Link_type node = _M_create_node(x->_M_value_field);
        node->_M_color = x->_M_color;
        node->_M_left = 0;
        node->_M_right = 0;
        return node;
    }
    static _Base_ptr _S_minimum(_Base_ptr x)
    {
        while (x->_M_left != 0)
            x = x->_M_left;
        return x;
    }
    static _Base_ptr _S_maximum(_Base_ptr x)
    {
        while (x->_M_right != 0)
            x = x->_M_right;
        return x;
    }
    _Base_ptr &_M_root() { return _M_header._M_parent; }
    _Const_Base_ptr _M_root() const { return _M_header._M_parent; }
    _Const_Link_type _M_begin() const { return static_cast<_Const_Link_type>(_M_header._M_parent); }
    void _M_destroy_node(_Link_type node)
    {
        allocator<Value>().destroy(&node->_M_value_field);
        allocator<_Rb_tree_node<Value> >().deallocate(node, 1);
    }
    static _Const_Link_type _S_left(_Const_Base_ptr node) { return static_cast<_Const_Link_type>(node->_M_left); }

    _Link_type _M_create_node(const Value &value)
    {
        _Link_type node = allocator<_Rb_tree_node<Value> >().allocate(1);
        allocator<Value>().construct(&node->_M_value_field, value);
        return node;
    }
    static const Key &_S_key(_Const_Base_ptr node)
    {
        return KeyOfValue()(static_cast<_Const_Link_type>(node)->_M_value_field);
    }
    static _Link_type _S_left(_Base_ptr node) { return static_cast<_Link_type>(node->_M_left); }
    static _Link_type _S_right(_Base_ptr node) { return static_cast<_Link_type>(node->_M_right); }
    static _Const_Link_type _S_right(_Const_Base_ptr node) { return static_cast<_Const_Link_type>(node->_M_right); }
    _Base_ptr &_M_leftmost() { return _M_header._M_left; }
    _Base_ptr &_M_rightmost() { return _M_header._M_right; }
    _Link_type _M_begin() { return static_cast<_Link_type>(_M_header._M_parent); }
    _Link_type _M_end() { return static_cast<_Link_type>(&_M_header); }
    iterator _M_lower_bound(_Link_type x, _Link_type y, const Key &key)
    {
        while (x != 0)
            if (!_M_key_compare(_S_key(x), key)) {
                y = x;
                x = _S_left(x);
            } else {
                x = _S_right(x);
            }
        return iterator(y);
    }

    Compare _M_key_compare;
    _Rb_tree_node_base _M_header;
    size_t _M_node_count;
};

template <class Key, class Value, class KeyOfValue, class Compare, class Alloc>
typename _Rb_tree<Key, Value, KeyOfValue, Compare, Alloc>::iterator
_Rb_tree<Key, Value, KeyOfValue, Compare, Alloc>::_M_insert_(_Const_Base_ptr x, _Const_Base_ptr p, const Value &value)
{
    bool insertLeft = (x != 0 || p == _M_end() || _M_key_compare(KeyOfValue()(value), _S_key(p)));
    _Link_type node = _M_create_node(value);
    _Rb_tree_insert_and_rebalance(insertLeft, node, const_cast<_Base_ptr>(p), _M_header);
    ++_M_node_count;
    return iterator(node);
}

template <class Key, class Value, class KeyOfValue, class Compare, class Alloc>
typename _Rb_tree<Key, Value, KeyOfValue, Compare, Alloc>::iterator
_Rb_tree<Key, Value, KeyOfValue, Compare, Alloc>::_M_insert_unique_(const_iterator position, const Value &value)
{
    if (position._M_node == _M_end()) {
        if (size() > 0 && _M_key_compare(_S_key(_M_rightmost()), KeyOfValue()(value)))
            return _M_insert_(0, _M_rightmost(), value);
        else
            return _M_insert_unique(value).first;
    } else if (_M_key_compare(KeyOfValue()(value), _S_key(position._M_node))) {
        const_iterator before = position;
        if (position._M_node == _M_leftmost())
            return _M_insert_(_M_leftmost(), _M_leftmost(), value);
        else if (_M_key_compare(_S_key((--before)._M_node), KeyOfValue()(value))) {
            if (_S_right(before._M_node) == 0)
                return _M_insert_(0, before._M_node, value);
            else
                return _M_insert_(position._M_node, position._M_node, value);
        } else
            return _M_insert_unique(value).first;
    } else if (_M_key_compare(_S_key(position._M_node), KeyOfValue()(value))) {
        const_iterator after = position;
        if (position._M_node == _M_rightmost())
            return _M_insert_(0, _M_rightmost(), value);
        else if (_M_key_compare(KeyOfValue()(value), _S_key((++after)._M_node))) {
            if (_S_right(position._M_node) == 0)
                return _M_insert_(0, position._M_node, value);
            else
                return _M_insert_(after._M_node, after._M_node, value);
        } else
            return _M_insert_unique(value).first;
    } else
        return iterator(static_cast<_Link_type>(const_cast<_Base_ptr>(position._M_node)));
}

template <class Key, class Value, class KeyOfValue, class Compare, class Alloc>
typename _Rb_tree<Key, Value, KeyOfValue, Compare, Alloc>::_Link_type
_Rb_tree<Key, Value, KeyOfValue, Compare, Alloc>::_M_copy(_Const_Link_type x, _Link_type p)
{
    _Link_type top = _M_clone_node(x);
    top->_M_parent = p;
    if (x->_M_right)
        top->_M_right = _M_copy(_S_right(x), top);
    p = top;
    x = _S_left(x);
    while (x != 0) {
        _Link_type y = _M_clone_node(x);
        p->_M_left = y;
        y->_M_parent = p;
        if (x->_M_right)
            y->_M_right = _M_copy(_S_right(x), y);
        p = y;
        x = _S_left(x);
    }
    return top;
}

template <class Key, class Value, class KeyOfValue, class Compare, class Alloc>
void _Rb_tree<Key, Value, KeyOfValue, Compare, Alloc>::_M_erase(_Link_type x)
{
    while (x != 0) {
        _M_erase(_S_right(x));
        _Link_type y = _S_left(x);
        _M_destroy_node(x);
        x = y;
    }
}

template <class Key, class Value, class KeyOfValue, class Compare, class Alloc>
pair<typename _Rb_tree<Key, Value, KeyOfValue, Compare, Alloc>::iterator, bool>
_Rb_tree<Key, Value, KeyOfValue, Compare, Alloc>::_M_insert_unique(const Value &value)
{
    _Link_type x = _M_begin();
    _Link_type y = _M_end();
    bool less = true;
    while (x != 0) {
        y = x;
        less = _M_key_compare(KeyOfValue()(value), _S_key(x));
        x = less ? _S_left(x) : _S_right(x);
    }
    iterator before = iterator(y);
    if (less) {
        if (before == begin())
            return pair<iterator, bool>(_M_insert_(x, y, value), true);
        else
            --before;
    }
    if (_M_key_compare(_S_key(before._M_node), KeyOfValue()(value)))
        return pair<iterator, bool>(_M_insert_(x, y, value), true);
    return pair<iterator, bool>(before, false);
}

template <class Key, class T, class Compare = less<Key>, class Alloc = allocator<pair<const Key, T> > > class map {
    typedef pair<const Key, T> value_type;

public:
    typedef _Rb_tree<Key, value_type, _Select1st<value_type>, Compare, Alloc> _Rep_type;
    typedef typename _Rep_type::iterator iterator;
    iterator end() { return _M_t.end(); }
    iterator lower_bound(const Key &key) { return _M_t.lower_bound(key); }
    T &operator[](const Key &key)
    {
        iterator position = lower_bound(key);
        if (position == end() || Compare()(key, (*position).first))
            position = _M_t._M_insert_unique_(position, value_type(key));
        return (*position).second;
    }

private:
    _Rep_type _M_t;
};

}

class Stream {
public:
    virtual ~Stream() {}
    virtual void unknown_08();
    void Close();

private:
    bool isOpen;
};

class BufferStream : public Stream {
public:
    void Close();

private:
    char unknown_08[1048];
};

class ResStream : public BufferStream {
public:
    ResStream(const char *name, int flags);
    virtual ~ResStream();
};

class DataStream : public Stream {
public:
    enum endian { LittleEndian, BigEndian };

    DataStream(Stream &stream, endian order);
    virtual ~DataStream() {}
    virtual void unknown_08();
    int ReadInt();
    void ReadString(char *text, int size);

private:
    Stream *stream;
    bool swapBytes;
};

struct FlashElementFix {
    enum eProperty { PROPERTY_X = 0, PROPERTY_Y = 1, PROPERTY_XSCALE = 2, PROPERTY_YSCALE = 3 }; // names inferred

    FlashElementFix(eProperty property, float value) : property(property), value(value) {}

    unsigned char property;
    float value;
};

typedef std::vector<FlashElementFix, std::allocator<FlashElementFix> > FlashElementFixes;

typedef std::map<std::string, std::vector<FlashElementFix, std::allocator<FlashElementFix> > > FlashFixMap;

FlashFixMap &findFlashFixes(const std::string &menu); // unnamed in retail; name inferred

void LoadRescaleForIPhone5Data()
{
    ResStream file("./RescaleForIPhone5Data.array", 1);
    DataStream stream(file, DataStream::LittleEndian);
    const int count = stream.ReadInt();
    std::string names[3]; // menu, element and property
    for (int i = 0; i < count; ++i) {
        float value;
        char text[1024];
        stream.ReadString(text, sizeof(text));
        std::string line(text);
        std::istringstream words(line);
        words >> names[0] >> names[1] >> names[2] >> value;
        FlashElementFix::eProperty property;
        if (names[2] == "_x")
            property = FlashElementFix::PROPERTY_X;
        if (names[2] == "_y")
            property = FlashElementFix::PROPERTY_Y;
        if (names[2] == "_xscale")
            property = FlashElementFix::PROPERTY_XSCALE;
        if (names[2] == "_yscale")
            property = FlashElementFix::PROPERTY_YSCALE;
        findFlashFixes(names[0])[names[1]].push_back(FlashElementFix(property, value));
    }
    stream.Close();
    file.Close();
}
