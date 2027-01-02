// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-unit-at-a-time
// WorldPart::Remove. The library declarations follow libstdc++ of GCC 4.4 and hold only what this file uses.
// The class views are partial; members named unknown_ have no confirmed use.
//
// Not matching: the size is exact (2432 bytes) and 601 of 608 words agree. Only two adjacent cold blocks at the end of the
// function are exchanged: "the root of the set is null" (retail first) and "found in case 3 of std::find" (retail
// second), with the seven branches that lead to them.
//
// What fixed the rest:
// - _M_deallocate_node calls __deque_buf_size as the library does. That second caller keeps GCC from expanding
//   __deque_buf_size early, so _M_set_node stays a call in the three unlikely cases of std::find.
// - "segment = 0" after the delete. Without it the null test of delete gives the loop two latches, GCC sees two nested
//   loops and estimates twice the frequency.
// - The explicit instances below, as other functions of the original file use the same members.
// The order of the two blocks depends on frequencies: GCC gives the null root 12 and needs 19 (a fifth of the entry) to
// place it one round earlier. A 50 percent state test overshoots. Tried without effect: forms of the loop, of the state
// test and of the comparison with end(), and instances of the members of set, deque and queue.
// Read from the block order dump: the block for "found" must stay at 47 or less while the null root needs 19, so the
// probability of a null root must lie between 6.8 and 17 percent; GCC estimates 4.5 percent here. The state test cannot
// be the cause. Latest round, 2 attempts: 9 forms of the state test and of the helpers, and 36 single or paired explicit
// instances of the set and tree members. None is better than 7 words.
// Round 11, one attempt: with the original headers of libstdc++ 4.4.3 the function has 2444 to 2468 bytes, and the null
// root gets the same 4.5 percent (a loop exit, shared by two exits). A loop with one exit would get 9 percent, which
// fits, but no source form for it is known.
// Round 12, two attempts (45 and 18 forms), none better than 7 words. The destructor call with operator delete in place
// of delete gives the same code. A test "segment &&" in the state condition changes the frequencies: with delete the size
// is 2536, with the destructor call it stays 2432 but 124 instructions differ. Nested tests give the same as "&&".
// isLoaded() with an early return gives 2456 bytes; a helper with the erase gives the same code as this file. The state
// test has 28 percent here; the null root needs about 44 to 50 percent if the state test were the cause.
// Round 13, three attempts, none better than 7 words.
//   1. 23 forms of the end of the loop: "continue" in the state test, the delete in both branches, helpers for the delete
//      and for the whole step, kept and not kept. Two deletes lengthen the prologue, and the two blocks stay exchanged.
//   2. 12 sets of instances with the original headers of libstdc++ 4.4.3. With an explicit instance of
//      _Rb_tree::_M_erase(), which retail shares at 0x409b3c, the size is 2432 and only the same two blocks and one
//      comparison differ. The library declarations of this file are therefore right, and the cause is outside the library.
//   3. 22 further sets on top of that (operator-, _M_set_node(), ++, +=, push_back(), copy_backward()). Without the instance
//      of the whole iterator class the size falls to 2176 or 2216.
// Round 15, one search (41 forms), none better than 7 words: a switch for the state test (2456 bytes), a local flag, size()
// in the loop test (2524), "while (true)" with a break or return, a do loop, other forms of the loop of equal_range(), and
// equal_range() kept or as an explicit instance (2428 bytes, other registers).
// Replay of the block reordering heap: changing the key of any other waiting block does not bring the null root in front
// of "found in case 3". Only its own frequency does, and it must be 19 to 26 (7.1 to 9.7 percent).
// Round 16, one search (29 forms of the state test, of the erase and of the delete, in place and as inline helpers, kept and
// not kept): the two blocks stay exchanged in every form.
// Round 18, five searches (170 builds), with -fno-unit-at-a-time, which retail's file was very likely built with.
// - With that flag 29 words were wrong. The iterators that copy() and copy_backward() take by value stood in exchanged stack
//   slots. GCC now compiles Remove before the separate copies of the library functions, and the explicit instances of
//   __copy_move_a2() and __copy_move_backward_a2() had made up for the other order. Instances of copy() and
//   copy_backward() themselves are right with the flag. deque<SSegmentExt *, GameAllocator>::_M_insert_aux(), which retail
//   has at 0x410cc4, calls both for the same iterators.
// - Of the members of the iterator only operator--() is needed. It is one more caller of _M_set_node().
// - A merged file of the five functions from LoadGraphicalMap() to UpdateStreaming() does not replace these instances.
// - The 7 words of the null root stay.
// Round 20, three attempts (42, 40 and 24 builds), none better than 7 words.
//   1. "extern template" on each member of the set, the tree, the deque, the queue and their iterators, and on eight groups.
//      Most change nothing. equal_range() and erase() give 2424 to 2440 bytes with other registers.
//   2. Five forms of the delete with eight of these sets. Without "segment = 0" the two blocks stand in retail's order, for a
//      reason now known: the entry has 45 instead of 95, so the block after the test of case 3 (39) passes the limit of the
//      first round (half of the entry). The test is then not the end of a trace, "found in case 3" gets no bonus, and the null
//      root (12) comes before it (11). But the same estimate raises the calls of _M_set_node() in cases 3 and 2 above 0.1 per
//      call of Remove(), and GCC expands them (2436 bytes). Retail keeps all three as calls. So the loop must count as 10
//      rounds when GCC expands functions and as more than 12 when it orders the blocks, or that test itself differs.
//   3. Limits for the growth of the unit do not stop the expansion of these calls.
typedef __SIZE_TYPE__ size_t;
typedef __PTRDIFF_TYPE__ ptrdiff_t;

void operator delete(void *memory);

namespace std {
template <typename T>
class allocator {
public:
    void deallocate(T *memory, size_t) { ::operator delete(memory); }
};

template <typename T>
struct less {
    bool operator()(const T &a, const T &b) const { return a < b; }
};

template <typename T>
struct _Identity {
    const T &operator()(const T &value) const { return value; }
};

template <typename A, typename B>
struct pair {
    pair(const A &a, const B &b) : first(a), second(b) {}

    A first;
    B second;
};

struct _Rb_tree_node_base {
    int _M_color;
    _Rb_tree_node_base *_M_parent;
    _Rb_tree_node_base *_M_left;
    _Rb_tree_node_base *_M_right;
};

_Rb_tree_node_base *_Rb_tree_increment(_Rb_tree_node_base *node);
_Rb_tree_node_base *_Rb_tree_rebalance_for_erase(_Rb_tree_node_base *node, _Rb_tree_node_base &header);

template <typename T>
struct _Rb_tree_node : public _Rb_tree_node_base {
    T _M_value_field;
};

template <typename T>
struct _Rb_tree_iterator {
    explicit _Rb_tree_iterator(_Rb_tree_node_base *node) : _M_node(node) {}
    _Rb_tree_iterator operator++(int)
    {
        _Rb_tree_iterator previous = *this;
        _M_node = _Rb_tree_increment(_M_node);
        return previous;
    }
    bool operator==(const _Rb_tree_iterator &other) const { return _M_node == other._M_node; }
    bool operator!=(const _Rb_tree_iterator &other) const { return _M_node != other._M_node; }

    _Rb_tree_node_base *_M_node;
};

template <typename Key, typename Value, typename KeyOfValue, typename Compare, typename Alloc>
class _Rb_tree {
    typedef _Rb_tree_node<Value> Node;

public:
    typedef _Rb_tree_iterator<Value> iterator;

    iterator begin() { return iterator(header._M_left); }
    iterator end() { return iterator(&header); }
    size_t size() const { return nodeCount; }
    void clear()
    {
        _M_erase(root());
        header._M_left = &header;
        header._M_parent = 0;
        header._M_right = &header;
        nodeCount = 0;
    }
    void erase(iterator position)
    {
        Node *node = static_cast<Node *>(_Rb_tree_rebalance_for_erase(position._M_node, header));
        ::operator delete(node);
        --nodeCount;
    }
    void erase(iterator first, iterator last)
    {
        if (first == begin() && last == end())
            clear();
        else
            while (first != last)
                erase(first++);
    }
    pair<iterator, iterator> equal_range(const Key &key)
    {
        Node *x = root();
        Node *y = static_cast<Node *>(&header);
        while (x != 0) {
            if (Compare()(KeyOfValue()(x->_M_value_field), key)) {
                x = right(x);
            } else if (Compare()(key, KeyOfValue()(x->_M_value_field))) {
                y = x;
                x = left(x);
            } else {
                Node *xu = x;
                Node *yu = y;
                y = x;
                x = left(x);
                xu = right(xu);
                return pair<iterator, iterator>(_M_lower_bound(x, y, key), _M_upper_bound(xu, yu, key));
            }
        }
        return pair<iterator, iterator>(iterator(y), iterator(y));
    }
    size_t erase(const Key &key)
    {
        pair<iterator, iterator> range = equal_range(key);
        const size_t oldSize = size();
        erase(range.first, range.second);
        return oldSize - size();
    }

private:
    Node *root() { return static_cast<Node *>(header._M_parent); }
    static Node *left(_Rb_tree_node_base *node) { return static_cast<Node *>(node->_M_left); }
    static Node *right(_Rb_tree_node_base *node) { return static_cast<Node *>(node->_M_right); }
    iterator _M_lower_bound(Node *x, Node *y, const Key &key)
    {
        while (x != 0) {
            if (!Compare()(KeyOfValue()(x->_M_value_field), key)) {
                y = x;
                x = left(x);
            } else {
                x = right(x);
            }
        }
        return iterator(y);
    }
    iterator _M_upper_bound(Node *x, Node *y, const Key &key)
    {
        while (x != 0) {
            if (Compare()(key, KeyOfValue()(x->_M_value_field))) {
                y = x;
                x = left(x);
            } else {
                x = right(x);
            }
        }
        return iterator(y);
    }
    void _M_erase(_Rb_tree_node<Value> *node);

    Compare compare;
    _Rb_tree_node_base header;
    size_t nodeCount;
};

template <typename T>
class set {
public:
    size_t erase(const T &value) { return tree.erase(value); }

private:
    _Rb_tree<T, T, _Identity<T>, less<T>, allocator<T> > tree;
};

inline size_t __deque_buf_size(size_t size) { return size < 512 ? size_t(512 / size) : size_t(1); }

template <typename T, typename Reference, typename Pointer>
struct _Deque_iterator {
    typedef _Deque_iterator<T, T &, T *> iterator;

    static size_t _S_buffer_size() { return __deque_buf_size(sizeof(T)); }

    _Deque_iterator(const iterator &other)
        : _M_cur(other._M_cur), _M_first(other._M_first), _M_last(other._M_last), _M_node(other._M_node)
    {
    }
    Reference operator*() const { return *_M_cur; }
    _Deque_iterator &operator++()
    {
        ++_M_cur;
        if (_M_cur == _M_last) {
            _M_set_node(_M_node + 1);
            _M_cur = _M_first;
        }
        return *this;
    }
    _Deque_iterator &operator--()
    {
        if (_M_cur == _M_first) {
            _M_set_node(_M_node - 1);
            _M_cur = _M_last;
        }
        --_M_cur;
        return *this;
    }
    _Deque_iterator &operator+=(ptrdiff_t n)
    {
        const ptrdiff_t offset = n + (_M_cur - _M_first);
        if (offset >= 0 && offset < ptrdiff_t(_S_buffer_size())) {
            _M_cur += n;
        } else {
            const ptrdiff_t nodeOffset = offset > 0 ? offset / ptrdiff_t(_S_buffer_size())
                                                    : -ptrdiff_t((-offset - 1) / _S_buffer_size()) - 1;
            _M_set_node(_M_node + nodeOffset);
            _M_cur = _M_first + (offset - nodeOffset * ptrdiff_t(_S_buffer_size()));
        }
        return *this;
    }
    _Deque_iterator operator+(ptrdiff_t n) const
    {
        _Deque_iterator result = *this;
        return result += n;
    }
    void _M_set_node(T **node)
    {
        _M_node = node;
        _M_first = *node;
        _M_last = _M_first + ptrdiff_t(_S_buffer_size());
    }
    bool operator==(const _Deque_iterator &other) const { return _M_cur == other._M_cur; }
    bool operator!=(const _Deque_iterator &other) const { return !(*this == other); }

    T *_M_cur;
    T *_M_first;
    T *_M_last;
    T **_M_node;
};

template <typename T, typename Reference, typename Pointer>
inline ptrdiff_t operator-(const _Deque_iterator<T, Reference, Pointer> &x,
                           const _Deque_iterator<T, Reference, Pointer> &y)
{
    return ptrdiff_t(_Deque_iterator<T, Reference, Pointer>::_S_buffer_size()) * (x._M_node - y._M_node - 1)
           + (x._M_cur - x._M_first) + (y._M_last - y._M_cur);
}

struct random_access_iterator_tag {
};

template <typename Iterator>
inline random_access_iterator_tag __iterator_category(const Iterator &)
{
    return random_access_iterator_tag();
}

template <typename Iterator, typename T>
inline Iterator __find(Iterator first, Iterator last, const T &value, random_access_iterator_tag)
{
    ptrdiff_t trips = (last - first) >> 2;
    for (; trips > 0; --trips) {
        if (*first == value)
            return first;
        ++first;
        if (*first == value)
            return first;
        ++first;
        if (*first == value)
            return first;
        ++first;
        if (*first == value)
            return first;
        ++first;
    }
    switch (last - first) {
    case 3:
        if (*first == value)
            return first;
        ++first;
    case 2:
        if (*first == value)
            return first;
        ++first;
    case 1:
        if (*first == value)
            return first;
        ++first;
    case 0:
    default:
        return last;
    }
}

template <typename Iterator, typename T>
inline Iterator find(Iterator first, Iterator last, const T &value)
{
    return std::__find(first, last, value, std::__iterator_category(first));
}

template <typename Iterator>
struct __niter_base {
    static Iterator __b(Iterator iterator) { return iterator; }
};

template <typename Iterator>
struct __miter_base {
    static Iterator __b(Iterator iterator) { return iterator; }
};

struct __copy_move {
    template <typename Input, typename Output>
    static Output __copy_m(Input first, Input last, Output result)
    {
        for (ptrdiff_t n = last - first; n > 0; --n) {
            *result = *first;
            ++first;
            ++result;
        }
        return result;
    }
};

struct __copy_move_backward {
    template <typename Input, typename Output>
    static Output __copy_move_b(Input first, Input last, Output result)
    {
        for (ptrdiff_t n = last - first; n > 0; --n)
            *--result = *--last;
        return result;
    }
};

template <typename Input, typename Output>
inline Output __copy_move_a(Input first, Input last, Output result)
{
    return __copy_move::__copy_m(first, last, result);
}

template <typename Input, typename Output>
inline Output __copy_move_a2(Input first, Input last, Output result)
{
    return Output(std::__copy_move_a(std::__niter_base<Input>::__b(first), std::__niter_base<Input>::__b(last),
                                    std::__niter_base<Output>::__b(result)));
}

template <typename Input, typename Output>
inline Output copy(Input first, Input last, Output result)
{
    return std::__copy_move_a2(std::__miter_base<Input>::__b(first), std::__miter_base<Input>::__b(last), result);
}

template <typename Input, typename Output>
inline Output __copy_move_backward_a(Input first, Input last, Output result)
{
    return __copy_move_backward::__copy_move_b(first, last, result);
}

template <typename Input, typename Output>
inline Output __copy_move_backward_a2(Input first, Input last, Output result)
{
    return Output(std::__copy_move_backward_a(std::__niter_base<Input>::__b(first), std::__niter_base<Input>::__b(last),
                                    std::__niter_base<Output>::__b(result)));
}

template <typename Input, typename Output>
inline Output copy_backward(Input first, Input last, Output result)
{
    return std::__copy_move_backward_a2(std::__miter_base<Input>::__b(first), std::__miter_base<Input>::__b(last), result);
}

template <typename T>
class deque : private allocator<T> {
public:
    typedef _Deque_iterator<T, T &, T *> iterator;

    iterator begin() { return start; }
    iterator end() { return finish; }
    T &front() { return *begin(); }
    size_t size() const { return finish - start; }
    bool empty() const { return finish == start; }
    void pop_front()
    {
        if (start._M_cur != start._M_last - 1)
            ++start._M_cur;
        else
            _M_pop_front_aux();
    }
    void pop_back()
    {
        if (finish._M_cur != finish._M_first)
            --finish._M_cur;
        else
            _M_pop_back_aux();
    }
    iterator erase(iterator position)
    {
        iterator next = position;
        ++next;
        const ptrdiff_t index = position - begin();
        if (static_cast<size_t>(index) < (size() >> 1)) {
            if (position != begin())
                std::copy_backward(begin(), position, next);
            pop_front();
        } else {
            if (next != end())
                std::copy(next, end(), position);
            pop_back();
        }
        return begin() + index;
    }

private:
    void _M_deallocate_node(T *node) { this->deallocate(node, __deque_buf_size(sizeof(T))); }
    void _M_pop_front_aux()
    {
        _M_deallocate_node(start._M_first);
        start._M_set_node(start._M_node + 1);
        start._M_cur = start._M_first;
    }
    void _M_pop_back_aux()
    {
        _M_deallocate_node(finish._M_first);
        finish._M_set_node(finish._M_node - 1);
        finish._M_cur = finish._M_last - 1;
    }

    T **map;
    size_t mapSize;
    iterator start;
    iterator finish;
};

template <typename T, typename Sequence = deque<T> >
class queue {
public:
    bool empty() const { return c.empty(); }
    size_t size() const { return c.size(); }
    T &front() { return c.front(); }
    void pop() { c.pop_front(); }

private:
    Sequence c;
};
}

class SSegmentExt {
public:
    enum { STATE_LOADED = 1 };

    ~SSegmentExt();

    short state;
};

class WorldPart {
public:
    void Remove();

private:
    unsigned char unknown_00[92];
    std::set<SSegmentExt *> loadedSegments; // Name inferred.
    unsigned char unknown_74[80];
    std::deque<SSegmentExt *> pendingSegments; // Name inferred.
    std::queue<SSegmentExt *> removedSegments; // Name inferred.
};

// Deletes the segments that wait for their removal, and takes them out of the other lists.
void WorldPart::Remove()
{
    while (!removedSegments.empty()) {
        SSegmentExt *segment = removedSegments.front();
        removedSegments.pop();
        std::deque<SSegmentExt *>::iterator pending =
            std::find(pendingSegments.begin(), pendingSegments.end(), segment);
        if (pending != pendingSegments.end())
            pendingSegments.erase(pending);
        if (segment->state == SSegmentExt::STATE_LOADED)
            loadedSegments.erase(segment);
        delete segment;
        segment = 0;
    }
}

// Stand-ins for other callers in the original file. Retail keeps its copies behind the last game function too.
template struct std::_Deque_iterator<SSegmentExt *, SSegmentExt *&, SSegmentExt **>;
template std::_Deque_iterator<SSegmentExt *, SSegmentExt *&, SSegmentExt **> std::find(std::_Deque_iterator<SSegmentExt *, SSegmentExt *&, SSegmentExt **>, std::_Deque_iterator<SSegmentExt *, SSegmentExt *&, SSegmentExt **>, SSegmentExt *const &);
template std::_Deque_iterator<SSegmentExt *, SSegmentExt *&, SSegmentExt **> std::copy(std::_Deque_iterator<SSegmentExt *, SSegmentExt *&, SSegmentExt **>, std::_Deque_iterator<SSegmentExt *, SSegmentExt *&, SSegmentExt **>, std::_Deque_iterator<SSegmentExt *, SSegmentExt *&, SSegmentExt **>);
template std::_Deque_iterator<SSegmentExt *, SSegmentExt *&, SSegmentExt **> std::copy_backward(std::_Deque_iterator<SSegmentExt *, SSegmentExt *&, SSegmentExt **>, std::_Deque_iterator<SSegmentExt *, SSegmentExt *&, SSegmentExt **>, std::_Deque_iterator<SSegmentExt *, SSegmentExt *&, SSegmentExt **>);
