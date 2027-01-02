// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#define LIST_LOCAL_END
#include "../../src/game/rendering/CStreamTexture.h"

// The part of libstdc++'s vector that updateMaterials() uses.
void throwBadAlloc() __asm__("_ZSt17__throw_bad_allocv") __attribute__((noreturn));

template <class T> inline const T &larger(const T &a, const T &b) { return a < b ? b : a; }
template <class T> inline const T &smaller(const T &a, const T &b) { return b < a ? b : a; }
template <class Pointer, class Container> class NormalIterator {
public:
    explicit NormalIterator(const Pointer &position) : current(position) {}
    __typeof__(**(Pointer *)0) &operator*() const { return *current; }
    NormalIterator operator+(const int &count) const { return NormalIterator(current + count); }
    NormalIterator operator-(const int &count) const { return NormalIterator(current - count); }
    const Pointer &base() const { return current; }

private:
    Pointer current;
};

template <class Pointer, class Container>
inline int operator-(const NormalIterator<Pointer, Container> &left, const NormalIterator<Pointer, Container> &right)
{
    return left.base() - right.base();
}

template <class T> class Vector {
public:
    typedef NormalIterator<T *, Vector> iterator;
    Vector() : start(0), finish(0), endOfStorage(0) {}
    ~Vector() { deallocateRange(start, endOfStorage - start); }

    T *begin() { return start; }
    T *end() { return finish; }
    size_t size() const { return finish - start; }
    size_t max_size() const { return 0x3fffffff; }
    bool empty() const { return start == finish; }
    T &operator[](size_t index) { return start[index]; }

    void push_back(const T &value)
    {
        if (finish != endOfStorage) {
            ::new (static_cast<void *>(finish)) T(value);
            ++finish;
        } else {
            _M_insert_aux(iterator(end()), value);
        }
    }
    void clear() { finish = start; }

private:
    static T *allocate(size_t count)
    {
        if (count > size_t(-1) / sizeof(T))
            throwBadAlloc();
        return static_cast<T *>(::operator new(count * sizeof(T)));
    }
    T *allocateRange(size_t count) { return count != 0 ? allocate(count) : 0; }
    void deallocateRange(T *memory, size_t)
    {
        if (memory)
            ::operator delete(memory);
    }
    static T *copyRange(T *first, T *last, T *result)
    {
        for (; first != last; ++first, ++result)
            ::new (static_cast<void *>(result)) T(*first);
        return result;
    }
    size_t checkLength(size_t count, const char *message) const
    {
        if (max_size() - size() < count)
            throwLengthError(message);
        const size_t length = size() + larger(size(), count);
        return length < size() || length > max_size() ? max_size() : length;
    }
    void _M_insert_aux(iterator position, const T &value)
    {
        if (finish != endOfStorage) {
            ::new (static_cast<void *>(finish)) T(*(finish - 1));
            ++finish;
            T copy = value;
            for (T *to = finish - 2; to > position.base(); --to)
                *to = *(to - 1);
            *position = copy;
            return;
        }
        const size_t length = checkLength(1, "vector::_M_insert_aux");
        const size_t before = position - iterator(begin());
        T *newStart = allocateRange(length);
        T *newFinish = newStart;
        ::new (static_cast<void *>(newStart + before)) T(value);
        newFinish = copyRange(start, position.base(), newStart);
        ++newFinish;
        newFinish = copyRange(position.base(), finish, newFinish);
        deallocateRange(start, endOfStorage - start);
        start = newStart;
        finish = newFinish;
        endOfStorage = newStart + length;
    }

    T *start;
    T *finish;
    T *endOfStorage;
};

typedef List<MaterialSlot>::iterator SlotIterator;
template glitch::video::CMaterial *boost::intrusive_ptr<glitch::video::CMaterial>::operator->() const;

// Removes the node at a position, as the library's _M_erase(iterator). "used" is a stand-in that delays the expansion, and the position
// must be taken by value. Only the last call in remove() goes through it: in the loop it gives 996 bytes.
__attribute__((used)) static void eraseNode(SlotIterator position)
{
    ListNodeOf<MaterialSlot> *node = static_cast<ListNodeOf<MaterialSlot> *>(position.node);
    node->unhook();
    if (node->data.material.px)
        releaseMaterial(node->data.material.px);
    ::operator delete(node);
}

// The member of CStreamTexture.h, except for that call. "used" stands in for the separate copy.
template <> __attribute__((used)) inline void List<MaterialSlot>::remove(const MaterialSlot &value)
{
    iterator first = begin();
    iterator last = end();
    iterator extra = last;
    while (first != last) {
        iterator next = first;
        ++next;
        if (*first == value) {
            // The value may be part of the list, so its own node goes last.
            if (&*first != &value) {
                Node *node = static_cast<Node *>(first.node);
                node->unhook();
                if (node->data.material.px)
                    releaseMaterial(node->data.material.px);
                ::operator delete(node);
            } else {
                extra = first;
            }
        }
        first = next;
    }
    if (extra != last)
        eraseNode(extra);
}

// Sets the texture of a material that is still in use. The name is inferred.
static inline bool updateSlot(CStreamTextureManager *manager, MaterialSlot &slot, TexturePointer &texture)
{
    if (manager->HasMaterialReference(slot.material.get())) {
        slot.material->setParameter(slot.parameter, 0, texture);
        return true;
    }
    return false;
}

// NONMATCHING: 1,020 bytes, the right size. Since round 42 only the operands of one comparison are exchanged (0x108, before: 0x1c8 and 0x368; until
// round 30 also 0x2c0 and 0x2fc); GCC orders them by the numbers of its internal names, so they follow from how the names were created.
// What gave the rest its form: the iterator class of the vector and _M_insert_aux() taking one by value, the test of the
// new capacity as in libstdc++, a local end in the list's destroyNodes(), and the signed index of the last loop.
// Tried for the comparisons: 48 random combinations of ten forms of the list and five of the vector, and nine forms of
// this function. An extra test for an empty list in clear() corrects the one at 0x2c0 only.
// Why: GCC puts the SSA name with the lower number first. The scalar replacement (esra) gives "node" the number 26, which
// the test of the last loop freed just before, and "unused.finish" gets 1 from that loop's counter; the loop pass then
// renames "node" to 260. In retail both must be high first, and the renamed "node" low. Helpers around each part of the
// function, "used" copies of the small functions and other forms of the last loop leave these numbers as they are.
// Round 14, five attempts in scratch copies with the original <vector>, <list> and <string> headers; the code below is
// unchanged. The original headers give 1,012 bytes and 14 different lines: the comparisons at 0x1c8 and 0x2c0 are right
// there, but remove() keeps the address of the slot instead of the address of its value, and 0x368 stays exchanged.
// Tried on top of that: forms of the last loop and of the slot's operator==, explicit instances of the vector's and the
// iterators' members, limits for inlining, helpers around the last loop, and attachMaterial() in the same file.
// Round 15, four attempts (searches on top of this code): iterators without an initial value and "for" loops over them, the
// order of the locals, ten parts of the list and the vector, "used" on single members, and twelve forms of the last loop.
// None is better than the test for an empty list in clear() (3 words), which is not taken over without other evidence.
// The dump shows that retail's later comparisons need a low number for "node" and a lower one for "extra" in remove(), so
// there the free names go to remove() and not to the vector's "finish".
// Round 18, two attempts of 50 forms: the parts of this function crossed with each other (start of the iterator, loop,
// copy, comparison of the sizes, last loop), and small members of the vector (constructor, size, index, destructor,
// push_back) with updateSlot(). None corrects one of the four comparisons.
// Round 19, one attempt of 50 forms of the list's members (the iterators of remove(), the iterators' operators, size(),
// clear() and destroyNodes()): none changes a comparison. The distance: after the first loop "node" continues under a name
// that the loop pass gives it (260). Retail needs it below 132, the name of the first node in the list, and "extra", now
// 271, lower still. Both names are taken long after esra, in the loop pass and in vrp1, from what the passes before them
// have freed, so spellings that only change what esra takes do not reach them.
// Later round (worker w15, round 26), six attempts, code unchanged. 1: a local end in front of the loop, 36 forms: 1,028 to 1,068 bytes, so
// the loop takes no such value over. 2: forms of the release of a material, in a scratch copy of the header. With the test of the
// count in an inline function that returns bool, the comparison at 0x368 becomes right and the one at 0x108 wrong, still
// 4 words; one that also releases the material changes nothing. 3: only the release inside clear() has this effect; those in remove() have none.
// 4 and 5: on top of that, 48 forms of destroyNodes() and clear() and 32 combinations of the list iterator's members: no
// further comparison changes. 6: a test in front of the call of clear(), 8 forms: an empty test of the list there corrects 0x2c0, but two stores
// at 0x270 then use another register. So 0x368 follows from what clear() frees, and no form of these parts turns 0x1c8 or 0x2fc.
// Round 30 (worker w15), five attempts: four exchanged comparisons became two.
// Cause of 0x2c0 and 0x2fc: GCC sorts the operands of a comparison only when it folds it again. In destroyNodes() the loop test compared
// a node with the base type of the list's end, and the conversion made a temporary. The copy propagation after the loop
// pass removed it and sorted both comparisons again, when the end already had its new high number. With an end of the node's
// type, declared first, there is no temporary and both are right.
// Cause of 0x1c8: the first value range pass gives "extra" a loop-closed name (271), which must be lower than the version
// of "extra" itself (213). Late expansion of the vector's push_back() or _M_insert_aux() gives such an order, but 1,220 bytes.
// For 0x368, push_back() with the test for a full vector first is right, but then 0x108 is exchanged.
// Tried without effect on these two: nested conditions for "&&" in operator==, the length check and updateSlot() (21 builds); 13 types of
// the loop variable and the end; 17 forms that add a local name to the release, remove(), the iterators and size(); 11 forms of the
// tests in the vector; "used" on 17 members of the list and the vector.
// Round 40 (worker w11), 5 attempts, 105 builds, code unchanged. Neither word is a register or a slot, so no sums of frequencies apply. 0x368 compares
// "unused.finish" (version 1) with "unused.start" (309); 0x1c8 compares "node" (260) with the last name of "extra" (271).
// 1: nine forms of the vector's constructor. With "finish = 0" first, 0x368 is right, because the scalar replacement gives the name 1 to the
// second member that is set; but the register that holds the zero is then another one, 4 words. 2: fourteen forms of the vector's growth and copy. 0x1c8 is right
// with "position.base() - start" (47 words), with "length += larger(...)" (48 words) and with larger() by value (11 words). 3: 43 pairs and triples of them.
// 4: the last loop as a helper or in other forms, and push_back() with the full test first. 5: that push_back() with forms of 2 and the sizes exchanged.
// None has both right without other differences.
// Round 42 (w11), 1 build: the limit of copyRange() in a local, which corrected the compare in UpdateStreamTexture(), changes nothing here.
// Round 42 (w13), six attempts, no match, but the code replaces the older one: 1 word instead of 2.
// - Cause of 0x1c8: vrp1 compares "extra" (213) with the new name of its loop-closed copy (271) and puts the lower number first. Later
//   passes only substitute there and do not sort again. Retail needs a new name below 213, which comes from the names freed just before vrp1.
// - 1: whole copies of the list's iterator (45 forms). 28 keep the 2 words. end() in the last test of remove() gives 1,024 bytes, and a
//   written copy constructor 1,020 or 1,004 bytes with other registers in the
//   first loop. 3: the same for the vector's iterator, with both orders of push_back() (46 forms): no effect at all, because those
//   copies are gone before remove() is expanded.
// - 2: push_back() with the full test first has 0x368 right and 0xec, 0x108 and 0x1c8 wrong. Late or converted sizes change nothing there.
// - 4: the library's _M_erase(iterator), expanded late and with the position by value, for the last node: 0x1c8 and 0x368 are right.
//   For the node in the loop as well it gives 996 bytes, by reference 2 words.
// - Left, 0x108, "node != first" in front of the loop of remove(): PRE makes its name for the first node (199) long after the others, when
//   only low numbers are free, and the loop pass calls "node" 284. Retail needs "node" below it, as in the older code (260 and 295).
//   5: late and converted sizes and a late clear() on top (50 forms). 6: eleven shapes of the helper, also with copies of the
//   iterator (47 forms). None has all three right.
void CStreamTexture::updateMaterials(TexturePointer &texture)
{
    MutexLock lock(mutex);
    Vector<SlotIterator> unused;
    SlotIterator node = materials.begin();
    CStreamTextureManager *manager = CStreamTextureManager::Get();
    while (node != materials.end()) {
        SlotIterator current = node;
        if (updateSlot(manager, *node, texture))
            current = materials.end();
        ++node;
        if (current != materials.end())
            unused.push_back(current);
    }
    if (unused.size() == materials.size()) {
        materials.clear();
    } else {
        for (int i = 0; i < unused.size(); ++i)
            materials.remove(*unused[i]);
    }
}
