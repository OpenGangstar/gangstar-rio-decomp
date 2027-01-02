// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector -fno-unit-at-a-time -finline-limit=300 --param large-unit-insns=0 --param inline-unit-growth=159
// The position and scale corrections that a wide screen needs: RescaleForIPhone5 (0x5b7df0) applies them to a Flash menu and
// LoadRescaleForIPhone5Data (0x5b7fb0) reads them. Both share one file, because GCC only makes its own copy of
// map::operator[] with the constant map g_fixes (0x5c7c94) when it sees all callers.
// -finline-limit=300 is the default of the NDK for ARM code. The growth limit stands for the rest of retail's file: in a file with
// the functions of 0x5b32d0 to 0x5c7a04 both come out the same without it. It is calculated from -fdump-ipa-inline-details: GCC has
// to stop right after it has expanded _M_insert_ into LoadRescaleForIPhone5Data, and 158 to 160 do that.
typedef __SIZE_TYPE__ size_t;

extern "C" int sprintf(char *text, const char *format, ...);

void *operator new(size_t size);
void operator delete(void *memory) throw();
inline void *operator new(size_t, void *place) throw() { return place; }

// The parts of libstdc++ that the two functions use, in the layers of the library: GCC's choice of the calls that it expands
// depends on the size of every layer. Names that appear in retail's symbols are the library's, the others are ours.
namespace std {

void __throw_bad_alloc() __attribute__((noreturn));
void __throw_length_error(const char *message) __attribute__((noreturn));

}

namespace __gnu_cxx {

int __exchange_and_add(volatile int *value, int amount);

template <class T> class new_allocator {
public:
    new_allocator() throw() {}
    new_allocator(const new_allocator &) throw() {}
    template <class U> new_allocator(const new_allocator<U> &) throw() {}
    ~new_allocator() throw() {}

    size_t max_size() const throw() { return size_t(-1) / sizeof(T); }
    T *allocate(size_t count, const void * = 0)
    {
        if (__builtin_expect(count > this->max_size(), false))
            std::__throw_bad_alloc();
        return static_cast<T *>(::operator new(count * sizeof(T)));
    }
    void deallocate(T *memory, size_t) { ::operator delete(memory); }
    void construct(T *place, const T &value) { ::new ((void *)place) T(value); }
    void destroy(T *object) { object->~T(); }
};

template <class Pointer, class Container> class __normal_iterator {
public:
    explicit __normal_iterator(const Pointer &pointer) : current(pointer) {}
    __typeof__(*Pointer()) &operator*() const { return *current; }
    Pointer operator->() const { return current; }
    __normal_iterator &operator++()
    {
        ++current;
        return *this;
    }
    const Pointer &base() const { return current; }

private:
    Pointer current;
};

template <class Pointer, class Container>
inline bool operator!=(const __normal_iterator<Pointer, Container> &left, const __normal_iterator<Pointer, Container> &right)
{
    return left.base() != right.base();
}

template <class Pointer, class Container>
inline int operator-(const __normal_iterator<Pointer, Container> &left, const __normal_iterator<Pointer, Container> &right)
{
    return left.base() - right.base();
}

}

namespace std {

template <class T> inline const T &min(const T &a, const T &b)
{
    if (b < a)
        return b;
    return a;
}

template <class T> inline const T &max(const T &a, const T &b)
{
    if (a < b)
        return b;
    return a;
}

template <class T> class allocator : public __gnu_cxx::new_allocator<T> {
public:
    template <class U> struct rebind {
        typedef allocator<U> other;
    };

    allocator() throw() {}
    allocator(const allocator &other) throw() : __gnu_cxx::new_allocator<T>(other) {}
    template <class U> allocator(const allocator<U> &) throw() {}
    ~allocator() throw() {}
};

template <class Char> struct char_traits;

template <> struct char_traits<char> {
    static int compare(const char *first, const char *second, size_t count) { return __builtin_memcmp(first, second, count); }
};

template <class Char, class Traits, class Alloc> class basic_string {
    struct _Rep_base {
        size_t length;
        size_t capacity;
        int references;
    };

    struct _Rep : _Rep_base {
        static size_t _S_empty_rep_storage[];
        static _Rep &_S_empty_rep()
        {
            void *storage = reinterpret_cast<void *>(&_S_empty_rep_storage);
            return *reinterpret_cast<_Rep *>(storage);
        }

        Char *_M_refdata() throw() { return reinterpret_cast<Char *>(this + 1); }
        void _M_dispose(const Alloc &allocator)
        {
            if (__builtin_expect(this != &_S_empty_rep(), false))
                if (__gnu_cxx::__exchange_and_add(&this->references, -1) <= 0)
                    _M_destroy(allocator);
        }
        void _M_destroy(const Alloc &allocator) throw();
    };

    struct _Alloc_hider : Alloc {
        _Alloc_hider(Char *text, const Alloc &allocator) : Alloc(allocator), _M_p(text) {}
        Char *_M_p;
    };

public:
    basic_string() : _M_dataplus(_Rep::_S_empty_rep()._M_refdata(), Alloc()) {}
    basic_string(const basic_string &other);
    basic_string(const Char *text, const Alloc &allocator = Alloc());
    ~basic_string() { _M_rep()->_M_dispose(this->get_allocator()); }

    size_t size() const { return _M_rep()->length; }
    const Char *c_str() const { return _M_data(); }
    const Char *data() const { return _M_data(); }
    Alloc get_allocator() const { return _M_dataplus; }
    int compare(const basic_string &other) const
    {
        const size_t size = this->size();
        const size_t otherSize = other.size();
        const size_t length = std::min(size, otherSize);
        int result = Traits::compare(_M_data(), other.data(), length);
        if (!result)
            result = _S_compare(size, otherSize);
        return result;
    }
    int compare(const Char *text) const;

private:
    static int _S_compare(size_t size, size_t otherSize)
    {
        const int difference = int(size - otherSize);
        return difference;
    }
    Char *_M_data() const { return _M_dataplus._M_p; }
    _Rep *_M_rep() const { return &((reinterpret_cast<_Rep *>(_M_data()))[-1]); }

    mutable _Alloc_hider _M_dataplus;
};
typedef basic_string<char, char_traits<char>, allocator<char> > string;

template <class Char, class Traits, class Alloc>
inline bool operator==(const basic_string<Char, Traits, Alloc> &left, const Char *right)
{
    return left.compare(right) == 0;
}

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

enum _Ios_Openmode { _S_in = 8 };

template <class Char, class Traits> class basic_streambuf {
public:
    virtual ~basic_streambuf() {}

protected:
    basic_streambuf();

private:
    Char *pointers[6];
    locale bufferLocale;
};

template <class Char, class Traits, class Alloc> class basic_stringbuf : public basic_streambuf<Char, Traits> {
public:
    explicit basic_stringbuf(const basic_string<Char, Traits, Alloc> &text, _Ios_Openmode mode);

private:
    _Ios_Openmode mode;
    basic_string<Char, Traits, Alloc> text;
};

template <class Char, class Traits> class basic_ios : public ios_base {
public:
    virtual ~basic_ios() {}

protected:
    basic_ios() : ios_base(), tie(0), fill(Char()), fillInit(false), buffer(0), ctype(0), numPut(0), numGet(0) {}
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
    virtual ~basic_istream() { count = 0; }
    basic_istream &operator>>(float &value) { return _M_extract(value); }

protected:
    basic_istream() : count(0) { this->init(0); }
    template <class T> basic_istream &_M_extract(T &value);

private:
    int count;
};

template <class Char, class Traits, class Alloc>
basic_istream<Char, Traits> &operator>>(basic_istream<Char, Traits> &stream, basic_string<Char, Traits, Alloc> &text);

template <class Char, class Traits, class Alloc> class basic_istringstream : public basic_istream<Char, Traits> {
public:
    explicit basic_istringstream(const basic_string<Char, Traits, Alloc> &text, _Ios_Openmode mode = _S_in)
        : basic_istream<Char, Traits>(), buffer(text, _Ios_Openmode(mode | _S_in))
    {
        this->init(&buffer);
    }
    ~basic_istringstream() {}

private:
    basic_stringbuf<Char, Traits, Alloc> buffer;
};
typedef basic_istringstream<char, char_traits<char>, allocator<char> > istringstream;

// The library holds these instances.
extern template class basic_string<char, char_traits<char>, allocator<char> >;
extern template class basic_streambuf<char, char_traits<char> >;
extern template class basic_stringbuf<char, char_traits<char>, allocator<char> >;
extern template class basic_ios<char, char_traits<char> >;
extern template class basic_istream<char, char_traits<char> >;
extern template class basic_istringstream<char, char_traits<char>, allocator<char> >;

template <class From, class To, class Alloc>
inline To *__uninitialized_copy_a(From first, From last, To *result, Alloc &)
{
    To *current = result;
    for (; first != last; ++first, ++current)
        ::new (static_cast<void *>(&*current)) To(*first);
    return current;
}

template <class T> inline T *copy_backward(T *first, T *last, T *result)
{
    for (int count = last - first; count > 0; --count)
        *--result = *--last;
    return result;
}

template <class T, class Alloc> struct _Vector_base {
    struct _Vector_impl : Alloc {
        T *_M_start;
        T *_M_finish;
        T *_M_end_of_storage;

        _Vector_impl() : Alloc(), _M_start(0), _M_finish(0), _M_end_of_storage(0) {}
        _Vector_impl(const Alloc &allocator) : Alloc(allocator), _M_start(0), _M_finish(0), _M_end_of_storage(0) {}
    };

    Alloc &_M_get_Tp_allocator() { return *static_cast<Alloc *>(&this->_M_impl); }
    const Alloc &_M_get_Tp_allocator() const { return *static_cast<const Alloc *>(&this->_M_impl); }

    _Vector_base() : _M_impl() {}
    _Vector_base(size_t count, const Alloc &allocator) : _M_impl(allocator)
    {
        this->_M_impl._M_start = this->_M_allocate(count);
        this->_M_impl._M_finish = this->_M_impl._M_start;
        this->_M_impl._M_end_of_storage = this->_M_impl._M_start + count;
    }
    ~_Vector_base()
    {
        _M_deallocate(this->_M_impl._M_start, this->_M_impl._M_end_of_storage - this->_M_impl._M_start);
    }

    T *_M_allocate(size_t count) { return count != 0 ? _M_impl.allocate(count) : 0; }
    void _M_deallocate(T *memory, size_t count)
    {
        if (memory)
            _M_impl.deallocate(memory, count);
    }

    _Vector_impl _M_impl;
};

// The elements of this file need no destruction.
template <class T, class Alloc = allocator<T> > class vector : protected _Vector_base<T, Alloc> {
    typedef _Vector_base<T, Alloc> _Base;
    using _Base::_M_get_Tp_allocator;

public:
    typedef __gnu_cxx::__normal_iterator<T *, vector> iterator;
    typedef __gnu_cxx::__normal_iterator<const T *, vector> const_iterator;

    vector() : _Base() {}
    vector(const vector &other) : _Base(other.size(), other._M_get_Tp_allocator())
    {
        this->_M_impl._M_finish =
            std::__uninitialized_copy_a(other.begin(), other.end(), this->_M_impl._M_start, _M_get_Tp_allocator());
    }

    iterator begin() { return iterator(this->_M_impl._M_start); }
    const_iterator begin() const { return const_iterator(this->_M_impl._M_start); }
    iterator end() { return iterator(this->_M_impl._M_finish); }
    const_iterator end() const { return const_iterator(this->_M_impl._M_finish); }
    size_t size() const { return size_t(this->_M_impl._M_finish - this->_M_impl._M_start); }
    size_t max_size() const { return _M_get_Tp_allocator().max_size(); }
    void push_back(const T &value)
    {
        if (this->_M_impl._M_finish != this->_M_impl._M_end_of_storage) {
            this->_M_impl.construct(this->_M_impl._M_finish, value);
            ++this->_M_impl._M_finish;
        } else {
            _M_insert_aux(end(), value);
        }
    }

private:
    void _M_insert_aux(iterator position, const T &value);
    size_t _M_check_len(size_t count, const char *message) const
    {
        if (max_size() - size() < count)
            __throw_length_error(message);
        const size_t length = size() + std::max(size(), count);
        return (length < size() || length > max_size()) ? max_size() : length;
    }
};

template <class T, class Alloc> void vector<T, Alloc>::_M_insert_aux(iterator position, const T &value)
{
    if (this->_M_impl._M_finish != this->_M_impl._M_end_of_storage) {
        this->_M_impl.construct(this->_M_impl._M_finish, *(this->_M_impl._M_finish - 1));
        ++this->_M_impl._M_finish;
        T copy = value;
        std::copy_backward(position.base(), this->_M_impl._M_finish - 2, this->_M_impl._M_finish - 1);
        *position = copy;
    } else {
        const size_t length = _M_check_len(size_t(1), "vector::_M_insert_aux");
        const size_t before = position - begin();
        T *newStart(this->_M_allocate(length));
        T *newFinish(newStart);
        this->_M_impl.construct(newStart + before, value);
        newFinish = 0;
        newFinish =
            std::__uninitialized_copy_a(this->_M_impl._M_start, position.base(), newStart, _M_get_Tp_allocator());
        ++newFinish;
        newFinish =
            std::__uninitialized_copy_a(position.base(), this->_M_impl._M_finish, newFinish, _M_get_Tp_allocator());
        _M_deallocate(this->_M_impl._M_start, this->_M_impl._M_end_of_storage - this->_M_impl._M_start);
        this->_M_impl._M_start = newStart;
        this->_M_impl._M_finish = newFinish;
        this->_M_impl._M_end_of_storage = newStart + length;
    }
}

template <class T> struct less {
    bool operator()(const T &left, const T &right) const { return left < right; }
};

template <class First, class Second> struct pair {
    pair(const First &first, const Second &second) : first(first), second(second) {}

    First first;
    Second second;
};

template <class Pair> struct _Select1st {
    template <class First, class Second> const First &operator()(const pair<First, Second> &value) const
    {
        return value.first;
    }
};

enum _Rb_tree_color { _S_red, _S_black };

struct _Rb_tree_node_base {
    static _Rb_tree_node_base *_S_minimum(_Rb_tree_node_base *node)
    {
        while (node->_M_left != 0)
            node = node->_M_left;
        return node;
    }
    static _Rb_tree_node_base *_S_maximum(_Rb_tree_node_base *node)
    {
        while (node->_M_right != 0)
            node = node->_M_right;
        return node;
    }

    _Rb_tree_color _M_color;
    _Rb_tree_node_base *_M_parent;
    _Rb_tree_node_base *_M_left;
    _Rb_tree_node_base *_M_right;
};

template <class Value> struct _Rb_tree_node : public _Rb_tree_node_base {
    Value _M_value_field;
};

_Rb_tree_node_base *_Rb_tree_increment(_Rb_tree_node_base *node);
const _Rb_tree_node_base *_Rb_tree_increment(const _Rb_tree_node_base *node);
_Rb_tree_node_base *_Rb_tree_decrement(_Rb_tree_node_base *node);
const _Rb_tree_node_base *_Rb_tree_decrement(const _Rb_tree_node_base *node);
void _Rb_tree_insert_and_rebalance(const bool insertLeft, _Rb_tree_node_base *node, _Rb_tree_node_base *parent,
                                   _Rb_tree_node_base &header);

template <class Value> struct _Rb_tree_iterator {
    explicit _Rb_tree_iterator(_Rb_tree_node<Value> *node) : _M_node(node) {}
    Value &operator*() const { return static_cast<_Rb_tree_node<Value> *>(_M_node)->_M_value_field; }
    Value *operator->() const { return &static_cast<_Rb_tree_node<Value> *>(_M_node)->_M_value_field; }
    _Rb_tree_iterator &operator++()
    {
        _M_node = _Rb_tree_increment(_M_node);
        return *this;
    }
    _Rb_tree_iterator &operator--()
    {
        _M_node = _Rb_tree_decrement(_M_node);
        return *this;
    }
    bool operator==(const _Rb_tree_iterator &other) const { return _M_node == other._M_node; }
    bool operator!=(const _Rb_tree_iterator &other) const { return _M_node != other._M_node; }

    _Rb_tree_node_base *_M_node;
};

template <class Value> struct _Rb_tree_const_iterator {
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

template <class Key, class Value, class KeyOfValue, class Compare, class Alloc = allocator<Value> > class _Rb_tree {
    typedef typename Alloc::template rebind<_Rb_tree_node<Value> >::other NodeAllocator;
    typedef _Rb_tree_node_base *_Base_ptr;
    typedef const _Rb_tree_node_base *_Const_Base_ptr;
    typedef _Rb_tree_node<Value> *_Link_type;
    typedef const _Rb_tree_node<Value> *_Const_Link_type;

public:
    typedef _Rb_tree_iterator<Value> iterator;
    typedef _Rb_tree_const_iterator<Value> const_iterator;

    _Rb_tree() {}
    _Rb_tree(const _Rb_tree &other) : _M_impl(other._M_impl._M_key_compare, other._M_get_Node_allocator())
    {
        if (other._M_root() != 0) {
            _M_root() = _M_copy(other._M_begin(), _M_end());
            _M_leftmost() = _S_minimum(_M_root());
            _M_rightmost() = _S_maximum(_M_root());
            _M_impl._M_node_count = other._M_impl._M_node_count;
        }
    }
    ~_Rb_tree() { _M_erase(_M_begin()); }

    Compare key_comp() const { return _M_impl._M_key_compare; }
    iterator begin() { return iterator(static_cast<_Link_type>(this->_M_impl._M_header._M_left)); }
    iterator end() { return iterator(static_cast<_Link_type>(&this->_M_impl._M_header)); }
    size_t size() const { return _M_impl._M_node_count; }
    iterator lower_bound(const Key &key) { return _M_lower_bound(_M_begin(), _M_end(), key); }
    pair<iterator, bool> _M_insert_unique(const Value &value);
    iterator _M_insert_unique_(const_iterator position, const Value &value);

private:
    struct _Rb_tree_impl : public NodeAllocator {
        Compare _M_key_compare;
        _Rb_tree_node_base _M_header;
        size_t _M_node_count;

        _Rb_tree_impl() : NodeAllocator(), _M_key_compare(), _M_header(), _M_node_count(0) { _M_initialize(); }
        _Rb_tree_impl(const Compare &compare, const NodeAllocator &allocator)
            : NodeAllocator(allocator), _M_key_compare(compare), _M_header(), _M_node_count(0)
        {
            _M_initialize();
        }

    private:
        void _M_initialize()
        {
            this->_M_header._M_color = _S_red;
            this->_M_header._M_parent = 0;
            this->_M_header._M_left = &this->_M_header;
            this->_M_header._M_right = &this->_M_header;
        }
    };

    NodeAllocator &_M_get_Node_allocator() { return *static_cast<NodeAllocator *>(&this->_M_impl); }
    const NodeAllocator &_M_get_Node_allocator() const { return *static_cast<const NodeAllocator *>(&this->_M_impl); }
    Alloc get_allocator() const { return Alloc(_M_get_Node_allocator()); }
    _Link_type _M_get_node() { return _M_impl.NodeAllocator::allocate(1); }
    void _M_put_node(_Link_type node) { _M_impl.NodeAllocator::deallocate(node, 1); }
    _Link_type _M_create_node(const Value &value)
    {
        _Link_type node = _M_get_node();
        get_allocator().construct(&node->_M_value_field, value);
        return node;
    }
    void _M_destroy_node(_Link_type node)
    {
        get_allocator().destroy(&node->_M_value_field);
        _M_put_node(node);
    }
    _Link_type _M_clone_node(_Const_Link_type other)
    {
        _Link_type node = _M_create_node(other->_M_value_field);
        node->_M_color = other->_M_color;
        node->_M_left = 0;
        node->_M_right = 0;
        return node;
    }

    _Base_ptr &_M_root() { return this->_M_impl._M_header._M_parent; }
    _Const_Base_ptr _M_root() const { return this->_M_impl._M_header._M_parent; }
    _Base_ptr &_M_leftmost() { return this->_M_impl._M_header._M_left; }
    _Base_ptr &_M_rightmost() { return this->_M_impl._M_header._M_right; }
    _Link_type _M_begin() { return static_cast<_Link_type>(this->_M_impl._M_header._M_parent); }
    _Const_Link_type _M_begin() const { return static_cast<_Const_Link_type>(this->_M_impl._M_header._M_parent); }
    _Link_type _M_end() { return static_cast<_Link_type>(&this->_M_impl._M_header); }

    static const Value &_S_value(_Const_Link_type node) { return node->_M_value_field; }
    static const Value &_S_value(_Const_Base_ptr node) { return static_cast<_Const_Link_type>(node)->_M_value_field; }
    static const Key &_S_key(_Const_Link_type node) { return KeyOfValue()(_S_value(node)); }
    static const Key &_S_key(_Const_Base_ptr node) { return KeyOfValue()(_S_value(node)); }
    static _Link_type _S_left(_Base_ptr node) { return static_cast<_Link_type>(node->_M_left); }
    static _Const_Link_type _S_left(_Const_Base_ptr node) { return static_cast<_Const_Link_type>(node->_M_left); }
    static _Link_type _S_right(_Base_ptr node) { return static_cast<_Link_type>(node->_M_right); }
    static _Const_Link_type _S_right(_Const_Base_ptr node) { return static_cast<_Const_Link_type>(node->_M_right); }
    static _Base_ptr _S_minimum(_Base_ptr node) { return _Rb_tree_node_base::_S_minimum(node); }
    static _Base_ptr _S_maximum(_Base_ptr node) { return _Rb_tree_node_base::_S_maximum(node); }

    iterator _M_insert_(_Const_Base_ptr x, _Const_Base_ptr parent, const Value &value);
    _Link_type _M_copy(_Const_Link_type x, _Link_type parent);
    void _M_erase(_Link_type x);
    iterator _M_lower_bound(_Link_type x, _Link_type y, const Key &key);

    _Rb_tree_impl _M_impl;
};

template <class Key, class Value, class KeyOfValue, class Compare, class Alloc>
typename _Rb_tree<Key, Value, KeyOfValue, Compare, Alloc>::iterator
_Rb_tree<Key, Value, KeyOfValue, Compare, Alloc>::_M_insert_(_Const_Base_ptr x, _Const_Base_ptr parent, const Value &value)
{
    bool insertLeft = (x != 0 || parent == _M_end() || _M_impl._M_key_compare(KeyOfValue()(value), _S_key(parent)));
    _Link_type node = _M_create_node(value);
    _Rb_tree_insert_and_rebalance(insertLeft, node, const_cast<_Base_ptr>(parent), this->_M_impl._M_header);
    ++_M_impl._M_node_count;
    return iterator(node);
}

// Copies a subtree: recursively to the right, in a loop to the left.
template <class Key, class Value, class KeyOfValue, class Compare, class Alloc>
typename _Rb_tree<Key, Value, KeyOfValue, Compare, Alloc>::_Link_type
_Rb_tree<Key, Value, KeyOfValue, Compare, Alloc>::_M_copy(_Const_Link_type x, _Link_type parent)
{
    _Link_type top = _M_clone_node(x);
    top->_M_parent = parent;
    if (x->_M_right)
        top->_M_right = _M_copy(_S_right(x), top);
    parent = top;
    x = _S_left(x);
    while (x != 0) {
        _Link_type node = _M_clone_node(x);
        parent->_M_left = node;
        node->_M_parent = parent;
        if (x->_M_right)
            node->_M_right = _M_copy(_S_right(x), node);
        parent = node;
        x = _S_left(x);
    }
    return top;
}

template <class Key, class Value, class KeyOfValue, class Compare, class Alloc>
void _Rb_tree<Key, Value, KeyOfValue, Compare, Alloc>::_M_erase(_Link_type x)
{
    while (x != 0) {
        _M_erase(_S_right(x));
        _Link_type left = _S_left(x);
        _M_destroy_node(x);
        x = left;
    }
}

template <class Key, class Value, class KeyOfValue, class Compare, class Alloc>
typename _Rb_tree<Key, Value, KeyOfValue, Compare, Alloc>::iterator
_Rb_tree<Key, Value, KeyOfValue, Compare, Alloc>::_M_lower_bound(_Link_type x, _Link_type y, const Key &key)
{
    while (x != 0) {
        if (!_M_impl._M_key_compare(_S_key(x), key)) {
            y = x;
            x = _S_left(x);
        } else {
            x = _S_right(x);
        }
    }
    return iterator(y);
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
        less = _M_impl._M_key_compare(KeyOfValue()(value), _S_key(x));
        x = less ? _S_left(x) : _S_right(x);
    }
    iterator before = iterator(y);
    if (less) {
        if (before == begin())
            return pair<iterator, bool>(_M_insert_(x, y, value), true);
        else
            --before;
    }
    if (_M_impl._M_key_compare(_S_key(before._M_node), KeyOfValue()(value)))
        return pair<iterator, bool>(_M_insert_(x, y, value), true);
    return pair<iterator, bool>(before, false);
}

// Inserts next to the given position if the order allows it.
template <class Key, class Value, class KeyOfValue, class Compare, class Alloc>
typename _Rb_tree<Key, Value, KeyOfValue, Compare, Alloc>::iterator
_Rb_tree<Key, Value, KeyOfValue, Compare, Alloc>::_M_insert_unique_(const_iterator position, const Value &value)
{
    if (position._M_node == _M_end()) {
        if (size() > 0 && _M_impl._M_key_compare(_S_key(_M_rightmost()), KeyOfValue()(value)))
            return _M_insert_(0, _M_rightmost(), value);
        else
            return _M_insert_unique(value).first;
    } else if (_M_impl._M_key_compare(KeyOfValue()(value), _S_key(position._M_node))) {
        const_iterator before = position;
        if (position._M_node == _M_leftmost()) {
            return _M_insert_(_M_leftmost(), _M_leftmost(), value);
        } else if (_M_impl._M_key_compare(_S_key((--before)._M_node), KeyOfValue()(value))) {
            if (_S_right(before._M_node) == 0)
                return _M_insert_(0, before._M_node, value);
            else
                return _M_insert_(position._M_node, position._M_node, value);
        } else {
            return _M_insert_unique(value).first;
        }
    } else if (_M_impl._M_key_compare(_S_key(position._M_node), KeyOfValue()(value))) {
        const_iterator after = position;
        if (position._M_node == _M_rightmost()) {
            return _M_insert_(0, _M_rightmost(), value);
        } else if (_M_impl._M_key_compare(KeyOfValue()(value), _S_key((++after)._M_node))) {
            if (_S_right(position._M_node) == 0)
                return _M_insert_(0, position._M_node, value);
            else
                return _M_insert_(after._M_node, after._M_node, value);
        } else {
            return _M_insert_unique(value).first;
        }
    } else {
        return iterator(static_cast<_Link_type>(const_cast<_Base_ptr>(position._M_node)));
    }
}

template <class Key, class T, class Compare = less<Key>, class Alloc = allocator<pair<const Key, T> > > class map {
public:
    typedef pair<const Key, T> value_type;

private:
    typedef typename Alloc::template rebind<value_type>::other PairAllocator;
    typedef _Rb_tree<Key, value_type, _Select1st<value_type>, Compare, PairAllocator> _Rep_type;

public:
    typedef typename _Rep_type::iterator iterator;

    map() : _M_t() {}
    map(const map &other) : _M_t(other._M_t) {}

    iterator begin() { return _M_t.begin(); }
    iterator end() { return _M_t.end(); }
    Compare key_comp() const { return _M_t.key_comp(); }
    iterator lower_bound(const Key &key) { return _M_t.lower_bound(key); }
    iterator insert(iterator position, const value_type &value) { return _M_t._M_insert_unique_(position, value); }
    T &operator[](const Key &key)
    {
        iterator position = lower_bound(key);
        if (position == end() || key_comp()(key, (*position).first))
            position = insert(position, value_type(key, T()));
        return (*position).second;
    }

private:
    _Rep_type _M_t;
};

}

// Other functions of the same retail file release strings too. This instance stands for them: with a caller left outside,
// GCC keeps _M_dispose as a call in its copy of map::operator[] (0x5c7c94).
template std::basic_string<char, std::char_traits<char>, std::allocator<char> >::~basic_string();

// Partial views of the game's classes: only what the two functions use. The members called unknown_ have no known meaning.
struct FlashElementFix {
    enum eProperty { PROPERTY_X = 0, PROPERTY_Y = 1, PROPERTY_XSCALE = 2, PROPERTY_YSCALE = 3 }; // names inferred

    const char *getPropertyName() const
    {
        switch (property) {
        case PROPERTY_X:
            return "_x";
        case PROPERTY_Y:
            return "_y";
        case PROPERTY_XSCALE:
            return "_xscale";
        case PROPERTY_YSCALE:
            return "_yscale";
        }
    }

    const char *getValueAsString()
    {
        static char val_out[16];
        sprintf(val_out, "%f", value);
        return val_out;
    }

    FlashElementFix(eProperty property, float value) : property(property), value(value) {}

    unsigned char property;
    float value;
};

typedef std::vector<FlashElementFix> FlashElementFixes;
typedef std::map<std::string, FlashElementFixes> FlashFixMap;

namespace gameswf {

class Character;

class ASValue {
public:
    ASValue(const char *text) : type(0), flags(0) { setString(text); }
    ~ASValue() { dropRefs(); }
    void setString(const char *text);
    void dropRefs();

private:
    signed char type;
    signed char flags;
    int number[2];
};

class CharacterHandle {
public:
    CharacterHandle(Character *character);
    ~CharacterHandle();
    void setMember(const char *name, const ASValue &value);

private:
    unsigned char unknown_00[36];
};

class RenderFX {
public:
    CharacterHandle find(const char *name, CharacterHandle parent);
};

}

class MenuFlash : public gameswf::RenderFX {
};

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
    char *ReadString(char *text, int size);

private:
    Stream *stream;
    bool swapBytes;
};

// The corrections of every menu, by element. Retail reaches the map through the global offset table, so it is not static.
std::map<std::string, FlashFixMap> g_fixes;

void RescaleForIPhone5(std::string menu, MenuFlash *flash)
{
    FlashFixMap &fixes = g_fixes[menu];
    for (FlashFixMap::iterator it = fixes.begin(); it != fixes.end(); ++it) {
        gameswf::CharacterHandle element = flash->find(it->first.c_str(), gameswf::CharacterHandle(0));
        for (FlashElementFixes::iterator fix = it->second.begin(); fix != it->second.end(); ++fix) {
            element.setMember(fix->getPropertyName(), gameswf::ASValue(fix->getValueAsString()));
        }
    }
}

// Reads the position and scale corrections that a wide screen needs.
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
        g_fixes[names[0]][names[1]].push_back(FlashElementFix(property, value));
    }
    stream.Close();
    file.Close();
}
