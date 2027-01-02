// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// The state machine of the store. Retail inlines TrackingManager::AddEvent in it; the template and
// its declarations are those of NativeResetGameInfo.cpp, with the library members that retail inlines
// here as well (std::stringstream, std::map::operator[] and the size functions).
//
// NONMATCHING: 6428 of 6428 bytes and retail's 1,567 instructions since round 18. All calls and the size of the stack frame agree. Apart from branch
// targets and the numbers of spill slots, the code agrees up to +0x2e4.
// What remains:
// - In ObjectArrayRef::operator[], retail compares "Size()" with the index (cmp r0, sl; bls), this source the
//   index with the size. -fno-early-inlining exchanges the operands, but changes much else.
// - The comparison of the key in std::map::operator[] uses r0 and r2 the other way round.
// - The order of the blocks at the end. Retail has the cases 5/6, 0, 1, 2, -1, 3; here 5/6, 2, 0, 1, -1, 3 since round 21. The blocks
//   have the same estimated frequency and leave GCC's Fibonacci heap in an order that depends on their number and on
//   the order of the edges of the switch.
//
// Round 11, four attempts on the beginning and four on the end. What corrected the code:
// - PURCHASED and FAILED have separate, equal bodies. GCC merges them, and the merged block counts twice, which puts it
//   before the block that reads the time.
// - ObjectArrayRef::operator[] tests for an invalid index first and takes the index by reference.
// - std::map has lower_bound(), insert() and key_comp() as members, and std::map::find is not instantiated
//   explicitly.
// Round 12, one attempt: each member of the map, the deque and the XML node expanded late instead of early gives the
// same code or more differences; -finline-limit=300 and -fno-unit-at-a-time change nothing.
// Round 13, four attempts: the cases in the order of their values with -1 last, CanMakePayment() tested without "!" and
// operator[] with the valid index first leave 373 differing lines in the trial listing instead of 473 (branch targets
// not counted). By section, this source has 12 bytes more than retail at getBool() and 36 fewer after +0x11c4.
// 48 combinations of the bodies of the cases and 25 orders of the cases do not give retail's order of the end blocks.
// Without effect: the short overload of AddEvent (this event has no std::string argument). The event as an inline
// function changes only the code that the reference parameter also corrects. The finished or failed transaction, or
// the whole case, as an inline function moves many more blocks away from their place in retail.
// Round 14, six attempts: getBool() with the negative test first gives retail's two jumps to one later block, and 365
// differing lines. Without a gain: branch hints on each condition, other forms of the purchase, of the loop over the
// items, of the error cases and of the stream, pointer tests through a member pointer, and 12 more orders of the cases.
// Round 17, six attempts on the purchase section. In the block for a batched event retail addresses the stream members
// through the saved address of the stream, here through sp. The block has the estimated frequency 5 of 10,000 here; below 10
// GCC counts it as cold and the first common subexpression pass prefers the shorter form. Retail must have at least 10.
// A bool for the three tests before getError() gives 7, a predicate for the event type with two returns gives 11, and both
// give 15, but each changes other parts (6,384 to 6,436 bytes). An allocator without its own copy constructor and
// destructor, the case as a helper, and other forms of the error, type and identifier tests do not help.
// Round 18, four attempts on the purchase and six on the end. Three changes give retail's size, its number of instructions and the
// block for a batched event: the three tests before getError() in a bool, "if (error > 3)" as a test of its own instead of an
// "else if", and the missing cash type in the "else" behind the finished purchase. Each raises the estimated frequency of the event
// (40 to 75 of 10,000), so that the batched block gets 10 and is no longer cold. 99 instructions differ in shape, nearly all
// through the order of blocks: the cases at the end are 5/6, 2, 3, 0, 1, -1 here, and the blocks for failed transactions
// are in another order. The order of the cases does not depend on their bodies, on the purchase or on the error blocks. It
// changes only with the first "if" (nested tests or a bool give -1, 0, 1, 2, 3, but also 28 bytes less) and with the place of the
// cases 4, 5 and 6 (33 orders). "index < Size()" gives the same comparison.
// Round 19. GCC's heap of traces was replayed with build/shared/blockheap.py. The block that sets the batched type must weigh at
// most half of what it did: getBool() with one "return a || b" gives that and corrects all blocks of the failed transaction. A
// signed index in the loop over the items corrects the bounds test, and getLevel() the two stack slots. About 60 words differ.
// Open is only the order of the end cases (now 5/6, 2, 3, 0, 1, -1). The edges of the switch are always inserted by value, so
// no order of the cases in the source can help. In the replay retail's order appears when the blocks of the cases -1 and 3 weigh
// slightly less than the others (1,110 against 1,111 is enough) and the test of serverDateTime weighs at most 1,950 (here
// 3,491) or the block that stores the new date 2,225 to 3,475 (here 2,025). No source form with such weights is known.
// Four attempts on the end cases, without effect on the weights: the bodies of the cases -1 and 3 as helpers that are expanded
// early, ClearTransactionStatus() and CheckStoreState() in the cases, the date test as a helper, and 45 combinations of the
// bodies of the cases -1, 0 and 3. Helpers that keep a copy are not expanded.
// Round 20, three attempts, no better form. In the replay retail's order also appears with the date test as it is here, if the
// cases 0 and 1 weigh 1,111, 2 and -1 1,110 and 3 1,109. Retail's order does not appear if all weights are multiplied by one
// factor (0.3 to 20), nor with other numbers of case labels together with other probabilities of the date test. All compiled
// forms leave the blocks of the cases at exactly 1,111: seven forms of the date test, helpers for the refresh, the state and the
// test of the store, ClearTransactionStatus(), a case or default without a body, a constant loop in case -1 or 3 (diagnosis), and
// seven compiler options. The edges of a switch share its weight evenly, so a later pass must lower some of the blocks in retail.
// Round 21, four attempts (7, 6, 24 and 14 variants). GCC removes a second test of the state inside its own case only after the
// estimate of the frequencies, so the test leaves no code but lowers the weight of the case: to 542 from 1,111 in front of
// refreshRequested, and to 152 around a body with calls. Repeated in STATE_READY it moves this case to the end as in retail
// and leaves 37 instead of 60 different words in the code. Open: STATE_REFRESHING must follow STATE_IDLE. In the replay that
// needs a lower weight for STATE_REFRESHING, at least that of STATE_NONE; 152 for both and for STATE_READY would do. The
// tests around the three bodies give 6,436 bytes and another order, because they change other blocks as well. Tests
// of the state in front of the switch either stay in the code or change nothing.
// Round 22, six attempts. STATE_NONE sets refreshRequested before the state, which leaves 35 different words. In the replay no weight of
// STATE_REFRESHING alone gives retail's order: STATE_NONE must be lower as well and not above it, for example 1,110 for both
// with 542 for STATE_READY, or 733, 542 and 311. Forms of a repeated test give 152, 311 or 542; a helper with written-out
// results, an abort() or __builtin_expect() leaves 1,111. A weight of 152 for STATE_REFRESHING also splits the stores of
// STATE_INITIALIZED and moves the part of the date test (6,436 bytes), in all forms of these two cases that were tried.
// The form of the date test decides the order without any change of the weights. With the whole test in a function that is called,
// the order is that of retail (5/6, 4, 0, 1, 2, -1, 3), but the call is wrong. Expanded late, a helper with a bool gives
// 5/6, 4, -1, 0, 1, 2, 3 (6,424 bytes), one with "return true" 5/6, -1, 0, 1, 2, 4, 3 (6,428 bytes, 79 words), one with a plain
// expression the order of this draft. Not tried: only the part behind "||" or the two assignments in such a helper.
// Round 23, five attempts. All bytes agreed with an invented, empty check of the state ("if (state < expected) abort; if (state >
// expected) abort;") at the start of REFRESHING and NONE and twice at the start of READY. It was rejected, because nothing in
// retail points to such checks. It proves that only the weights are wrong: with REFRESHING and NONE at 1,110 and READY at 1,109
// or less the order is retail's, and CanMakePayment() is tested with "!" (now in this source).
// The weight that counts is that of the first block of a case. Only a test that GCC folds after the estimate lowers it. Real
// branches in the case do not: an early break, a switch over GetState(), accessors with their own branches for GetState(),
// Reset() and GetItemCount(), and a test of the store leave 1,111. In all replays that gave retail's order with the date test as
// it is here, all three cases weighed less than 1,111 (7 weights for each case, 14 sets for the date test). So three folded tests
// of the state seem to be necessary.
// With the date test in an inline template that is expanded late, two repeated tests (NONE and READY) give retail's order, but
// the block that stores the date moves and its strings exchange their stack slots (84 words). A part of the date test in
// such a template gives 6,396 to 6,444 bytes.
// Round 29 (w07), two attempts (4 and 14 forms), none adopted. The replay of the rejected form with the empty checks, with the other blocks
// unchanged, gives retail's order only if the first blocks of REFRESHING, NONE and READY weigh 1,013 to 1,110, in falling order.
// So each of the three loses less than 9 percent. A test around a body takes at least 28 percent (800, 542, 311 or 152), so it cannot be
// the cause. What fits is a folded test whose two ways meet again before the body, or whose other way does not return. Lower
// weights for the date test do not remove this condition (105 sets replayed). No such test with real code is known.
// Without effect: the type State for the member, an accessor for the switch. The whole switch in a helper that is expanded
// late keeps the weights of the cases and leaves the event in a function of its own (1,832 bytes). One helper with the bodies of
// REFRESHING and NONE and one test between them gives 800 and 311: 6,432 or 6,444 bytes.
#include <stddef.h>
extern "C" {
int strcmp(const char *left, const char *right);
size_t strlen(const char *text);
char *strstr(const char *text, const char *part);
int atoi(const char *text);
}

inline void *operator new(size_t, void *place) throw() { return place; }

namespace std {
template <class T> class allocator {
public:
    allocator() throw() {}
    allocator(const allocator &) throw() {}
    ~allocator() throw() {}
};

template <class T> struct char_traits {
    static size_t length(const T *text) { return strlen(text); }
};

// Only the members used by the event code are declared.
template <class Char, class Traits, class Alloc> class basic_string {
    struct _Rep {
        void _M_dispose(const Alloc &allocator);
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
    ~basic_string() { _M_rep()->_M_dispose(get_allocator()); }
    basic_string &operator=(const Char *text) { return assign(text); }
    basic_string &assign(const Char *text) { return assign(text, Traits::length(text)); }
    basic_string &assign(const Char *text, size_t count);
    const Char *c_str() const { return _M_dataplus._M_p; }
    size_t size() const { return _M_rep()->length; }
    bool empty() const { return size() == 0; }
    int compare(const Char *text) const;
    Alloc get_allocator() const { return _M_dataplus; }

private:
    _Rep *_M_rep() const { return reinterpret_cast<_Rep *>(_M_dataplus._M_p) - 1; }

    _Alloc_hider _M_dataplus;
};
typedef basic_string<char, char_traits<char>, allocator<char> > string;
extern template class basic_string<char, char_traits<char>, allocator<char> >;

typedef int streamsize;
enum _Ios_Fmtflags { _S_boolalpha = 1 };
enum _Ios_Openmode { _S_in = 8, _S_out = 16 };
enum _Ios_Iostate { _S_goodbit = 0 };

inline _Ios_Openmode operator|(_Ios_Openmode left, _Ios_Openmode right)
{
    return _Ios_Openmode(static_cast<int>(left) | static_cast<int>(right));
}

// The streams are laid out like those of libstdc++ 4.4.3: retail inlines the constructor of
// std::stringstream, which sets the virtual table of every base.
class locale {
public:
    locale() throw();
    ~locale() throw();

private:
    void *_M_impl;
};

class ios_base {
public:
    virtual ~ios_base();

protected:
    ios_base() throw();

    struct _Words {
        void *_M_pword;
        long _M_iword;
    };

    streamsize _M_precision;
    streamsize _M_width;
    _Ios_Fmtflags _M_flags;
    _Ios_Iostate _M_exception;
    _Ios_Iostate _M_streambuf_state;
    void *_M_callbacks;
    _Words _M_word_zero;
    _Words _M_local_word[8];
    int _M_word_size;
    _Words *_M_word;
    locale _M_ios_locale;
};

template <class Char, class Traits> class basic_streambuf {
public:
    virtual ~basic_streambuf() {}

protected:
    basic_streambuf()
        : _M_in_beg(0), _M_in_cur(0), _M_in_end(0), _M_out_beg(0), _M_out_cur(0), _M_out_end(0),
          _M_buf_locale(locale())
    {
    }

    Char *_M_in_beg;
    Char *_M_in_cur;
    Char *_M_in_end;
    Char *_M_out_beg;
    Char *_M_out_cur;
    Char *_M_out_end;
    locale _M_buf_locale;
};

template <class Char, class Traits> class basic_ostream;

template <class Char, class Traits> class basic_ios : public ios_base {
public:
    virtual ~basic_ios() {}
    void clear(_Ios_Iostate state = _S_goodbit);

protected:
    basic_ios()
        : ios_base(), _M_tie(0), _M_fill(Char()), _M_fill_init(false), _M_streambuf(0), _M_ctype(0), _M_num_put(0),
          _M_num_get(0)
    {
    }
    void init(basic_streambuf<Char, Traits> *buffer);

    basic_ostream<Char, Traits> *_M_tie;
    mutable Char _M_fill;
    mutable bool _M_fill_init;
    basic_streambuf<Char, Traits> *_M_streambuf;
    const void *_M_ctype;
    const void *_M_num_put;
    const void *_M_num_get;
};

template <class Char, class Traits> class basic_istream : virtual public basic_ios<Char, Traits> {
public:
    virtual ~basic_istream() { _M_gcount = streamsize(0); }

protected:
    basic_istream() : _M_gcount(streamsize(0)) { this->init(0); }

    streamsize _M_gcount;
};

template <class Char, class Traits> class basic_ostream : virtual public basic_ios<Char, Traits> {
public:
    virtual ~basic_ostream() {}

protected:
    basic_ostream() { this->init(0); }
};
typedef basic_ostream<char, char_traits<char> > ostream;

template <class Char, class Traits>
class basic_iostream : public basic_istream<Char, Traits>, public basic_ostream<Char, Traits> {
public:
    virtual ~basic_iostream() {}

protected:
    basic_iostream() : basic_istream<Char, Traits>(), basic_ostream<Char, Traits>() {}
};

template <class Char, class Traits, class Alloc> class basic_stringbuf : public basic_streambuf<Char, Traits> {
public:
    explicit basic_stringbuf(_Ios_Openmode mode = _S_in | _S_out)
        : basic_streambuf<Char, Traits>(), _M_mode(mode), _M_string()
    {
    }
    virtual ~basic_stringbuf() {}
    basic_string<Char, Traits, Alloc> str() const;
    void str(const basic_string<Char, Traits, Alloc> &text);

protected:
    _Ios_Openmode _M_mode;
    basic_string<Char, Traits, Alloc> _M_string;
};

template <class Char, class Traits, class Alloc> class basic_stringstream : public basic_iostream<Char, Traits> {
public:
    explicit basic_stringstream(_Ios_Openmode mode = _S_out | _S_in) : basic_iostream<Char, Traits>(), _M_stringbuf(mode)
    {
        this->init(&_M_stringbuf);
    }
    virtual ~basic_stringstream();
    basic_string<Char, Traits, Alloc> str() const { return _M_stringbuf.str(); }
    void str(const basic_string<Char, Traits, Alloc> &text) { _M_stringbuf.str(text); }

private:
    basic_stringbuf<Char, Traits, Alloc> _M_stringbuf;
};
typedef basic_stringstream<char, char_traits<char>, allocator<char> > stringstream;

extern template class basic_streambuf<char, char_traits<char> >;
extern template class basic_ios<char, char_traits<char> >;
extern template class basic_istream<char, char_traits<char> >;
extern template class basic_ostream<char, char_traits<char> >;
extern template class basic_iostream<char, char_traits<char> >;
extern template class basic_stringbuf<char, char_traits<char>, allocator<char> >;
extern template class basic_stringstream<char, char_traits<char>, allocator<char> >;

template <class T> struct less {
    bool operator()(const T &left, const T &right) const { return left < right; }
};

template <class First, class Second> struct pair {
    First first;
    Second second;

    pair() : first(), second() {}
    pair(const First &first, const Second &second) : first(first), second(second) {}
};

template <class T> class _List_const_iterator;

template <class T> struct _List_node {
    _List_node *next;
    _List_node *previous;
    T value;
};

template <class T> class _List_const_iterator {
public:
    _List_const_iterator() : node(0) {}
    explicit _List_const_iterator(const _List_node<T> *position) : node(position) {}
    const T &operator*() const { return node->value; }
    _List_const_iterator &operator++()
    {
        node = node->next;
        return *this;
    }
    bool operator!=(const _List_const_iterator &other) const { return node != other.node; }

    const _List_node<T> *node;
};

template <class T> class list {
public:
    typedef _List_const_iterator<T> const_iterator;
    const_iterator begin() const { return const_iterator(next); }
    const_iterator end() const
    {
        return const_iterator(reinterpret_cast<const _List_node<T> *>(this));
    }

private:
    _List_node<T> *next;
    _List_node<T> *previous;
};

template <class T, class Alloc = allocator<T> > class vector {
public:
    size_t size() const { return size_t(last - first); }

private:
    T *first;
    T *last;
    T *capacity;
};

template <class T> struct _Deque_iterator {
    static size_t _S_buffer_size() { return 512 / sizeof(T); }

    T *current;
    T *first;
    T *last;
    T **node;
};

template <class T>
inline int operator-(const _Deque_iterator<T> &left, const _Deque_iterator<T> &right)
{
    return int(_Deque_iterator<T>::_S_buffer_size()) * (left.node - right.node - 1) + (left.current - left.first)
        + (right.last - right.current);
}

template <class T, class Alloc = allocator<T> > class deque {
public:
    size_t size() const { return finish - start; }
    void push_back(const T &value)
    {
        if (finish.current != finish.last - 1) {
            ::new (static_cast<void *>(finish.current)) T(value);
            ++finish.current;
        } else {
            _M_push_back_aux(value);
        }
    }

private:
    void _M_push_back_aux(const T &value);

    T **map;
    size_t mapSize;
    _Deque_iterator<T> start;
    _Deque_iterator<T> finish;
};

template <class T, class Sequence = deque<T> > class queue {
public:
    size_t size() const { return sequence.size(); }
    void push(const T &value) { sequence.push_back(value); }

private:
    Sequence sequence;
};

struct _Rb_tree_node_base {
    int color;
    _Rb_tree_node_base *parent;
    _Rb_tree_node_base *left;
    _Rb_tree_node_base *right;
};

const _Rb_tree_node_base *_Rb_tree_increment(const _Rb_tree_node_base *node) throw();
const _Rb_tree_node_base *_Rb_tree_decrement(const _Rb_tree_node_base *node) throw();

template <class Value> struct _Rb_tree_node : _Rb_tree_node_base {
    Value value;
};

template <class Value> struct _Rb_tree_iterator {
    _Rb_tree_iterator() : _M_node() {}
    explicit _Rb_tree_iterator(_Rb_tree_node<Value> *position) : _M_node(position) {}
    bool operator==(const _Rb_tree_iterator &other) const { return _M_node == other._M_node; }
    Value &operator*() const { return static_cast<_Rb_tree_node<Value> *>(_M_node)->value; }

    _Rb_tree_node_base *_M_node;
};

template <class Value> struct _Rb_tree_const_iterator {
    _Rb_tree_const_iterator() : _M_node() {}
    explicit _Rb_tree_const_iterator(const _Rb_tree_node<Value> *position) : _M_node(position) {}
    _Rb_tree_const_iterator(const _Rb_tree_iterator<Value> &position) : _M_node(position._M_node) {}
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
    typedef _Rb_tree_node<Value> *_Link_type;

public:
    typedef _Rb_tree_iterator<Value> iterator;
    typedef _Rb_tree_const_iterator<Value> const_iterator;
    iterator end() { return iterator(static_cast<_Link_type>(&_M_impl._M_header)); }
    size_t size() const { return _M_impl._M_node_count; }
    const Compare &key_comp() const { return _M_impl._M_key_compare; }
    iterator lower_bound(const Key &key) { return _M_lower_bound(_M_begin(), _M_end(), key); }
    iterator _M_insert_unique_(const_iterator position, const Value &value)
    {
        if (position._M_node == _M_end()) {
            if (size() > 0 && _M_impl._M_key_compare(_S_key(_M_rightmost()), KeyOfValue()(value)))
                return _M_insert_(0, _M_rightmost(), value);
            else
                return _M_insert_unique(value).first;
        } else if (_M_impl._M_key_compare(KeyOfValue()(value), _S_key(position._M_node))) {
            const_iterator before = position;
            if (position._M_node == _M_leftmost())
                return _M_insert_(_M_leftmost(), _M_leftmost(), value);
            else if (_M_impl._M_key_compare(_S_key((--before)._M_node), KeyOfValue()(value))) {
                if (_S_right(before._M_node) == 0)
                    return _M_insert_(0, before._M_node, value);
                else
                    return _M_insert_(position._M_node, position._M_node, value);
            } else
                return _M_insert_unique(value).first;
        } else if (_M_impl._M_key_compare(_S_key(position._M_node), KeyOfValue()(value))) {
            const_iterator after = position;
            if (position._M_node == _M_rightmost())
                return _M_insert_(0, _M_rightmost(), value);
            else if (_M_impl._M_key_compare(KeyOfValue()(value), _S_key((++after)._M_node))) {
                if (_S_right(position._M_node) == 0)
                    return _M_insert_(0, position._M_node, value);
                else
                    return _M_insert_(after._M_node, after._M_node, value);
            } else
                return _M_insert_unique(value).first;
        } else
            return iterator(static_cast<_Link_type>(const_cast<_Rb_tree_node_base *>(position._M_node)));
    }
    iterator find(const Key &key)
    {
        iterator position = _M_lower_bound(_M_begin(), _M_end(), key);
        return (position == end() || _M_impl._M_key_compare(key, _S_key(position._M_node))) ? end() : position;
    }

private:
    static const Key &_S_key(const _Rb_tree_node_base *node)
    {
        return KeyOfValue()(static_cast<const _Rb_tree_node<Value> *>(node)->value);
    }
    static _Link_type _S_left(_Rb_tree_node_base *node) { return static_cast<_Link_type>(node->left); }
    static _Link_type _S_right(_Rb_tree_node_base *node) { return static_cast<_Link_type>(node->right); }
    static const _Rb_tree_node<Value> *_S_right(const _Rb_tree_node_base *node)
    {
        return static_cast<const _Rb_tree_node<Value> *>(node->right);
    }
    _Rb_tree_node_base *&_M_leftmost() { return _M_impl._M_header.left; }
    _Rb_tree_node_base *&_M_rightmost() { return _M_impl._M_header.right; }
    iterator _M_insert_(const _Rb_tree_node_base *child, const _Rb_tree_node_base *parent, const Value &value);
    pair<iterator, bool> _M_insert_unique(const Value &value);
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
    T &operator[](const Key &key)
    {
        iterator position = lower_bound(key);
        if (position == end() || key_comp()(key, (*position).first))
            position = insert(position, pair<const Key, T>(key, T()));
        return (*position).second;
    }
    Compare key_comp() const { return _M_t.key_comp(); }
    iterator lower_bound(const Key &key) { return _M_t.lower_bound(key); }
    iterator insert(iterator position, const pair<const Key, T> &value) { return _M_t._M_insert_unique_(position, value); }

private:
    _Rep_type _M_t;
};
}

namespace Json {
enum ValueType { nullValue = 0, objectValue = 7 };

class Value {
public:
    Value(ValueType type = nullValue);
    Value(int value);
    Value(double value);
    Value(unsigned int value);
    Value(const char *value);
    Value(const std::string &value);
    ~Value();
    Value &operator=(const Value &other);
    Value &operator[](const char *key);

private:
    union ValueHolder {
        int integer;
        unsigned int unsignedInteger;
        double real;
        bool boolean;
        char *string;
        void *map;
    } value;
    unsigned char valueType;
    bool allocated;
    void *comments;
};

std::ostream &operator<<(std::ostream &stream, const Value &value);
}

namespace slim {
class XmlAttribute {
public:
    const char *getString() const { return value; }
    bool getBool() const
    {
        return strcmp(value, "true") == 0 || strcmp(value, "TRUE") == 0;
    }

private:
    const char *name;
    const char *value;
};

class XmlNode;
typedef std::list<XmlNode *>::const_iterator NodeIterator;

class XmlNode {
public:
    const char *getName() const { return name; }
    const XmlAttribute *findAttribute(const char *name) const;
    XmlNode *getFirstChild(NodeIterator &iterator) const
    {
        iterator = children.begin();
        if (iterator != children.end())
            return *iterator;
        return 0;
    }
    XmlNode *getNextChild(NodeIterator &iterator) const
    {
        if (iterator != children.end()) {
            ++iterator;
            if (iterator != children.end())
                return *iterator;
        }
        return 0;
    }

private:
    int type;
    const char *name;
    unsigned char unknown_08[20];
    std::list<XmlNode *> children;
};
}

namespace glwt {
class Mutex {
public:
    void Lock();
    void Unlock();

private:
    unsigned char unknown_00[12];
};
}

namespace glot {
class Message;

// The enumerator names are inferred.
enum eventPriority { eventPriorityNormal, eventPriorityHigh, eventPriorityBatched };

struct CollectedEvent {
    CollectedEvent() : id(0), type(0) {}

    int id;
    int type;
    std::string data;
};

class TrackingManager {
public:
    static TrackingManager *GetInstance();
    template <class T0, class T1, class T2, class T3, class T4, class T5, class T6, class T7, class T8, class T9,
          class T10, class T11, class T12, class T13, class T14, class T15, class T16, class T17, class T18,
          class T19>
    void AddEvent(int event, eventPriority priority, T0, T1, T2, T3, T4, T5, T6, T7, T8, T9, T10, T11, T12, T13, T14, T15, T16, T17, T18, T19);

private:
    void GlotLog(Json::Value &value, int level);

    static int m_state;

    unsigned char unknown_00[8];
    std::vector<Message *> messages;
    std::vector<Message *> priorityMessages;
    std::queue<CollectedEvent *> collectedEvents;
    glwt::Mutex collectorMutex;
    std::map<int, slim::XmlNode *> events;
    unsigned char unknown_6c[32];
    int internalTimer;
    unsigned char unknown_90[8];
    std::string gameVersion;
    unsigned char unknown_9c[132];
    unsigned char logLevel;
};

// Writes one event as JSON. The definition of the event names each value.
template <class T0, class T1, class T2, class T3, class T4, class T5, class T6, class T7, class T8, class T9,
          class T10, class T11, class T12, class T13, class T14, class T15, class T16, class T17, class T18,
          class T19>
inline void TrackingManager::AddEvent(int event, eventPriority priority, T0 a0, T1 a1, T2 a2, T3 a3, T4 a4, T5 a5, T6 a6, T7 a7, T8 a8, T9 a9, T10 a10, T11 a11, T12 a12, T13
                                      a13, T14 a14, T15 a15, T16 a16, T17 a17, T18 a18, T19 a19)
{
    std::stringstream stream;
    if (events.find(event) == events.end())
        return;
    slim::XmlNode *const definition = events[event];
    Json::Value root(Json::objectValue);
    root["type"] = event;
    root["ts"] = "INSERT_TS_HERE";
    root["token"] = "INSERT_TOKEN_HERE";
    Json::Value data(Json::objectValue);
    data["ver"] = gameVersion;

    slim::NodeIterator iterator;
    slim::XmlNode *child;
    child = definition->getFirstChild(iterator);
    if (child)
        data[child->getName()] = a0;
    child = definition->getNextChild(iterator);
    if (child)
        data[child->getName()] = a1;
    child = definition->getNextChild(iterator);
    if (child)
        data[child->getName()] = a2;
    child = definition->getNextChild(iterator);
    if (child)
        data[child->getName()] = a3;
    child = definition->getNextChild(iterator);
    if (child)
        data[child->getName()] = a4;
    child = definition->getNextChild(iterator);
    if (child)
        data[child->getName()] = a5;
    child = definition->getNextChild(iterator);
    if (child)
        data[child->getName()] = a6;
    child = definition->getNextChild(iterator);
    if (child)
        data[child->getName()] = a7;
    child = definition->getNextChild(iterator);
    if (child)
        data[child->getName()] = a8;
    child = definition->getNextChild(iterator);
    if (child)
        data[child->getName()] = a9;
    child = definition->getNextChild(iterator);
    if (child)
        data[child->getName()] = a10;
    child = definition->getNextChild(iterator);
    if (child)
        data[child->getName()] = a11;
    child = definition->getNextChild(iterator);
    if (child)
        data[child->getName()] = a12;
    child = definition->getNextChild(iterator);
    if (child)
        data[child->getName()] = a13;
    child = definition->getNextChild(iterator);
    if (child)
        data[child->getName()] = a14;
    child = definition->getNextChild(iterator);
    if (child)
        data[child->getName()] = a15;
    child = definition->getNextChild(iterator);
    if (child)
        data[child->getName()] = a16;
    child = definition->getNextChild(iterator);
    if (child)
        data[child->getName()] = a17;
    child = definition->getNextChild(iterator);
    if (child)
        data[child->getName()] = a18;
    child = definition->getNextChild(iterator);
    if (child)
        data[child->getName()] = a19;

    root["data"] = data;
    stream << root;

    CollectedEvent *collected = new CollectedEvent;
    if (definition->findAttribute("batchable")->getBool())
        collected->type = eventPriorityBatched;
    else
        collected->type = priority;
    collected->id = event;
    if (collected->type == eventPriorityBatched) {
        data["count"] = 0;
        root["data"] = data;
        stream.str("");
        stream.clear();
        stream << root;
    }
    if (logLevel) {
        Json::Value log;
        log["EventType"] = collected->type;
        log["Data"] = root;
        log["GlotState"] = m_state;
        log["InternalTimer"] = internalTimer;
        log["CurrentMessageQueueSize"] = static_cast<int>(messages.size());
        log["CurrentPrioMessageQueueSize"] = static_cast<int>(priorityMessages.size());
        log["CollectorQueueSize"] = static_cast<int>(collectedEvents.size());
        GlotLog(log, 1);
    }
    collected->data = stream.str().c_str();
    collectorMutex.Lock();
    collectedEvents.push(collected);
    collectorMutex.Unlock();
}
}


template <class T> class GameAllocator {
};

namespace std {
// Retail calls the shared copy of this operator.
template <>
basic_string<char, char_traits<char>, GameAllocator<char> > &
basic_string<char, char_traits<char>, GameAllocator<char> >::operator=(const char *text);
}


class SaveGame {
public:
    SaveGame();
    ~SaveGame();
    static const char *GetDefaultFilename();
    void SampleAndSave(const char *name);

private:
    unsigned char unknown_00[8];
};

class Player {
public:
    static Player *s_player;

    void addCash(int amount, int delay);
    void ForceLevelUp(int levels);
    int getLevel() const { return level + 1; }
    int getCash();

    unsigned char unknown_000[1660];
    int level;
};

namespace glitch {
namespace os {
class Timer {
public:
    static unsigned int getRealTime();
};
}
}

namespace glf {
class Console {
public:
    static void Println(const char *format, ...);
};
}

namespace glwt {
class Referencable {
public:
    virtual ~Referencable();
};

template <class T> class ObjectArray : public Referencable {
public:
    unsigned char unknown_04[20];
    T *first;
    T *last;
};

template <class T> class ObjectArrayRef : public Referencable {
public:
    virtual ~ObjectArrayRef() {}
    unsigned int Size();
    T &operator[](const unsigned int &index)
    {
        if (array && Size() > index)
            return array->first[index];
        return none;
    }

    ObjectArray<T> *array;
    T none; // Returned for an index out of range.
};
}

namespace iap {
class StoreItem {
public:
    const char *GetUid() const;
    const char *GetCurrency() const;
    double GetDoubleProperty(const char *name) const;
};

// Partial interface; the names of the virtual functions are inferred.
class StoreTransactionInfo {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual const char *getItemUid();
    virtual void unknown_0c();
    virtual int getError();
    virtual const char *getString(const char *name);
    virtual int getInt(const char *name);
};

class InAppStore {
public:
    static InAppStore *GetStoreInstance();
    void Update(unsigned int unknown);
    std::string GetLastServerDate();
    bool Reset();
    bool CanMakePayment() const;
    int GetState() const;
    int GetItemCount(const char *type, const char *filter) const;
    StoreItem *GetItemInfo(const char *uid);
    StoreTransactionInfo *GetCurrentTransaction();
    void CompleteTransaction(StoreTransactionInfo *transaction, bool unknown);
    void ReprocessTransaction(StoreTransactionInfo *transaction);
};
}

class InGameAppStore {
public:
    void Update(int elapsed);
    void RequestAllItems();
    glwt::ObjectArrayRef<iap::StoreItem *> GetAllItems();

private:
    // The names and meanings are inferred.
    enum State {
        STATE_UNAVAILABLE = -2,
        STATE_NONE = -1,
        STATE_INITIALIZED = 0,
        STATE_IDLE = 1,
        STATE_REFRESHING = 2,
        STATE_READY = 3,
        STATE_PURCHASING = 4,
        STATE_PURCHASED = 5,
        STATE_FAILED = 6
    };

    bool refreshRequested;
    bool purchasing;
    int attempts;
    int timeout;
    int state;
    iap::InAppStore *store;
    unsigned int serverDateTime; // The local time at which the server date changed.
    std::basic_string<char, std::char_traits<char>, GameAllocator<char> > serverDate;
};

class Application {
public:
    static Application *s_application;

    unsigned char unknown_00000[97020];
    InGameAppStore *appStore;
};

extern bool s_SaveLoadDoneIAP;
extern bool g_shopShouldBeRefreshed;
extern const char *kBundleId;

void showTransactionSuccess(bool success);
void showInAppPurchaseAlertView(bool show);
void dismissInAppPurchaseAlertView();

void InGameAppStore::Update(int elapsed)
{
    if (store) {
        store->Update(33);
        if (!store->GetLastServerDate().empty()
            && (serverDateTime == 0 || serverDate.compare(store->GetLastServerDate().c_str()) != 0)) {
            serverDateTime = glitch::os::Timer::getRealTime();
            serverDate = store->GetLastServerDate().c_str();
        }
    }
    switch (state) {
    case STATE_INITIALIZED:
        if (!store->CanMakePayment()) {
            refreshRequested = false;
            state = STATE_UNAVAILABLE;
        } else {
            state = STATE_IDLE;
        }
        break;
    case STATE_IDLE:
        if (refreshRequested)
            RequestAllItems();
        break;
    case STATE_REFRESHING:
        if (store->GetState() == 5) {
            refreshRequested = false;
            state = STATE_READY;
            if (store->GetItemCount(0, 0) == 0)
                g_shopShouldBeRefreshed = true;
        } else if (store->GetState() == -1) {
            state = STATE_UNAVAILABLE;
            g_shopShouldBeRefreshed = true;
        }
        break;
    case STATE_READY:
        // Hint: the state is known here. The second test has no code of its own, but lowers the weight of this case.
        if (state == STATE_READY && refreshRequested) {
            RequestAllItems();
        } else if (store->GetItemCount(0, 0) > 0 && store->GetCurrentTransaction()) {
            dismissInAppPurchaseAlertView();
            timeout = 0;
            state = STATE_PURCHASING;
        }
        break;
    case STATE_PURCHASING: {
        iap::StoreTransactionInfo *const transaction = store->GetCurrentTransaction();
        const bool ready = transaction && Player::s_player && s_SaveLoadDoneIAP;
        if (ready) {
            const int error = transaction->getError();
            if (error < 0) {
                if (error < -9999) {
                    if (error == -11040) {
                        store->CompleteTransaction(transaction, false);
                        state = STATE_FAILED;
                    } else if (error == -11040 || error == -11039) {
                        store->CompleteTransaction(transaction, false);
                        state = STATE_READY;
                    } else if (error == -11015) {
                        state = STATE_FAILED;
                        store->CompleteTransaction(transaction, false);
                    } else if (attempts <= 2) {
                        store->ReprocessTransaction(transaction);
                        ++attempts;
                    } else {
                        state = STATE_FAILED;
                        showTransactionSuccess(false);
                        store->CompleteTransaction(transaction, false);
                    }
                } else {
                    state = STATE_FAILED;
                    if (error != -4)
                        showTransactionSuccess(false);
                    store->CompleteTransaction(transaction, false);
                }
            }
            if (error > 3) {
                state = STATE_PURCHASED;
                const char *const type = transaction->getString("virtual_cash_type");
                const int bundle = strcmp(transaction->getItemUid(), kBundleId);
                const int amount = transaction->getInt("amount");
                if (type) {
                int cash;
                int levels;
                if (strcmp(type, "cash") == 0) {
                    cash = amount;
                    levels = 0;
                } else {
                    cash = 0;
                    levels = amount;
                }
                if (bundle == 0) {
                    levels = amount / 1000000;
                    cash = amount % 1000000 * 1000;
                }
                Player::s_player->addCash(cash, 3000);
                Player::s_player->ForceLevelUp(levels);
                SaveGame save;
                save.SampleAndSave(SaveGame::GetDefaultFilename());
                iap::StoreItem *const item =
                    iap::InAppStore::GetStoreInstance()->GetItemInfo(transaction->getItemUid());
                const char *currency = item->GetCurrency();
                const char *const prefix = strstr(currency, "currency=");
                if (prefix)
                    currency = prefix + 9;
                const double price = item->GetDoubleProperty("price");
                glwt::ObjectArrayRef<iap::StoreItem *> items = Application::s_application->appStore->GetAllItems();
                const char *const uid = transaction->getItemUid();
                glf::Console::Println("transaction uid: %s", uid);
                for (int i = 0; i < items.Size(); ++i) {
                    if (strcmp(items[i]->GetUid(), uid) != 0)
                        continue;
                    glot::TrackingManager::GetInstance()->AddEvent(9176, glot::eventPriorityHigh,
                        atoi(transaction->getItemUid()), price, currency, Player::s_player->getLevel(), cash,
                        levels, Player::s_player->getCash(), 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
                    break;
                }
                attempts = 0;
                showTransactionSuccess(true);
                store->CompleteTransaction(transaction, false);
                } else {
                    store->CompleteTransaction(transaction, false);
                    showTransactionSuccess(false);
                }
            }
        }
        break;
    }
    case STATE_PURCHASED:
        if (store->GetState() == 5)
            state = STATE_READY;
        break;
    case STATE_FAILED:
        if (store->GetState() == 5)
            state = STATE_READY;
        break;
    case STATE_NONE:
        if (store->Reset()) {
            refreshRequested = true;
            state = STATE_IDLE;
        }
        break;
    }
    if (timeout > 0) {
        if (purchasing) {
            showInAppPurchaseAlertView(true);
            purchasing = false;
        }
        timeout -= elapsed;
        if (timeout <= 0) {
            timeout = 0;
            showInAppPurchaseAlertView(false);
        }
    }
}
