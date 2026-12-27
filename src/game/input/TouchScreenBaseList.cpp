// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// The list of active touches, with the parts of the libstdc++ list that it uses.
void *CustomAlloc(unsigned int size);
void CustomFree(void *memory, int category);
inline void *operator new(unsigned int, void *memory) throw() { return memory; }

template <class T> class GameAllocator {};

namespace std {
struct _List_node_base {
    _List_node_base *_M_next;
    _List_node_base *_M_prev;

    static void swap(_List_node_base &x, _List_node_base &y);
    void transfer(_List_node_base *first, _List_node_base *last);
    void hook(_List_node_base *position);
};

template <class T> struct _List_node : public _List_node_base {
    T _M_data;
};

template <class T> struct _List_iterator {
    explicit _List_iterator(_List_node_base *node) : _M_node(node) {}
    T &operator*() const { return static_cast<_List_node<T> *>(_M_node)->_M_data; }
    _List_iterator &operator++()
    {
        _M_node = _M_node->_M_next;
        return *this;
    }
    bool operator==(const _List_iterator &other) const { return _M_node == other._M_node; }
    bool operator!=(const _List_iterator &other) const { return _M_node != other._M_node; }

    _List_node_base *_M_node;
};

template <class T, class Allocator> class list {
public:
    typedef _List_iterator<T> iterator;

    list()
    {
        _M_node._M_next = &_M_node;
        _M_node._M_prev = &_M_node;
    }
    ~list()
    {
        _List_node_base *current = _M_node._M_next;
        while (current != &_M_node) {
            _List_node_base *const node = current;
            current = current->_M_next;
            CustomFree(node, 0);
        }
    }

    iterator begin() { return iterator(_M_node._M_next); }
    iterator end() { return iterator(&_M_node); }
    bool empty() const { return _M_node._M_next == &_M_node; }
    void push_back(const T &value)
    {
        insert(end(), value);
    }
    _List_node<T> *createNode(const T &value)
    {
        _List_node<T> *const node = allocate(1);
        new (static_cast<void *>(&node->_M_data)) T(value);
        return node;
    }
    _List_node<T> *allocate(unsigned int count) { return static_cast<_List_node<T> *>(CustomAlloc(count * sizeof(_List_node<T>))); }
    void insert(iterator position, const T &value)
    {
        _List_node<T> *const node = createNode(value);
        node->hook(position._M_node);
    }
    void swap(list &other) { _List_node_base::swap(_M_node, other._M_node); }
    void splice(iterator position, list &, iterator i)
    {
        iterator j = i;
        ++j;
        if (position == i || position == j)
            return;
        position._M_node->transfer(i._M_node, j._M_node);
    }
    void merge(list &other)
    {
        if (this != &other) {
            iterator first1 = begin();
            iterator last1 = end();
            iterator first2 = other.begin();
            iterator last2 = other.end();
            while (first1 != last1 && first2 != last2) {
                if (*first2 < *first1) {
                    iterator next = first2;
                    ++next;
                    first1._M_node->transfer(first2._M_node, next._M_node);
                    first2 = next;
                } else {
                    ++first1;
                }
            }
            if (first2 != last2)
                last1._M_node->transfer(first2._M_node, last2._M_node);
        }
    }
    void sort()
    {
        if (_M_node._M_next != &_M_node && _M_node._M_next->_M_next != &_M_node) {
            list carry;
            list sorted[64];
            list *fill = &sorted[0];
            list *counter;
            do {
                carry.splice(carry.begin(), *this, begin());
                for (counter = &sorted[0]; counter != fill && !counter->empty(); ++counter) {
                    counter->merge(carry);
                    carry.swap(*counter);
                }
                carry.swap(*counter);
                if (counter == fill)
                    ++fill;
            } while (!empty());
            for (counter = &sorted[1]; counter != fill; ++counter)
                counter->merge(*(counter - 1));
            swap(*(fill - 1));
        }
    }

private:
    _List_node_base _M_node;
};
} // namespace std

namespace glf {
template <typename T> struct Point {
    T x;
    T y;
};
}

typedef std::list<long, GameAllocator<long> > TouchIDList;

// Partial view of the class: only what the list needs.
class TouchScreenBase {
public:
    virtual TouchIDList getTouchIDList() const;

private:
    enum { TOUCH_COUNT = 8 };

    struct TouchPoint {
        glf::Point<short> first;
        glf::Point<short> current;
        glf::Point<short> updated;
        glf::Point<short> displacement;
        glf::Point<short> previous;
        double lastTouchTime;
        bool hasPoints;
        int numPoints;
        int swipeDirection;
        bool active;
        long externalId;
        int type;
    };

    TouchPoint points[TOUCH_COUNT];
};

TouchIDList TouchScreenBase::getTouchIDList() const
{
    TouchIDList ids;
    for (int i = 0; i < TOUCH_COUNT; ++i) {
        if (points[i].active)
            ids.push_back(i);
    }
    ids.sort();
    return ids;
}
