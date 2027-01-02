// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param inline-unit-growth=0 --param large-unit-insns=617
// WorldPart::UpdateStreaming. The class views are partial; members named unknown_ have no confirmed use and most
// other member names are inferred.
// The --param options limit the expansion of inline functions as the size of the original unit does in retail.
// NONMATCHING: 1636 bytes, as in retail; 26 instructions have no partner, 6 without
// register numbers (36 / 6 up to round 31, 85 / 65 in round 27, 116 / 98 before). All calls agree in number and order. The explicit instance of queue::pop() keeps GCC from expanding
// pop() early; both copies of the node insertion are then expanded where retail has them.
// Differences left (rounds 28 and 29):
// - The assertions of four uses of operator->() stand in another order: retail has the node's, isLoaded(), the unlock and the lock,
//   here the unlock and the lock come first. All four blocks have the same estimated frequency (91). In a replay of GCC's heap
//   92 for the node's block alone still leaves one pair in the wrong order; round 29 below names the likely cause.
// - The load of the grid for setPos() stands in front of the move of its argument, in retail behind it.
// - (Settled in round 34: r8 and sl were exchanged.)
// Tried: forms of the deque access, of the state tests and of the distance test, strict aliasing, other operand orders
// in the set, second callers of insert, front, empty, push, operator== and operator->, and limits from 200 to 460.
// Latest round, 5 attempts, none better: a set with the full _M_insert_unique and _M_insert_ of libstdc++ (1720 bytes, or
// 1604 with a forced expansion of _M_insert_), 30 variants of explicit instances, limits from 348 to 370, and the
// distance test in a helper that returns true early (1604 bytes, more lines differ). A set::insert that is expanded late
// repairs the operands of the reversed pointer comparisons, but then the last two calls of operator-> are expanded too.
// Round 15, two searches (89 forms), none better. Eight forms of the distance test (in place, as a member function, with a
// local flag, nested) with five of the node insertion: the forms that call unknown_7c() first have mostly 1616 or 1676
// bytes. Then six forms of empty() and operator==, five of taking the front segment and ten of the insertion: none is closer.
// Round 22, 6 attempts (36, 23, 35, 36, 23 and 30 forms), none closer than this text:
// - The deque of WorldPartRemove.cpp expands __deque_buf_size() and _M_set_node() in pop(), which retail calls here (1700
//   bytes). The external declarations below are therefore kept. -fno-unit-at-a-time changes nothing in this file.
// - Seven forms of the distance test, among them three with a local flag. All keep the branch of this text.
// - Instances of set::insert(), _M_insert_unique(), pop(), _M_set_node() and operator->().
// - The dumps give the likely cause. Retail expands the first five uses of mesh's operator->(), then both copies of the
//   node insertion, and then reaches its limit before the last two uses. Here these uses come first, because operator->()
//   has too few users. Eight more users in an unlikely block put one copy of the insertion before them, and the comparison
//   of the keys then has retail's operands (1600 bytes at a limit of 416, 161 lines differ). Higher limits are untested.
//   The rest of retail's unit would supply these users, as updateBillboards() and LoadGraphicalMap() use operator->() too.
// Round 23, six attempts. This text has retail's order of the expansions, checked in the dumps; the older note on the cause
// (round 22) is settled by it:
//   1. Explicit instances of operator->() for the mesh, the node and the camera, 30 limits: with the force expanded node
//      insertion of the old text the best was 1660 bytes, 121 / 109.
//   2. The same with the library's node insertion: six uses of operator->() and then the two copies of the insertion, as in
//      retail. But the last two uses follow at once, because the second copy makes the unit smaller again.
//   3. With the complete deque _M_set_node() is expanded in pop(); an instance of it does not stop that (1580 bytes).
//      12 more builds of this attempt did not compile.
//   4. One unit with buildCollisions(), Remove() and this function. The dump shows what lies between: the difference of the
//      iterators in std::find(), which is larger than the room that is left.
//   5. The instances of WorldPartRemove.cpp in that unit do not keep the calls of _M_set_node() either.
//   6. _M_set_node() and __deque_buf_size() only declared, with and without the two neighbours: both give this result, so
//      the neighbours are not in this file and the instance of std::find() stands for them.
// Round 24, six attempts (6, 19, 13, 10, 24 and 21 forms). The operands of the two pointer comparisons are settled, which
// makes the older notes on them out of date. What the dumps show:
//   1. and 2. GCC orders the operands by the version numbers of the SSA names, and the name that the partial redundancy
//      elimination makes for the position took the last free low number. An instance of the iterator's operator--() frees
//      fewer names, and both comparisons are retail's. Late expansion of insert() or _M_insert_unique() gives 1372 bytes.
//   3. Insertion: in retail's first copy the position is passed as the leftmost node, which equals it there. Here the first
//      value range pass puts the leftmost node in, and the second one puts the position back. The flag then gets the same
//      stack slot in both copies and GCC joins them. 13 forms of the arguments, iterators and comparisons change nothing.
//   4. to 6. Distance test: both sides are estimated at 50%. In this text the restart block has a lower estimated frequency
//      (84) than the other tests (167) after the jump threading. Forms that start with a flag raise it to 168, but the
//      tests still come first. Helper functions, a named distance and the reversed test give 1604, 1616 or 1676 bytes.
// Left: the branch of the distance test (retail has the restart directly behind it), the two copies of the node insertion,
// whose ends GCC joins here, and r8 and sl exchanged.
// Round 26, six attempts (184 builds), none kept. Of the missing instructions retail needs all in the second copy of the node
// insertion, which has its own call of operator new; the distance test has retail's number of instructions.
// The distance test: GCC puts the restart directly behind it only if that edge has 200 or more of the 1002 of the entry, or a
// trace at least as long as that of the other tests. Here the test has 335 and its edge 50%, 167. So retail must estimate the
// restart at 60% or more. An inline function that is still a call when the estimates are made would do that (29% for its side):
//   1. 18 forms with a comparison of bools in a helper, a switch over the bool, or a null test in front of the first call.
//   2. 22 forms of the other tests (in place, negated, separate returns, with the flags, the quiet case first).
//   3. 24 forms of the early returns in front of it: the same code, or a lost test.
//   4. settingsChanged() marked as used, 40 builds. With unknown_138 in it the branch is retail's (1572 bytes, 92 / 46), but the
//      function stays a call: "call is unlikely and code size would grow", at every limit up to 1500. With only the three
//      comparisons it is expanded before the estimates and changes nothing. Retail has no call there, so this is not kept.
//   5. 24 builds with a static function and 8 higher limits. 6. 48 builds with the distance test in a function that returns
//      false first. Neither gives retail's branch.
// Wanted: a form of these tests that is a call at the time of the estimates and costs no more than the call.
// Round 27, seven searches (214 builds, one search over the limit of six). The distance test now has retail's branch and no call.
//   1. settingsChanged() marked as used, with six forms of the tests in front: its call has a frequency of 0.096, and GCC
//      expands nothing below 0.1 that makes the unit grow. That is why it stayed a call in round 26.
//   2. The distance test and the settings in one helper, without a constant argument: a call, or the other branch.
//   3. The flag gReprocess passed by reference, which is the same constant in every call. At a lower limit for rare calls
//      (--param hot-bb-frequency-fraction=2000, diagnosis only) the copy is expanded, and 64 / 24 is left.
//   4. Six forms of needsRestart() that is expanded early: the call in it stays at 0.096, or 0.116 with the wrong branch.
//   5. Diagnosis: a test in front of the second isLoaded() that disappears gives the distance test 0.434 in place of 0.334, and
//      retail's branch without any helper. But then the calls of operator->() are not expanded as in retail.
//   6. needsRestart() marked as used, with gReprocess by reference: expanded late everywhere, but with the old branch.
//   7. Both helpers marked as used: inside needsRestart() the call of settingsChanged() is frequent enough, and the restart
//      gets 71%. Kept, with the limit 600. New difference: radiusSafe has r9 and the head of the set
//      a stack slot (retail the other way round), and one assertion block moves back.
// Round 28, six attempts (208 builds). The node insertion now has retail's two copies.
//   1. 32 combinations of five changes to the set. "if (less && position == first())" and a second test of "less" in front of
//      the decrement, in place of nested tests: the copies have different flags and stay apart (42 / 6). The others change nothing.
//   2. 24 forms of settingsChanged() and limits: numbers passed by reference through both helpers give retail's operands.
//   3. 40 sets of the explicit instances with four limits: all five are needed. Every limit from 590 to 610 gives this code.
//   4. 42 forms of the front element and of the queue: none exchanges r8 and sl.
//   5. 40 forms of the tests and uses of the node: the order of the assertions stays.
//   6. 30 forms of the insertion: the same code, or worse.
// Round 29, six attempts (156 builds). All called functions and the strings of the assertions are now retail's:
//   1. Retail calls push_back() of std::deque<SSegmentExt *, std::allocator<SSegmentExt *> > at 0x40354c. The deque here had no
//      parameter for the allocator, so its name was another one. Same code.
//   2. The string of the node's assertion (0xd32d0c) names CStreamedBatchSceneNode<CStreamedBatchMesh<...> >, not ISceneNode. Same code.
//   3. 32 forms of the test in front of interrupt(). A helper "if (mesh->isLoaded()) return false; return away > ...;" gives
//      32 / 6, but the assertion of the second isLoaded() then comes first. Not kept.
//   4. 32 forms of that helper marked as used: the same, or calls that are expanded in another order.
//   5. 48 forms of both isLoaded() tests (early return, else, one block): only the helper of 3 changes the code.
//   6. 42 forms of a test in _M_pop_front_aux() that GCC removes late (test only), such as "if (start._M_cur == start._M_last - 1)".
//      r8 and sl and the order of the five assertions are then retail's. So one cause explains both: here the block of
//      _M_pop_front_aux() has an estimated frequency of 922, and the head of the queue is therefore assigned before &segment (its
//      weight is 3620 over 10 points, that of &segment 3300 over 11). With the test it has about 92, and GCC puts the block behind
//      all others, where retail has it in front of the second isLoaded(): 107 words differ. Not kept.
// Wanted: a form of pop() with 200 to 590 for this block. A replay of GCC's heap (no build) says that the assertions then also
// need another block to change, for example that of interrupt() (351 here) or of the distance test (214 here).
// Round 30, three attempts on pop() only (52 builds), none closer. Frequencies of the block of _M_pop_front_aux():
//   1. pop_front() with "==" and the call first, 401 (4.4%: pointer 85%, call 29%, early return 39%): r8 and sl are retail's, but the
//      block falls to round 2 of the block order, behind the second isLoaded() and the restart (34 / 34). Two returns: no change
//      against the same test with an else. The isTooFar() helper of round 29 on top: 50 / 34.
//   2. Without the explicit instance of pop(), 612 (6.7%, no early return behind the test): r8 and sl as here, block too late
//      (62 / 34). Taking the front in a helper of WorldPart: 1628 bytes.
//   3. The test in a helper of the deque, with and without "used": the same code as the forms of 1 and 2.
// So pop() alone cannot give retail's order. The second isLoaded() has 549 or more and is in round 1 (from 501 on), in front of the pop.
// In a replay with 612 for the pop and 450 for that isLoaded(), that is 50% for interrupt() in place of 39%, the pop stands in
// front of it, but the assertions are still not all in place. Untested: a form that removes the early return prediction (39%) from the
// test in front of interrupt(), for example the rest of the function in a helper that is expanded late.
// Round 31, five attempts (165 builds), none closer:
//   1. The rest of the function, from the second isLoaded() on, in a member. Kept with "used" it is a call up to the limit 636 and
//      1172 bytes remain; from 640 on two more calls of operator->() are expanded (1752). Without "used" GCC expands it early: 1636 or 1692
//      bytes, more words differ. The early return prediction of interrupt() stays at 39% in all of them.
//   2. The distance test reversed, with interrupt() in the else branch: interrupt() gets 61% and moves into the main path (1640).
//   3. Both tests in a helper isReady(away) that returns false after interrupt(): 1588 or 1644 bytes, with "used" 1340.
//   4. The camera and distance of the visibility object in a helper. Expanded early it changes nothing. With "used" the test of the node gets 78% in
//      place of 90% (pointer, early return, call), so the entry has 1149 and round 1 of the block order begins at 575, not at 501. The pop (612) is
//      then in round 1, but GCC expands other calls: 1564 or 1704 bytes.
//   5. That helper with isTooFar(): the pop stands where retail has it, but the two isLoaded() blocks are exchanged, 1564 or 1704 bytes.
// The block of the pop must be in round 1 and the second isLoaded() in round 2, because a block behind the end of a finished trace goes first
// in its round.
// Round 34, six attempts (149 builds). 14 words differ, 19 before: 6 instructions, and literals that follow the order of the assertions.
//   1. 5 forms of the vectors. Components in an array and a copy constructor that assigns them in order, as in updateBillboards(): the
//      same code, kept. A vector2d for the two distances gives 1520 bytes.
//   2. 31 forms of the tests in the loop over the changed segments, nested or with "continue": the same code or 31 words in this build.
//   3. 20 forms of the null test of the node. Boost's conversion to a pointer to member raises the entry from 1002 to 1124, but adds two
//      instructions (1644 bytes).
//   4. 9 forms of the state tests, as comparisons or through isState(): the same frequencies; 1632 bytes if the first two are comparisons.
//   5. 36 combinations of the isTooFar() helper, the instance of pop(), the null test and limits: none better.
//   6. 48 ways to group the tests. What decided r8 and sl: the state tests, the handle and the flag in one condition. Written as two
//      tests, the state goes through a temporary that GCC estimates at 50%, and the block of push_back() gets 2403. In one condition
//      it gets 3560, and &segment (405 a point) comes before the head of the queue (362), as in retail. isTooFar() on top: 22 / 6, same words.
// Round 35, six attempts (132 builds), none changes the 14 words.
//   1. 12 forms of the load of the grid: a local for the grid or the position, a pointer, getters by value and by reference, members
//      that pass the arguments on, a smart pointer, setPos() as an inline function. All give the same code. If the position is stored first,
//      the move does come first, but the function has 1640 bytes.
//   2. 36 forms of isLoaded(), four types of the byte, also in a class for a shared value: the same code, or 151 words.
//   3. 24 forms with the distance test in a helper of its own. "mesh->isLoaded() ? false : isBeyondKillDistance(away)" gives 22 / 6, as
//      isTooFar() does, and the same 6 instructions. Then only the assertion of the second isLoaded() is out of place: it comes first
//      and should come after the other four.
//   4. 11 ways to write the assertion in operator->(), in both texts. 5. 7 forms of the returns around interrupt(). No change of the order.
//   6. All 31 sets of the explicit instances left out, with the text of 3: without the one of operator--() the code stays, the others are needed.
// A replay of GCC's heap on the text of 3: the order is retail's if that one assertion has less than 5% of the entry, that is 50 or
// less; it has 56 (10.1% of 549). Lower frequencies for the whole second isLoaded() do not give the order.
// Round 36, two attempts (9 builds) on the text of round 35, 3, no change.
//   1. operator->() that ends in "return get();": its assertion keeps 10.1% (pointer 85%, call 29%, early return 61%); without the
//      early return it would be 6.7%.
//   2. 8 forms of the assignments behind setPos(): the load of the grid stays first. Both instructions have the same priority in both
//      scheduler passes.
// Cause of the misplaced assertion: the second isLoaded() has 549, and its edge to the next block 549 * 0.899 = 493. The first round of the
// block order wants 501, so its trace ends there, and the assertion behind a finished trace comes first. From 558 on the trace would
// go on. The test of interrupt() has 39% because both sides begin with a call. Another pointer test in front would show in retail's
// code, and there is none.
// Round 37, on paper only. The exits of the loop do not help: the entry is 900 / 0.899 and the second isLoaded() is 900 * 0.61, so the
// frequency behind the loop cancels. The edge has 0.61 * 0.899 * 0.899 = 49.3% of the entry and needs 50%. A second exit that returns would
// lower it. Only the null test of the node (0.899), the test of interrupt() (0.61) and the assertion (0.899) count.
// Left: the order of the assertions and the load of the grid for setPos().
// Round 40, code unchanged: 14 words: the order of the assertion blocks (12) and the load before setPos() with its move (2).
// - Assertions, three searches: a branch hint inside operator->() as a probe (1428 bytes: the sizes for the inliner change), nine
//   forms of the test before interrupt() (nested 1588 bytes, reversed 1584 or 1636, others the same code or 15 words), 48 limits
//   from 560 to 900. Calculation: the block of the second isLoaded() has 549 of 900, 61 percent. Retail's order needs 62, so that
//   the trace goes on (0.61 * 0.899 * 0.899 is 49.3 percent of the entry, 50 are needed), and less than 80.8, because above that
//   the operator->() of unknown_7c() is expanded before the one of interrupt(). Nested tests give 85. An estimate of 6.7 percent
//   for the assertion of the second isLoaded(), without the early return, would also do.
// - setPos(), two searches: ten forms of the argument and 40 compiler options. The load is combined into the move to r0, which is
//   emitted before the move to r1; both have equal priority in the schedulers, so the order of emission decides.
// Round 41: 11 words, the order of three assertion blocks (9) and the load before setPos() (2).
// - The result of the two tests is kept as a state and compared with a constant other than 0. GCC then gives interrupt() 19.9
//   percent in place of 39 (28 for the comparison, 39 for the early return; the calls on both sides cancel), so the second
//   isLoaded() has 80.1, and its assertion stands last of the five, as in retail. That a state was there is inferred from the
//   estimate only.
// - The limit follows the size of the unit: retail expands the operator->() of interrupt(), but neither of the two behind it.
//   The dump of the inliner has 619 in front of this decision, 620 would expand one more (1692 bytes), 618 none (1576).
// - Left: retail has the node, isLoaded(), the unlock, the lock; here the unlock comes first. In a replay of the heap the order
//   is retail's if the distance test has 225 to 281 in place of 450, that is about 29 percent for "not loaded", as for a call on
//   that side. A helper for the distance test does not do it: in 11 bodies GCC expands it before the estimates. The same state
//   from a helper (30 forms, and 6 marked as used) is no better.
// - setPos(): the first scheduler prefers the instruction with the lower register weight. In the matched constructor of
//   MissionConditionStayBetween the move comes first because its source dies there. Here the position is read again behind the
//   call, so retail must have another pseudo register for the argument. 12 forms with helpers, a copy and a second pointer do
//   not give one.
// - The six attempts on the assertions are used up, three of six on setPos().
// Round 42, four attempts on the three assertion blocks, code unchanged:
// - "Not loaded" at 29 percent (round 41) is wrong: the loaded side would have 640, above the 501 that the first round of the
//   block order asks for, and the distance test would leave its place behind the first isLoaded(), where retail has it. "Not
//   loaded" as the same kind of state (28 percent) shows this: 1640 bytes. Threading the jumps also gives the distance test its
//   450 back.
// - Replays with everything behind a test scaled along give retail's order for two other tests: IsValid() at 25 to 33, 35, 37,
//   39 or 73 to 81 percent in place of 50, and state 1 at 10.7 or 20.1 to 22 percent in place of 13.7.
// - IsValid() gets 29 if a call is visible in its block. With an instance of insert() or _M_insert_unique() that call is never
//   expanded (1372 bytes). 9 other ways to declare or to reach the insertion: it is the only call, so GCC expands it before the
//   estimates.
// - A setter with a value for the flag, marked as used, also gives 29 and is expanded afterwards, without the instance of
//   operator--(). But no limit expands both insertions and stops behind interrupt() (1540 bytes up to 626, 1700 from 627), and
//   radiusSafe gets r9 and the head of the set a stack slot, the other way round than in retail. So 29 is unlikely here too; 73
//   to 81 is open.
// - setPos(), no attempt: the position is read through r7 again behind the call, so neither a member nor another local is read
//   there.
// Round 43, one attempt on the three assertion blocks, code unchanged:
// - State 1 at 19.9 or 20.7 percent gives retail's order in the replay and changes no trace. 39 percent, the early return, does
//   not arise in the loop itself. A late predicate, "if (state == 1) return handle.IsValid(); return false;", marked as used,
//   has the 19.9 inside (28, 29 and 61 together). But the block of the insertion keeps the estimate of the call's own test, 50
//   percent of all passes, 4550: 1568 bytes, 302 words.
// - IsValid() is an external bool (SegmentHandle.cpp) and is compared with 0, so it cannot get 71 or 72.
// - All 256 pairs of 16 estimates were replayed. Of those that can arise in the loop (state 1: 13.7 or 28; IsValid(): 28, 29,
//   50, 71), only 13.7 with 28 or 29 gives the order, and a 28 would need another compare than retail has.
// - The form with 29 (round 42) loses the registers because of operator--(): its call has 0.07 there, and GCC expands nothing
//   below 0.1 that grows. Without its instance the head of the set is split into two values, 116 and 48 points against the 140
//   of radiusSafe; as one value it has 187 in this text, and about 145 is calculated for 29 percent.
// - Wanted: a visible call in the block of IsValid(), and an operator--() that is expanded late without growth.
typedef __SIZE_TYPE__ size_t;
typedef __PTRDIFF_TYPE__ ptrdiff_t;

extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);

inline void *operator new(size_t, void *memory) throw() { return memory; }
void *operator new(size_t size);
void operator delete(void *memory);

void yieldToLoader(); // Not named in retail; purpose inferred.

namespace glf {
class Mutex {
public:
    void Lock();
    void Unlock();
};
}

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

template <typename T>
struct _Rb_tree_node : public _Rb_tree_node_base {
    _Rb_tree_node(const T &value) : value(value) {}

    T value;
};

_Rb_tree_node_base *_Rb_tree_decrement(_Rb_tree_node_base *node);
void _Rb_tree_insert_and_rebalance(bool insertLeft, _Rb_tree_node_base *node, _Rb_tree_node_base *parent,
                                   _Rb_tree_node_base &header);

template <typename T>
struct _Rb_tree_iterator {
    explicit _Rb_tree_iterator(_Rb_tree_node_base *node) : _M_node(node) {}
    _Rb_tree_iterator &operator--()
    {
        _M_node = _Rb_tree_decrement(_M_node);
        return *this;
    }
    bool operator==(const _Rb_tree_iterator &other) const { return _M_node == other._M_node; }

    _Rb_tree_node_base *_M_node;
};

template <typename Key, typename Value, typename KeyOfValue, typename Compare, typename Alloc>
class _Rb_tree {
    typedef _Rb_tree_node<Value> Node;

public:
    typedef _Rb_tree_iterator<Value> iterator;

    pair<iterator, bool> _M_insert_unique(const Value &value)
    {
        Node *x = begin();
        Node *y = end();
        bool less = true;
        while (x != 0) {
            y = x;
            less = Compare()(KeyOfValue()(value), key(x));
            x = less ? left(x) : right(x);
        }
        iterator position(y);
        if (less && position == first())
            return pair<iterator, bool>(_M_insert_(x, y, value), true);
        if (less)
            --position;
        if (Compare()(key(position._M_node), KeyOfValue()(value)))
            return pair<iterator, bool>(_M_insert_(x, y, value), true);
        return pair<iterator, bool>(position, false);
    }

private:
    static const Key &key(const _Rb_tree_node_base *node) { return KeyOfValue()(static_cast<const Node *>(node)->value); }
    static Node *left(_Rb_tree_node_base *node) { return static_cast<Node *>(node->_M_left); }
    static Node *right(_Rb_tree_node_base *node) { return static_cast<Node *>(node->_M_right); }
    Node *begin() { return static_cast<Node *>(header._M_parent); }
    iterator first() { return iterator(header._M_left); }
    const Node *constEnd() const { return static_cast<const Node *>(&header); }
    Node *end() { return static_cast<Node *>(&header); }
    Node *createNode(const Value &value)
    {
        Node *node = static_cast<Node *>(::operator new(sizeof(Node)));
        ::new (&node->value) Value(value);
        return node;
    }
    iterator _M_insert_(const _Rb_tree_node_base *x, const _Rb_tree_node_base *p, const Value &value)
    {
        bool insertLeft = x != 0 || p == constEnd() || Compare()(KeyOfValue()(value), key(p));
        Node *z = createNode(value);
        _Rb_tree_insert_and_rebalance(insertLeft, z, const_cast<_Rb_tree_node_base *>(p), header);
        ++count;
        return iterator(z);
    }

    Compare compare;
    _Rb_tree_node_base header;
    size_t count;
};

template <typename T, typename Compare = less<T>, typename Alloc = allocator<T> >
class set {
public:
    typedef typename _Rb_tree<T, T, _Identity<T>, Compare, Alloc>::iterator iterator;

    pair<iterator, bool> insert(const T &value) { return tree._M_insert_unique(value); }

private:
    _Rb_tree<T, T, _Identity<T>, Compare, Alloc> tree;
};

size_t __deque_buf_size(size_t size);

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
    void _M_set_node(T **node);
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

template <typename T, typename Alloc = allocator<T> >
class deque : private Alloc {
public:
    typedef _Deque_iterator<T, T &, T *> iterator;

    iterator begin() { return start; }
    iterator end() { return finish; }
    T &front() { return *begin(); }
    bool empty() const { return finish == start; }
    void push_back(const T &value);
    void pop_front()
    {
        if (start._M_cur != start._M_last - 1)
            ++start._M_cur;
        else
            _M_pop_front_aux();
    }

private:
    void _M_deallocate_node(T *node) { this->deallocate(node, __deque_buf_size(sizeof(T))); }
    void _M_pop_front_aux()
    {
        _M_deallocate_node(start._M_first);
        start._M_set_node(start._M_node + 1);
        start._M_cur = start._M_first;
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
    T &front() { return c.front(); }
    void push(const T &value) { c.push_back(value); }
    void pop() { c.pop_front(); }

private:
    Sequence c;
};
}

namespace glitch {
class IReferenceCountedBase {
public:
    void grab() const { __sync_add_and_fetch(&references, 1); }

    mutable int references;
};

class IReferenceCounted : public IReferenceCountedBase {
public:
    virtual ~IReferenceCounted();
};

template <typename T>
inline void intrusive_ptr_add_ref(const T *object)
{
    object->grab();
}
void intrusive_ptr_release(const IReferenceCounted *object);

namespace core {
template <typename T>
class vector3d {
public:
    vector3d(T x, T y, T z)
    {
        v[0] = x;
        v[1] = y;
        v[2] = z;
    }
    vector3d(const vector3d &other)
    {
        v[0] = other.v[0];
        v[1] = other.v[1];
        v[2] = other.v[2];
    }
    vector3d operator-(const vector3d &other) const { return vector3d(v[0] - other.v[0], v[1] - other.v[1], v[2] - other.v[2]); }
    vector3d &operator=(const vector3d &other)
    {
        v[0] = other.v[0];
        v[1] = other.v[1];
        v[2] = other.v[2];
        return *this;
    }
    T getLengthSQ() const { return v[0] * v[0] + v[1] * v[1] + v[2] * v[2]; }
    T getLength() const { return __builtin_sqrtf(v[0] * v[0] + v[1] * v[1] + v[2] * v[2]); }

    T v[3];
};
}
}

namespace boost {
template <typename T>
class intrusive_ptr {
public:
    intrusive_ptr(T *pointer) : px(pointer)
    {
        if (px != 0)
            intrusive_ptr_add_ref(px);
    }
    intrusive_ptr(const intrusive_ptr &other) : px(other.px)
    {
        if (px != 0)
            intrusive_ptr_add_ref(px);
    }
    ~intrusive_ptr()
    {
        if (px != 0)
            intrusive_ptr_release(px);
    }
    intrusive_ptr &operator=(const intrusive_ptr &other)
    {
        intrusive_ptr(other).swap(*this);
        return *this;
    }
    void swap(intrusive_ptr &other)
    {
        T *const old = px;
        px = other.px;
        other.px = old;
    }
    T *operator->() const
    {
        if (!px)
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__, "px != 0");
        return px;
    }
    T *get() const { return px; }

private:
    T *px;
};
}

typedef glitch::core::vector3d<float> vector3df;

class SSegmentExtPtr;
class ExtraDataHandlingPolicy;

namespace glitch {
namespace scene {
class SProactiveMemoryAllocator;

class ICameraSceneNode : public virtual IReferenceCounted {
};

class ISceneNode : public virtual IReferenceCounted {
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
    virtual void setVisible(bool visible);
};

template <typename Segment, typename Policy, typename Allocator>
class CStreamedBatchMesh : public IReferenceCounted {
public:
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
    void interrupt();
    void process();
    bool isLoaded() const
    {
        const bool loaded = geometryLoaded;
        yieldToLoader();
        return loaded;
    }

    unsigned char unknownData_08[8];
    glf::Mutex mutex;
    unsigned char unknownData_11[588];
    bool geometryLoaded;
};

// Only the base that setVisible() comes from is described.
template <typename Mesh>
class CStreamedBatchSceneNode : public ISceneNode {
};

template <typename T>
class CRegularGridStreaming {
public:
    void setRadiusAdd(float radius);
    void setRadiusSafe(float radius);
    void setPos(const core::vector3d<float> &position);
};

class CSceneManager {
public:
    const boost::intrusive_ptr<ICameraSceneNode> &getActiveCamera() const { return activeCamera; }

private:
    unsigned char unknown_00[216];
    boost::intrusive_ptr<ICameraSceneNode> activeCamera;
};
}

class CGlitchDevice {
public:
    scene::CSceneManager *getSceneManager() const { return sceneManager; }

private:
    unsigned char unknown_00[24];
    scene::CSceneManager *sceneManager;
};
}

glitch::CGlitchDevice *GetDevice();

class SegmentHandle {
public:
    bool IsValid() const;

    unsigned char unknown_00[12];
    void *unknown_0c;
};

class SSegmentExt {
public:
    enum { STATE_UNKNOWN_0, STATE_UNKNOWN_1, STATE_LOADED, STATE_UNKNOWN_3 };
    enum { FLAG_UNKNOWN_80 = 0x80, FLAG_UNKNOWN_100 = 0x100 };

    bool isState(int other) const { return state == other; }
    bool hasFlag(int flag) const { return (flags & flag) == flag; }

    short state;
    short flags;
    int unknown_04[3];
    SegmentHandle handle;
};

// Name unknown: chooses what the batches show from the position of the camera.
class PartVisibility {
public:
    unsigned char unknown_00[116];
    boost::intrusive_ptr<glitch::scene::ICameraSceneNode> camera;
    float distance;
};

extern bool gShowCity;
extern bool gReprocess;
extern float gStreamingKillDistance;
extern float gMinDistanceToRestartStreaming;
extern vector3df gLastStreamedPos;

// The batched part of a world map.
class WorldPart {
public:
    void UpdateStreaming(glitch::core::vector3d<float> &position, float radiusAdd, float radiusSafe, float distance);
    void Remove();
    void buildCollisions(std::queue<SSegmentExt *> &segments, bool unknown);

private:
    typedef glitch::scene::CStreamedBatchMesh<SSegmentExtPtr, ExtraDataHandlingPolicy,
                                              glitch::scene::SProactiveMemoryAllocator> Mesh;

    static SSegmentExt *popFront(std::queue<SSegmentExt *> &segments)
    {
        SSegmentExt *segment = segments.front();
        segments.pop();
        return segment;
    }
    // Inferred: the three comparisons as a function of their own fit the registers better.
    // Fitted, as for needsRestart(): "used" keeps a copy, so GCC estimates the branches while this is still a call.
    __attribute__((used)) bool settingsChanged(const float &radiusAdd, const float &radiusSafe, const float &distance) const
    {
        return streamedRadiusAdd != radiusAdd || streamedRadiusSafe != radiusSafe || streamedDistance != distance || unknown_138;
    }
    // Inferred. "used" is a stand-in for other callers in the original unit. The flag comes by reference because GCC makes a copy of
    // a function for an argument that is constant, and expands that copy late.
    __attribute__((used)) bool needsRestart(const float &radiusAdd, const float &radiusSafe, const float &distance, const bool &reprocess) const
    {
        if (vector3df(lastPosition.v[0] - streamedPosition.v[0], lastPosition.v[1] - streamedPosition.v[1], 0).getLength() >= gMinDistanceToRestartStreaming)
            return true;
        return settingsChanged(radiusAdd, radiusSafe, distance) || reprocess;
    }
    float distanceToStreamed(const vector3df &position) const
    {
        return vector3df(streamedPosition.v[0] - position.v[0], streamedPosition.v[1] - position.v[1], 0).getLength();
    }

    unsigned char unknown_00[32];
    boost::intrusive_ptr<Mesh> mesh;
    boost::intrusive_ptr<glitch::scene::CStreamedBatchSceneNode<Mesh> > node;
    glitch::scene::CRegularGridStreaming<unsigned short> *grid;
    PartVisibility *visibility;
    unsigned char unknown_30[44];
    std::set<SSegmentExt *> waitingSegments;
    std::queue<SSegmentExt *> loadedSegments;
    std::queue<SSegmentExt *> unknown_9c;
    std::queue<SSegmentExt *> changedSegments;
    std::queue<SSegmentExt *> unknown_ec;
    vector3df lastPosition;
    vector3df streamedPosition;
    float streamedRadiusAdd;
    float streamedRadiusSafe;
    float streamedDistance;
    bool unknown_138;
};

template void std::queue<SSegmentExt *>::pop();
// Stand-in (round 24): no shared copy is known in retail, but the later expansion gives the comparisons retail's operands.
template std::_Rb_tree_iterator<SSegmentExt *> &std::_Rb_tree_iterator<SSegmentExt *>::operator--();
// Stand-ins for other users of these members in retail's unit (round 23). updateBillboards() and LoadGraphicalMap() use
// operator->() of the mesh too, and retail has a shared copy of std::find() (0x4046b8), which Remove() uses. Without the
// first two, GCC expands the last two uses of operator->() before the node insertion; the third one takes up the room
// between the node insertion and these two uses, so that both stay calls as in retail.
template glitch::scene::CStreamedBatchMesh<SSegmentExtPtr, ExtraDataHandlingPolicy, glitch::scene::SProactiveMemoryAllocator> *boost::intrusive_ptr<glitch::scene::CStreamedBatchMesh<SSegmentExtPtr, ExtraDataHandlingPolicy, glitch::scene::SProactiveMemoryAllocator> >::operator->() const;
template glitch::scene::CStreamedBatchSceneNode<glitch::scene::CStreamedBatchMesh<SSegmentExtPtr, ExtraDataHandlingPolicy, glitch::scene::SProactiveMemoryAllocator> > *boost::intrusive_ptr<glitch::scene::CStreamedBatchSceneNode<glitch::scene::CStreamedBatchMesh<SSegmentExtPtr, ExtraDataHandlingPolicy, glitch::scene::SProactiveMemoryAllocator> > >::operator->() const;
template std::_Deque_iterator<SSegmentExt *, SSegmentExt *&, SSegmentExt **> std::find(std::_Deque_iterator<SSegmentExt *, SSegmentExt *&, SSegmentExt **>, std::_Deque_iterator<SSegmentExt *, SSegmentExt *&, SSegmentExt **>, SSegmentExt *const &);

// Hands over the segments that the loader has changed, then streams the surroundings of a new position unless the
// last one is still near enough.
void WorldPart::UpdateStreaming(vector3df &position, float radiusAdd, float radiusSafe, float distance)
{
    if (!node.get())
        return;
    if (visibility) {
        visibility->camera = GetDevice()->getSceneManager()->getActiveCamera();
        visibility->distance = distance;
    }

    mesh->mutex.Lock();
    Remove();
    while (!changedSegments.empty()) {
        SSegmentExt *const front = changedSegments.front();
        SSegmentExt *segment = front;
        changedSegments.pop();
        if (front->state == SSegmentExt::STATE_UNKNOWN_1) {
            if (front->handle.IsValid()) {
                segment->flags |= SSegmentExt::FLAG_UNKNOWN_100;
                waitingSegments.insert(segment);
            }
        } else if ((front->isState(SSegmentExt::STATE_LOADED) || front->isState(SSegmentExt::STATE_UNKNOWN_3)
                    || front->isState(SSegmentExt::STATE_UNKNOWN_0))
                   && front->handle.unknown_0c && !front->hasFlag(SSegmentExt::FLAG_UNKNOWN_80)) {
            loadedSegments.push(segment);
        }
    }
    buildCollisions(loadedSegments, false);
    buildCollisions(unknown_9c, true);
    mesh->mutex.Unlock();

    node->setVisible(gShowCity);
    const float away = distanceToStreamed(position);
    // Inferred from the order of the blocks (round 41): a state instead of a plain condition. The names are inferred too.
    enum { STREAMING_ALLOWED, STREAMING_TOO_FAR };
    const int state = (!mesh->isLoaded() && away > gStreamingKillDistance) ? STREAMING_TOO_FAR : STREAMING_ALLOWED;
    if (state == STREAMING_TOO_FAR) {
        mesh->interrupt();
        return;
    }
    if (!mesh->isLoaded())
        return;

    lastPosition = position;
    if (needsRestart(radiusAdd, radiusSafe, distance, gReprocess)) {
        grid->setRadiusAdd(radiusAdd);
        grid->setRadiusSafe(radiusSafe);
        grid->setPos(position);
        streamedPosition = position;
        gLastStreamedPos = streamedPosition;
        streamedRadiusAdd = radiusAdd;
        streamedRadiusSafe = radiusSafe;
        streamedDistance = distance;
        unknown_138 = false;
        mesh->process();
        return;
    }
    mesh->unknown_7c();
}
