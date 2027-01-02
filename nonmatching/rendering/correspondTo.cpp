// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Not matching: 348 bytes, retail 364. Code of round 37 of w05: the sequence differs from retail in the 11 instructions listed there,
// and apart from the flag the registers agree. The notes up to round 31 speak of the older form of 356 bytes, which needed the
// fitted flag -fno-early-inlining; in it, retail does not simplify the comparison of the end with itself when std::find
// finds nothing, but here GCC returns false directly in that case. The unrolled loop agrees. Tried: pointers and a
// class as iterator, eight forms of the return, a named end and result, and turning off single optimization passes.
// Round 6: the pass that simplifies it is -ftree-pre, which moves the comparison into the predecessors of the result.
// Without that pass the count of the loop is not shared either, and retail shares it. Intrusive pointers as elements
// give 348 bytes.
// Round 9, one attempt: without the fitted flag -fno-early-inlining both -O2 and -O3 give 376 bytes.
// Round 13, four attempts (183 variants) with the headers of the library itself, none of 364 bytes. "if (a || b) return true; if (has &&
// find() != end()) return true; return false;" keeps the comparison with the end and needs no flag (78 of 91 instructions agree,
// registers aside), but then the result of find() shares a register with the return value. Explicit instances of find(), end() and
// operator!=, the instance of std::find_if() with this predicate (retail has it at 0x490904), a search with a predicate,
// and smart pointers as elements or as member do not change that.
// Round 15, two attempts: -finline-limit=300 and -fno-toplevel-reorder change nothing; 48 sets of return forms and instances of
// std::find(), operator!= and end() give 340 to 400 bytes, at most 78 of 91 words. The instances have no effect.
// Round 23, six attempts, 340 to 408 bytes, none of 364. Without the fitted flag there are two groups. A nested test of the flag or a named
// result gives 384 bytes and retail's "moveq r0, r3" for the flag (65 words differ), but the comparison is simplified. One condition
// "has && find() != end()" in front of "return true" gives 340 bytes and keeps the comparison, but the flag and the result of find()
// share r0 with the return value. Retail has both properties. Tried in both groups: contains(), find(), __find(), end() and operator!=
// as templates that are expanded late, operator!= with a bool, named iterators and a named flag, a reference to the result, the
// comparison reversed or as !(a == b), an iterator with its own copy operations, and char or int for the flag and the return type.
// Round 24, six attempts (about 155 variants), 340 to 384 bytes. Retail's two extra words are the "moveq r0, r3" at +0x28 and the copies
// "mov r3, ip" of the found position: the flag and the loop's position stay apart from the return value and from the result of find().
// The comparison survives when it is still a condition at the pass pre, which needs "return true" to be shared with the first two tests;
// phiopt3 then makes the value. In that form (340 bytes) only the merged variables differ: with -fno-tree-copyrename, a diagnosis and
// not a proposal, 11 instructions remain (344 bytes, registers masked). Tried: 21 groupings of the tests; type of the flag and the
// result, accessors; copies, difference and local results of the iterator; -O2 and its parts; the test or the search as a member of
// CStreamTexture with the texture by value or reference; const_iterator as class and as pointer.
// Round 26, two searches (75 forms), 340 to 380 bytes, none of 364: a switch in place of an if, because value range propagation does
// not thread jumps through a switch. On the comparison it is no help: the comparison becomes an assignment, which pre splits again. On the
// flag the comparison survives (340 bytes, at most 20 of 91 words equal), but the flag still shares r0 with the return value and
// "moveq r0, r3" does not appear. The same with the first two tests in a switch and with const_iterator as class and as pointer.
// Round 31, four attempts (45 + 19 + 45 + 28 variants), 340 to 384 bytes, none of 364. Code unchanged. Nearest to retail, without the
// fitted flag: "const bool has = ...; bool found = has; if (found && find() == end()) found = false; if (found) return true; return
// false;" gives 384 bytes, "moveq r0, r3" and 31 of 91 words; up to +0xe8 mainly the end's register and the jump targets differ. What
// remains there is that the comparison with the end is made once for each way to it, and is simplified where nothing is found. The same
// form with "return found" keeps one comparison (340 bytes), but then the flag and the found position are in r0. A search that
// assigns to its own "first" or leaves by one exit changes nothing; pointers or a copy constructor as iterator give 340 or 376 bytes.
// Round 37, six attempts (46 + 48 + 43 + 48 + 48 + 32 forms that compiled as meant), 332 to 468 bytes, none of 364.
// - New: when __find() returns the position as "const void *", the PHI node of the result has another type than the iterator, and copyrename
//   no longer joins them. Then the end stays in r0 and the position in r3 as in retail, with "mov r3, ip" behind the first block. If the
//   caller converts the position back to the type of the iterator, the comparison with the end is not simplified even in a plain
//   "return find() != end()", and the flag -fno-early-inlining is not needed. Both are the form below.
// - Left: "moveq r0, r3" at +0x28 (the flag is still in r0), and the block at +0x100 to +0x110: retail has the position after an
//   increment in ip on all ways out of the loop, joined in one block "mov r3, ip", which bb-reorder copies together with the comparison.
// - The flag is in r3 when the end is read first and the result of find() is not converted back (348 bytes), but then the comparison is
//   simplified where nothing is found. Another type only on the increment or only on the result of find() leaves the end in r4.
// - With unsigned int or char * as the type of the result and of both sides, and "if (found && find() == end()) found = false;", the code has
//   356 bytes, 45 of 91 words equal, retail's flag and ip on all ways out, but no "mov r3, ip", and the comparison is
//   simplified at the end. Retail has the properties of both forms. Forms of the flag on the code below (32) change nothing.
// - The flag through a helper that returns int was written wrongly in this round; see round 38.
// Round 38, six attempts (limit reached), code unchanged. Masked differences to retail in brackets; the form below has 11.
// 1. The library's const_iterator with its converting constructor, a const vector, and operator!= for two iterator types (12 forms): 340
//    bytes (17) or 376. "T *const *" and "T **" are the same type for copyrename, so a const_iterator does not keep the names apart.
// 2. The flag through a helper that returns int or unsigned char (32 forms, 16 of them those of round 37): always in r0, at best 11.
// 3. The result in a named variable, by reference, with one exit, or as a plain pointer (20 forms): 340 to 384 bytes, no "mov r3, ip".
// 4. begin, end and the found position named in the caller, in all combinations (40 forms): the same codes. A named end and a nested
//    test put the flag in r3 (340 bytes, 25), without "moveq".
// 5. The incremented position in a variable of another type, a member of another type, or a written copy constructor (40 forms): the
//    first and the last leave the code below unchanged; the member gives 344 to 368 bytes, at best 12.
// 6. Two conversions of the result, in __find() and in find(), and the type of the comparison (36 forms): only the type that __find()
//    returns counts. const void * gives the code below, unsigned int and char * 348 bytes (19) with the end in r4.
// Round 39, two attempts of one build each, code unchanged. On the code below a nested test that returns true, and a named bool result that
// takes the flag and then the comparison, both give the same 348 bytes with the flag in r0. So one type for flag and result is not enough.
namespace std {
struct random_access_iterator_tag {};
template <class T> class Iter {
public:
    typedef T *pointer;
    explicit Iter(T *const &position) : current(position) {}
    T &operator*() const { return *current; }
    Iter &operator++() { ++current; return *this; }
    T *const &base() const { return current; }

    T *current;
};
template <class T> inline bool operator!=(const Iter<T> &a, const Iter<T> &b) { return a.base() != b.base(); }
template <class T> inline bool operator==(const Iter<T> &a, const Iter<T> &b) { return a.base() == b.base(); }
template <class T> struct vector {
    typedef Iter<T> iterator;
    iterator begin() { return iterator(start); }
    iterator end() { return iterator(finish); }
    T *start; T *finish; T *endOfStorage;
};
// Fitted: the library returns the iterator. The void pointer keeps the result apart from "first" (see round 37).
template <class Iterator, class T>
inline const void *__find(Iterator first, Iterator last, const T &value, random_access_iterator_tag)
{
    for (int trips = (last.base() - first.base()) >> 2; trips > 0; --trips) {
        if (*first == value)
            return first.base();
        ++first;
        if (*first == value)
            return first.base();
        ++first;
        if (*first == value)
            return first.base();
        ++first;
        if (*first == value)
            return first.base();
        ++first;
    }
    switch (last.base() - first.base()) {
    case 3:
        if (*first == value)
            return first.base();
        ++first;
    case 2:
        if (*first == value)
            return first.base();
        ++first;
    case 1:
        if (*first == value)
            return first.base();
        ++first;
    case 0:
    default:
        return last.base();
    }
}

template <class Iterator, class T>
inline Iterator find(Iterator first, Iterator last, const T &value)
{
    typedef typename Iterator::pointer Pointer;
    return Iterator(static_cast<Pointer>(const_cast<void *>(__find(first, last, value, random_access_iterator_tag()))));
}

}
namespace glitch { namespace video { class ITexture; } }
class CStreamTexture {
public:
    unsigned char unknown_000[0x98];
    glitch::video::ITexture *lowResTexture;
    glitch::video::ITexture *highResTexture;
    glitch::video::ITexture *alphaTexture;
    std::vector<glitch::video::ITexture *> lowResTextures;
    unsigned char unknown_0b0[0x1c];
    bool hasLowResTextures;
};
class correspondTo {
public:
    bool operator()(CStreamTexture *texture);
private:
    glitch::video::ITexture *m_texture;
};
bool correspondTo::operator()(CStreamTexture *texture)
{
    if (m_texture == texture->lowResTexture || m_texture == texture->highResTexture)
        return true;
    return texture->hasLowResTextures
        && std::find(texture->lowResTextures.begin(), texture->lowResTextures.end(), m_texture) != texture->lowResTextures.end();
}
