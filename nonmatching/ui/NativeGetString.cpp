// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Text of a menu movie by pack name and string name.
// Not matching: 908 bytes, retail 972. Retail keeps a second copy of the string header address for the
// comparison with the shared empty string (mov r1, r3 at +0x108 and mov r1, r2 at +0x214), so it tests
// an empty string again in the second begin(); here GCC skips those tests (+0x378 to +0x3bc).
// With __builtin_expect(_M_rep() == &_S_empty_rep(), false) in _M_leak_hard() of LibraryContainers.h the size is
// 948 bytes and the tests are there, but the second copy of the address is not. The shared header is unchanged.
// Tried with it: named pointers in _M_leak() and _M_leak_hard(), other forms of the comparison and of end(), allocators
// without declared constructors, and single optimization flags.
// Round 11, three attempts: compiled against the string and algorithm headers of libstdc++ 4.4.3 (in scratch files), with
// _M_mutate(), _S_construct() and _M_dispose() only declared, the size is 948 bytes too, again without the second copy of
// the address. A helper with the string by reference or by pointer, named iterators, and other casts of tolower
// do not change that code; a written loop gives 980 bytes, and nine single optimization flags do not match either.
// _M_leak_hard() defined outside the class changes nothing.
// Round 18, six attempts. Retail has two names for the header address where the paths of the empty string join, and it
// keeps the test because the first path arrives with a known value. 1: _M_leak_hard() and end() expanded late give retail's
// 972 bytes, but another structure (197 instructions differ, 63 in the code below). 2: seven smaller helpers expanded late
// too, no change. 3: the original headers with late instances, 1,020 bytes with the release expanded. 4 to 6: the comparison
// with pointers of another type, as an integer or on the text, and the header address computed first (956 to 980 bytes):
// GCC then does keep a second name, but of the text pointer. Nearest is the comparison with __builtin_expect as above, 948
// bytes, 58 instructions.
// Round 19. Difference of the 948-byte form (the hint in _M_leak_hard()) to retail, 24 bytes: for each of the two strings retail
// has the copies "mov r1, r3" (+0x108; +0x214 with r2) on the path of the changed string and "mov r1, r8" (+0x3a8; r5 at
// +0x38c) on that of the empty one, and compares r1, not r3, with the empty string. The other differences are the order of the
// four small blocks at the end (+0x378 to +0x3bc) and one branch in them.
// Six attempts, none better. The hint is only a probability: it makes the path of the empty string so cold that PRE creates
// no PHI nodes for it. In retail that path skips the test of the reference count, but not the comparison, once for each string
// at the first join; our forms skip neither there (with the hint) or both (without it, with PHI nodes, by vrp2 and then dom2).
// dom2 fails at the first join because it replaces the header by the empty string before it looks up the count.
// 1: the empty string expected, as in _M_dispose(), 940 bytes, loops placed first. 2: ten orders of the comparison, no change.
// 3: ten other types; through _Rep_base dom1 does skip the count, but a second text pointer appears, 964 bytes.
// 4 and 5: single flags (no vrp, gcse, pre, copy-prop, ccp, dominator-opts, fre, ch, ter, dse, sink, sra, copyrename), 904 to
// 1,020 bytes; without early inlining 972 bytes, but the loops stand elsewhere. 6: _Rep_base in _M_leak() and for the count
// too, 908 to 988 bytes; 972 with other instructions.
// Round 26, five attempts, none better. The 16 missing instructions are no call and no release: for each string the copies
// named in round 19 and a block of their own for the empty string. Of retail's game code only two functions of
// glitch::gui::CGUITTFont have the same copy. 1: --param max-inline-insns-single from 1 to 8 (284 to 456 bytes; this GCC has no
// parameter for the early inliner). 2: -fno-tree-vrp or -fno-tree-dominator-opts with each of 12 other flags (884 to 1,004
// bytes). 3: members of the string expanded late, now together with the hint: the same code as the hint alone, or 900 to 932
// bytes. 4: _M_leak() and _M_leak_hard() with returns, nested or with else, and with three estimates of the comparison: the same
// code for each estimate; with the reference count tested first 972 bytes, but other instructions. 5: forms of the loop in
// transform() and a helper for both strings, late or not: the same code, or 904 bytes.

// Round 31 (w16), more than six attempts, code unchanged. Retail's calls are all there; the assignment of a text does not occur here.
// Base: the original headers (scratch only), _M_mutate(), _S_construct() and _M_dispose() only declared, 932 bytes, 189 of 243
// instructions in order (this draft has 183). Registers, loops and calls are as in retail.
// - toString() expanded late (used) puts the two blocks with strlen() in retail's order: 193.
// - With that and the hint of round 19: 940 bytes, 194, and the third comparison of each string has retail's order of operands.
// - With -fno-cse-follow-jumps, as a test only, 956 bytes: the empty string then reaches the second comparison, as in retail. What is
//   left are the four copies of round 19, 16 bytes. So retail holds the header of the second comparison in a register of its own,
//   which keeps cse from skipping that comparison. Here copyrename and the way out of SSA join it with the header of the first one.
// Without effect on that: 18 small string and iterator members late, helpers for the lower case by reference, pointer or iterators,
// the comparison as void, const, by a member or with the sides exchanged (as a number, char or base 956 bytes, other instructions).

#define GAME_LIBRARY_CONTAINERS
#define GAME_INLINE_STRING_EDITING
#include "../../src/game/core/LibraryContainers.h"

extern "C" int tolower(int character);

namespace std {

template <class InputIterator, class OutputIterator, class Function>
inline OutputIterator transform(InputIterator first, InputIterator last, OutputIterator result, Function function)
{
    for (; first != last; ++first, ++result)
        *result = function(*first);
    return result;
}

}

namespace gameswf {

class ASValue {
public:
    enum { STRING = 3, STRING_OBJECT = 4 }; // Names inferred.

    ASValue() : m_type(0), m_flags(0) {}
    ASValue(bool value) : m_type(1), m_flags(0) { m_bool = value; }
    ASValue(const char *value) : m_type(0), m_flags(0) { setString(value); }
    ~ASValue() { dropRefs(); }

    ASValue &operator=(const ASValue &other);
    void setString(const char *value);
    void dropRefs();
    double toNumber() const;
    const char *toCStr() const;
    bool isString() const { return m_type == STRING || m_type == STRING_OBJECT; }
    const char *toString() const { return isString() ? toCStr() : 0; } // Name inferred.

private:
    unsigned char m_type;
    unsigned char m_flags;
    union {
        bool m_bool;
        double *unknown_04;
    };
    int unknown_08;
};

struct ASEnvironment {
    ASValue *m_stack;
};

struct FunctionCall {
    ASValue *result;
    int unknown_04;
    int unknown_08;
    ASEnvironment *env;
    int argumentCount;
    int firstArgument;

    ASValue &arg(int index) const { return env->m_stack[firstArgument - index]; }
};

}

class StringManager {
public:
    const char *getString(const char *pack, const char *name) const;
};

class Application {
public:
    static Application *s_application;

    unsigned char unknown_00000[97000];
    StringManager *m_stringManager;
};

void NativeGetString(const gameswf::FunctionCall &call)
{
    const StringManager *strings = Application::s_application->m_stringManager;
    String pack(call.arg(0).toString());
    String name(call.arg(1).toString());
    std::transform(pack.begin(), pack.end(), pack.begin(), tolower);
    std::transform(name.begin(), name.end(), name.begin(), tolower);
    *call.result = strings->getString(pack.c_str(), name.c_str());
}
