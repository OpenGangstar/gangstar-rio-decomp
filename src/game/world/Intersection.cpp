// FLAGS: -O3 -fno-strict-aliasing -fsigned-char

typedef unsigned int size_t;
void *operator new(size_t size);
void operator delete(void *memory);
inline void *operator new(size_t, void *place) throw() { return place; }

// The parts of libstdc++'s list that the assignment uses.
namespace std {

struct _List_node_base {
    void transfer(_List_node_base *first, _List_node_base *last);
    void hook(_List_node_base *position);
    void unhook();

    _List_node_base *_M_next;
    _List_node_base *_M_prev;
};

template <class T> struct _List_node : _List_node_base {
    T _M_data;
};

template <class T> class list {
    typedef _List_node<T> Node;

public:
    class iterator {
    public:
        explicit iterator(_List_node_base *node) : _M_node(node) {}
        T &operator*() const { return static_cast<Node *>(_M_node)->_M_data; }
        iterator &operator++()
        {
            _M_node = _M_node->_M_next;
            return *this;
        }
        bool operator==(const iterator &other) const { return _M_node == other._M_node; }
        bool operator!=(const iterator &other) const { return _M_node != other._M_node; }

        _List_node_base *_M_node;
    };

    class const_iterator {
    public:
        explicit const_iterator(const _List_node_base *node) : _M_node(node) {}
        const T &operator*() const { return static_cast<const Node *>(_M_node)->_M_data; }
        const_iterator &operator++()
        {
            _M_node = _M_node->_M_next;
            return *this;
        }
        bool operator==(const const_iterator &other) const { return _M_node == other._M_node; }
        bool operator!=(const const_iterator &other) const { return _M_node != other._M_node; }

        const _List_node_base *_M_node;
    };

    list(const_iterator first, const_iterator last)
    {
        _M_init();
        for (; first != last; ++first)
            push_back(*first);
    }
    ~list() { _M_clear(); }

    list &operator=(const list &other)
    {
        if (this != &other) {
            iterator first1 = begin();
            iterator last1 = end();
            const_iterator first2 = other.begin();
            const_iterator last2 = other.end();
            for (; first1 != last1 && first2 != last2; ++first1, ++first2)
                *first1 = *first2;
            if (first2 == last2)
                erase(first1, last1);
            else
                insert(last1, first2, last2);
        }
        return *this;
    }

    iterator begin() { return iterator(_M_head._M_next); }
    iterator end() { return iterator(&_M_head); }
    const_iterator begin() const { return const_iterator(_M_head._M_next); }
    const_iterator end() const { return const_iterator(&_M_head); }
    bool empty() const { return _M_head._M_next == &_M_head; }

    void push_back(const T &value) { _M_insert(end(), value); }
    void insert(iterator position, const_iterator first, const_iterator last)
    {
        list added(first, last);
        splice(position, added);
    }
    void splice(iterator position, list &other)
    {
        if (!other.empty())
            _M_transfer(position, other.begin(), other.end());
    }
    iterator erase(iterator position)
    {
        iterator next(position._M_node->_M_next);
        _M_erase(position);
        return next;
    }
    iterator erase(iterator first, iterator last)
    {
        while (first != last)
            first = erase(first);
        return last;
    }

private:
    void _M_init()
    {
        _M_head._M_next = &_M_head;
        _M_head._M_prev = &_M_head;
    }
    Node *_M_create_node(const T &value)
    {
        Node *node = static_cast<Node *>(::operator new(sizeof(Node)));
        ::new (static_cast<void *>(&node->_M_data)) T(value);
        return node;
    }
    void _M_insert(iterator position, const T &value)
    {
        Node *node = _M_create_node(value);
        node->hook(position._M_node);
    }
    void _M_erase(iterator position)
    {
        position._M_node->unhook();
        ::operator delete(static_cast<Node *>(position._M_node));
    }
    void _M_transfer(iterator position, iterator first, iterator last)
    {
        position._M_node->transfer(first._M_node, last._M_node);
    }
    void _M_clear()
    {
        Node *current = static_cast<Node *>(_M_head._M_next);
        while (current != &_M_head) {
            Node *node = current;
            current = static_cast<Node *>(current->_M_next);
            ::operator delete(node);
        }
    }

    _List_node_base _M_head;
};

}

// A junction of roads. Only the types of the members are known; the names are placeholders by offset.
struct Intersection {
    // Written out, because retail holds a copy of the implicit assignment.
    // Stand-in for users elsewhere in the retail file: without used GCC does not emit this function.
    __attribute__((used)) Intersection &operator=(const Intersection &other)
    {
        unknown_00 = other.unknown_00;
        unknown_08 = other.unknown_08;
        unknown_0c = other.unknown_0c;
        unknown_10 = other.unknown_10;
        unknown_14 = other.unknown_14;
        return *this;
    }

    std::list<int> unknown_00;
    float unknown_08;
    float unknown_0c;
    float unknown_10;
    float unknown_14;
};
