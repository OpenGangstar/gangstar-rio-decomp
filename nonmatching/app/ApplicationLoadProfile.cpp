// FLAGS: --param inline-unit-growth=0 --param large-unit-insns=760 -O3 -fstack-protector -fno-strict-aliasing -fsigned-char
//
// Application::LoadProfile: looks up the colour correction of the device in a text file. Member names
// are inferred from use; unknown_ members and virtual functions are named after their offset.
//
// Not matching: same size as retail, 31 of 712 words differ: stack slots and the place of one cold block (see the last round
// below). The next lines describe the state before round 12.
// What is left, all of it in the inlined vector::operator= and what depends on it:
// - Retail places the "length > size()" path after the cold assertion block of seek(), so GCC gave it a
//   lower frequency than here (about 37 to 57 against 76, see -fdump-rtl-bbro).
// - The two iterators of the copy loop use r8 and sl the other way round, and the new start of the vector is
//   copied to its second register after the old storage is freed instead of before the copy loop.
// Tried: library helper layers, explicit instantiation of each vector member, -fno-early-inlining, all
// limits of the unit size from 400 to 1700, nested ifs, loop forms and the types of size and position
// (int position gives the operand order of the loop test).
// With pointers instead of begin() and end() as arguments of _M_allocate_and_copy in vector::operator=, the size is
// 2848 bytes as in retail and the registers of the copy loop agree. Then only the path "length > size()" is placed too
// early and two stack slots are exchanged.
// Round 6: the same path of TimedValues::operator= matches now. There GCC had to estimate the test of self assignment at
// 70 percent instead of 78. Here GCC folds that test before it estimates branches; with 70 percent for it the path
// would get frequency 53 (not 76), below the 58 of the assertion block of seek(), as in retail. What keeps the
// test alive in retail until after the estimate is not known. An explicit instance of vector::operator= does not work:
// the unit limits are used up before GCC expands it.
// Round 7: the pointer arguments together with intrusive_ptr::operator-> marked used (limit 760) give 2848 bytes and the
// right place for the assertion block. Left are the order of the cold blocks and some rotated spill slots.
// Round 10, three attempts with the headers of the library itself (NDK r8e, GCC 4.4.3), limits read from the
// overall_insns of -fdump-ipa-inline-details: without a limit 2996 bytes; with an instance of ~basic_string() and limit 755
// 2852 bytes, the calls of retail, and differences only in vector::operator=, its cold blocks and the spill slots 56, 60 and 64.
// A call cycle through operator new makes GCC expand vector::operator= late (limit 770): also 2852 bytes, and the path
// "length > size()" still comes too early.
// Round 11, three attempts with the headers of the library: explicit instances of ten functions, alone or with _M_allocate_and_copy, at
// limits from 740 to 800. Closest is _M_allocate_and_copy alone: 2,844 bytes at every limit tried from 770 to 795, with differences
// only in vector::operator=, its cold blocks and the constant pool. An instance of vector::operator= gives 2,308 to 2,428 bytes.
// Round 12, seven attempts. Two things together give the size of retail: the stored pointers as arguments of
// _M_allocate_and_copy, and an instance of intrusive_ptr<IReadFile>::operator->, of which retail holds a copy.
// The instruction that differed between the sizes 2844, 2848 and 2852 is the copy of the new start of the vector: with iterators it
// comes before the copy loop, with pointers after the old storage is freed.
// Order of the cold blocks by -fdump-rtl-bbro-details: retail has the two exits of _M_leak() (frequency 62), then the
// assertion of seek(), then the path "length > size()". Ours has 91 for the assertion and 76 for the path; without the instance
// the assertion has 60, which fits, but the path still has 76 and must be below that.
// Also tried: two and three more functions that assign such a vector (limit 950: GCC expands operator= late, same size, same
// frequency of the path), second callers of std::copy and _Destroy, size() expanded in the last branch (2,816 bytes), and an instance
// of operator= at limits from 800 to 980 (2,440 bytes).
// Round 13, three attempts: 19 sets of instances and "extern template" for operator-> of the file, the file system and the device:
// only the one for IReadFile counts, as an instance or as "extern template". "used" on operator=, limits from 700 to 1200: up to 808
// it stays a call, from 809 on GCC expands it together with all releases of the strings (2,984 bytes).
// Sections (round 11): strings and messages exact; tokens = GetTokens(...) different (above); replacing, lower case, comparison
// and the 13 sscanf calls same shape, other stack slots; matrix and release of the strings exact but for one slot.
// Round 15, three attempts: instances of vector<string>::size() and operator==<char>(), which retail holds, and of
// ~intrusive_ptr<IReadFile>() at limits from 720 to 1000 (48 sets); four of them with -finline-limit=300; 48 forms of the two
// other branches of vector::operator=. None is better.
// Round 21, four attempts (160 variants), the best state so far, but only with test code, so the source below is unchanged:
// - Cause of the registers and stack slots: LoadProfile is the only caller of vector<string>::operator= here, so GCC expands it in the
//   early pass. With a second caller (tests only) it is expanded late. Then, with the instance of operator-> and limits
//   from 920 to 980, all registers and stack slots agree, and 68 words are left: the order of the cold blocks, the branches to them and
//   the offsets to the constant pool. Without the instance 89 words are left (limits 920 to 960). Which function of retail is
//   the second caller is not known; LoadPerfProfiles is not, its strings use GameAllocator.
// - The order of the cold blocks: in operator= itself the test of self assignment has 78 percent (frequencies 1618 and 1268). If
//   GCC can fold the test while it expands the call, it scales by 1268 and the path "length > size()" gets 76. A small test shows that
//   the factor stays if the test is still there after the expansion. The path would then get 107 * 900 / 1618 = 59.5, below
//   the exits of _M_leak() (62) and the assertion of seek() without the instance (60), which is the order of retail.
// - This is not confirmed in LoadProfile: helpers that return the source or the target by reference (tests only), expanded early
//   or with a second caller, leave the frequency at 76. A source form that keeps the test until later is what is missing.
// Round 20, ten attempts (two sections; 131 words became 101):
// - The second size test, the lower case and the comparison are in an inline function that returns bool. That corrects slots
//   and branches. With the second caller of operator= (tests only, limit 950) 60 words are left: the blocks of _M_leak(), and
//   the register of one reload.
// - Retail puts the calls of _M_leak_hard() in front of the assertion of seek() (91) and of the path "length > size()" (76). They have
//   68 here. Cause of the 68: GCC takes the branch "size() < 3" with 71 percent, because calls follow on the other side, and
//   "size() < 16" with 50. With a loop over the first three strings the first branch has 50 percent, the calls get 118 and the order
//   of these blocks is right (117 words, limit 750, no test code), but then the end of the loop is placed too late: retail still
//   continues straight on with "continue". So the first branch must have about 53 to 61 percent. A "return false" in an inline
//   function that is expanded after the profile pass would give 61 (71 from the calls, 39 from the early return), and the calls
//   92 or more. Inferred, not confirmed.
// - Both size tests in the helper: 2,864 bytes, as GCC expands it early, before the prediction counts. With a second caller of
//   the helper (tests only) the limits from 750 to 1300 give 1,852 to 2,728 or 2,984 bytes, never 2,848.
// - No effect: operator= as "inline" at limit 750; nested ifs; goto; other types and forms of the size test; "tokens" as a member or
//   in a derived class (GCC still folds the self-assignment test). Worse: operator= as an explicit instance or "extern template"
//   (2,304 to 2,440 bytes, or 2,984 with "inline"), a named result or a reference to it, a loop over the two lower-case calls.
// Round 21, twelve attempts in two sections (101 words became 31; an older entry above has the same number):
// - Confirmed: both size tests, the underscores and the lower case are in a function that is expanded late. The calls of
//   _M_leak_hard() then have frequency 112 and the right place. The comparison has to stay outside (2,840 bytes inside).
//   Any limit from 750 to 774 gives the same code.
// - Left: one rotated group of stack slots (84 to 100) and the block that releases a string, which comes in front of the
//   first assertion instead of behind it. Both have one cause: the reading loop is too frequent relative to the function
//   (900 to 38, the release and the assertion both have 4). GCC divides the 9 percent of a loop exit by the number of
//   exits. Here there are three, 3 percent each; the third is __throw_bad_alloc() in vector::operator=. With two exits
//   the entry has 58.
// - So something between operator= and the throw is expanded late in retail. With "extern template" on allocator::allocate() all
//   stack slots but one agree, but the allocation leaves the straight path (2,852 bytes). On _M_allocate(), which
//   retail holds at 0x40a278, or on _M_allocate_and_copy(): 2,824 bytes, other registers. Only the throw in a function of its own:
//   2,852 bytes, other registers. With the second caller of operator= (tests only): 2,864 bytes or more.
// - operator= in a late helper for GetTokens(): 2,976 bytes or more. operator= as "inline" with "extern template", also with such
//   declarations for _Destroy and __uninitialized_copy_a: 2,308 to 3,100 bytes.
// - No effect: 7 forms of the comparison, 6 of the loop condition, 5 of the use of the result. "&&" between the helper and the
//   comparison gives the entry 165 (2,864 bytes); "||" with "continue" 111 (107 words).

#define GAME_INLINE_STRING_RELEASE
#define GAME_INLINE_STRING_EDITING
#define GAME_VECTOR_RESERVE
#include "../../src/game/core/LibraryContainers.h"

extern "C" {
void __assert2(const char *file, int line, const char *function, const char *condition);
char *strstr(const char *text, const char *part);
char *strcpy(char *destination, const char *source);
int sscanf(const char *text, const char *format, ...);
int tolower(int character);
}

void operator delete(void *memory) throw();

namespace std {

void __throw_bad_alloc() __attribute__((noreturn));

template <class T>
class allocator {
public:
    template <class U>
    struct rebind {
        typedef allocator<U> other;
    };

    allocator() throw() {}
    allocator(const allocator &) throw() {}
    template <class U>
    allocator(const allocator<U> &) throw() {}
    ~allocator() throw() {}

    size_t max_size() const throw() { return size_t(-1) / sizeof(T); }
    T *allocate(size_t count, const void * = 0)
    {
        if (__builtin_expect(count > this->max_size(), false))
            std::__throw_bad_alloc();
        return static_cast<T *>(::operator new(count * sizeof(T)));
    }
    void deallocate(T *memory, size_t) { ::operator delete(memory); }
    void construct(T *place, const T &value) { ::new (static_cast<void *>(place)) T(value); }
    void destroy(T *object) { object->~T(); }
};

typedef basic_string<char, char_traits<char>, allocator<char> > string;

// The library holds these functions.
template <>
string::basic_string(const string &other);
template <>
string::basic_string(const char *text, const allocator<char> &allocator);
template <>
string &string::assign(const string &other);
template <>
void string::_M_leak_hard();
template <>
void string::_Rep::_M_destroy(const allocator<char> &allocator) throw();

template <class T, class Alloc>
vector<T, Alloc> &vector<T, Alloc>::operator=(const vector &other)
{
    if (&other != this) {
        const size_t length = other.size();
        if (length > capacity()) {
            T *storage = _M_allocate_and_copy(length, other._M_impl._M_start, other._M_impl._M_finish);
            std::_Destroy(this->_M_impl._M_start, this->_M_impl._M_finish, this->_M_get_Tp_allocator());
            this->_M_deallocate(this->_M_impl._M_start, this->_M_impl._M_end_of_storage - this->_M_impl._M_start);
            this->_M_impl._M_start = storage;
            this->_M_impl._M_end_of_storage = this->_M_impl._M_start + length;
        } else if (size() >= length) {
            std::_Destroy(std::copy(other.begin(), other.end(), begin()), end(), this->_M_get_Tp_allocator());
        } else {
            std::copy(other._M_impl._M_start, other._M_impl._M_start + size(), this->_M_impl._M_start);
            std::__uninitialized_copy_a(other._M_impl._M_start + size(), other._M_impl._M_finish, this->_M_impl._M_finish,
                                        this->_M_get_Tp_allocator());
        }
        this->_M_impl._M_finish = this->_M_impl._M_start + length;
    }
    return *this;
}

// Delays the inlining of the destructor, so three calls of _M_dispose stay calls as in retail.
template string::~basic_string();

inline bool operator==(const string &left, const string &right)
{
    return left.size() == right.size() && !char_traits<char>::compare(left.data(), right.data(), left.size());
}

template <class InputIterator, class OutputIterator, class Operation>
inline OutputIterator transform(InputIterator first, InputIterator last, OutputIterator result, Operation operation)
{
    for (; first != last; ++first, ++result)
        *result = operation(*first);
    return result;
}

}

namespace glitch {

class IReferenceCounted {
public:
    virtual ~IReferenceCounted();

private:
    int m_references;
};

void intrusive_ptr_release(const IReferenceCounted *object);

}

namespace boost {

template <class T>
class intrusive_ptr {
public:
    ~intrusive_ptr()
    {
        if (px)
            intrusive_ptr_release(px);
    }
    bool operator!() const { return px == 0; }
    T *get() const { return px; }
    T *operator->() const
    {
        if (!px)
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__,
                      "px != 0");
        return px;
    }

private:
    T *px;
};

}

namespace glitch {

namespace io {

class IReadFile : public IReferenceCounted {
public:
    virtual void unknown_v008();
    virtual int read(void *buffer, unsigned int size);
    virtual void unknown_v010(); virtual void unknown_v014();
    virtual bool seek(long position, bool relative);
    virtual void unknown_v01c();
    virtual long getSize() const;
};

class IFileSystem : public IReferenceCounted {
public:
    virtual void unknown_v008();
    virtual boost::intrusive_ptr<IReadFile> createAndOpenFile(const char *name);
};

}

class IDevice {
public:
    io::IFileSystem *getFileSystem() const { return m_fileSystem; }

private:
    unsigned char unknown_00[44];
    io::IFileSystem *m_fileSystem;
};

}

namespace glf {

class App {
public:
    virtual ~App();

private:
    unsigned char unknown_00004[96916];
};

class Console {
public:
    static void Println(const char *format, ...);
};

}

// Retail holds a copy of this function; the instance keeps the call in seek() until late, which gives its frequency.
template glitch::io::IReadFile *boost::intrusive_ptr<glitch::io::IReadFile>::operator->() const;

namespace MyMath {

struct Vect3D {
    Vect3D() {}

    union {
        struct {
            float x, y, z;
        };
        float elements[3];
    };
};

struct Mat4D {
    union {
        float m[4][4];
        float elements[16];
    };
};

Mat4D ComputeColorOffsetMatrix(Vect3D shadows, Vect3D midtones, Vect3D highlights, Vect3D offset, float amount);

}

const char *AndroidGetPhoneManufacturer();
const char *AndroidGetDeviceModel();
const char *AndroidGetDeviceFW();
int ReplaceChar(char *text, char from, char to);
std::vector<std::string, std::allocator<std::string> > GetTokens(const char *text, std::string separators, bool unknown);

extern float g_ColorMatrix[16];
extern char COLOR_CORRECTION[];

class Application : public glf::App {
public:
    int LoadProfile(const char *name);

private:
    unsigned char unknown_17a98[36];
    glitch::IDevice *m_device;
};

// Inferred: brings the names of a line into the form of the names of the device, if the line holds all values.
// As a template with a copy elsewhere GCC expands it only after it has estimated the branches, which gives the frequency of
// the calls of _M_leak_hard(). No copy of it is known in retail, so this declaration is a stand-in.
template <class T>
inline bool prepareNames(T &tokens, size_t count)
{
    if (tokens.size() < 3)
        return false;
    ReplaceChar(const_cast<char *>(tokens[0].c_str()), '_', ' ');
    ReplaceChar(const_cast<char *>(tokens[1].c_str()), '_', ' ');
    ReplaceChar(const_cast<char *>(tokens[2].c_str()), '_', ' ');
    if (tokens.size() < count)
        return false;
    std::transform(tokens[0].begin(), tokens[0].end(), tokens[0].begin(), tolower);
    std::transform(tokens[1].begin(), tokens[1].end(), tokens[1].begin(), tolower);
    return true;
}
extern template bool prepareNames<std::vector<std::string, std::allocator<std::string> > >(
    std::vector<std::string, std::allocator<std::string> > &, size_t);

int Application::LoadProfile(const char *name)
{
    boost::intrusive_ptr<glitch::io::IReadFile> file = m_device->getFileSystem()->createAndOpenFile(name);
    if (!file) {
        glf::Console::Println("Couldn't open file %s", name);
        return 0;
    }

    std::vector<std::string, std::allocator<std::string> > tokens;
    std::string manufacturer(AndroidGetPhoneManufacturer());
    std::string model(AndroidGetDeviceModel());
    std::string firmware(AndroidGetDeviceFW());
    glf::Console::Println("Manufacturer : %s", manufacturer.c_str());
    glf::Console::Println("Model : %s", model.c_str());
    glf::Console::Println("Firmware : %s", firmware.c_str());
    ReplaceChar(const_cast<char *>(manufacturer.c_str()), '_', ' ');
    ReplaceChar(const_cast<char *>(model.c_str()), '_', ' ');
    ReplaceChar(const_cast<char *>(firmware.c_str()), '_', ' ');

    int found = 0;
    float amount;
    MyMath::Vect3D shadows;
    MyMath::Vect3D midtones;
    MyMath::Vect3D highlights;
    MyMath::Vect3D offset;
    char line[1024];
    const unsigned int size = file->getSize();
    int position = 0;
    while (file->read(line, 128) && size > position) {
        const char *end = strstr(line, "\r\n");
        position += end ? end + 2 - line : 128;
        file->seek(position, false);
        tokens = GetTokens(line, " ", true);
        if (!prepareNames(tokens, 16))
            continue;
        if (tokens[0] == manufacturer && tokens[1] == model) {
            sscanf(tokens[3].c_str(), "%f", &shadows.x);
            sscanf(tokens[4].c_str(), "%f", &shadows.y);
            sscanf(tokens[5].c_str(), "%f", &shadows.z);
            sscanf(tokens[6].c_str(), "%f", &midtones.x);
            sscanf(tokens[7].c_str(), "%f", &midtones.y);
            sscanf(tokens[8].c_str(), "%f", &midtones.z);
            sscanf(tokens[9].c_str(), "%f", &highlights.x);
            sscanf(tokens[10].c_str(), "%f", &highlights.y);
            sscanf(tokens[11].c_str(), "%f", &highlights.z);
            sscanf(tokens[12].c_str(), "%f", &offset.x);
            sscanf(tokens[13].c_str(), "%f", &offset.y);
            sscanf(tokens[14].c_str(), "%f", &offset.z);
            sscanf(tokens[15].c_str(), "%f", &amount);
            glf::Console::Println("Found color correction profile!");
            strcpy(COLOR_CORRECTION, "#define COLOR_CORRECTION\n");
            found = 1;
            break;
        }
    }

    const MyMath::Mat4D matrix = MyMath::ComputeColorOffsetMatrix(shadows, midtones, highlights, offset, amount);
    g_ColorMatrix[0] = matrix.elements[0];
    g_ColorMatrix[1] = matrix.elements[1];
    g_ColorMatrix[2] = matrix.elements[2];
    g_ColorMatrix[3] = matrix.elements[3];
    g_ColorMatrix[4] = matrix.elements[4];
    g_ColorMatrix[5] = matrix.elements[5];
    g_ColorMatrix[6] = matrix.elements[6];
    g_ColorMatrix[7] = matrix.elements[7];
    g_ColorMatrix[8] = matrix.elements[8];
    g_ColorMatrix[9] = matrix.elements[9];
    g_ColorMatrix[10] = matrix.elements[10];
    g_ColorMatrix[11] = matrix.elements[11];
    g_ColorMatrix[12] = matrix.elements[12];
    g_ColorMatrix[13] = matrix.elements[13];
    g_ColorMatrix[14] = matrix.elements[14];
    g_ColorMatrix[15] = matrix.elements[15];
    return found;
}
