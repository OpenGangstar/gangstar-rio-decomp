// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector --param large-unit-insns=100 --param inline-unit-growth=144
// Text of the shop's progress page: missions, races, achievements and the player's statistics.
// Not matching: 7368 bytes, as in retail, with the same stack frame; 6 of 1842 words differ.
// Sections (retail address: state):
//   5a8d28-5a8f04  statistics, first stream            exact
//   5a8f08-5a9210  three loops that join the words     exact
//   5a9214-5a9728  members of the result               exact
//   5a9730-5aa488  growth of the text and operator>>   exact
//   5aa490-5aa558  growth when " " is outside the text  the size is in r3 instead of r2 at 5aa4c4, 5aa508 and 5aa54c
//                                                      (a load and an addition each)
//   5aa55c-5aa9f0  other cold blocks                   exact
// The two inlining limits were fitted to the helper calls that retail keeps; they are not known build flags.
// The explicit instance of operator+=(const char *) and setNumber() decide which copies of the string code are
// expanded, and so the registers of the whole function.
// Tried for the last six words: 15 forms of append(), 10 of reserve() and of the members of _Rep, 13 more explicit
// instances, each explicit instance left out, and six optimization flags.
// Cause: the size that is loaded after _M_dispose() is linked by register copies only to the destination address (sl).
// Retail's r2 needs a copy between that address and the old size, which is in r2: there the sum "text + size" of the
// test for an outside pointer is a separate value. In ours the compiler merges it with the destination address, which
// then conflicts with the old size. No effect: std::less, member and negated forms of that test, void pointers, a
// named, __restrict__ or indexed destination, the allocator base of the text pointer, _Rep_base, and about 40 flags.
// Round 8, one attempt for each new idea: "used" on or an explicit instance of the test for an outside pointer keeps it
// out of early inlining, but the budget then expands more string code (7476 or 7580 bytes; larger budgets give more).
// "used" on size(), capacity(), _M_rep(), _M_data(), _M_copy() and get_allocator(), and "extern template" for the
// explicit instances, change nothing.
// The string of the original libstdc++ 4.4.3 headers was also tried in a scratch copy, with 9 sets of explicit instances
// and growth limits from 100 to 300. Its members are not declared inline, so GCC expands others: 5260 to 9412 bytes, the
// nearest 7372, never with the calls of retail.
// Round 12, one attempt: six forms of the test for an outside pointer with seven forms of the destination. None has fewer
// than 6 words.
// Round 15, four attempts. The dumps show where the two values join: PRE makes one PHI for the destination, and copyrename
// gives the sum of the test the same name. Tests on integers or other pointer types prevent the PHI (7300 bytes), a cast of
// the finished sum changes nothing. 16 forms of the three loops and 30 settings for append(" ") have 6 words or more. The
// merged file of the Native functions with the original headers has the same 6 words at this place, so neither the string
// class nor the inliner's limit is the cause.
// Round 28, 5 attempts, about 60 forms, still the same six words, all of them one register. 1 and 2: the destination as a
// void, unsigned char or __restrict__ pointer, the sum of the test as a variable, and the size by reference. 3: one variable
// for the sum and the destination. 4: 20 optimization flags. 5: -fno-tree-copyrename with 13 growth limits and 6 forms.
// The dumps confirm the cause above. The register allocator links the old size (r2) to the destination only if the two do not
// overlap. Here copyrename4 gives the sum of the test the name of the destination, so they overlap and the link is missing.
// With -fno-tree-copyrename the sum is separate and the link is there, but the text pointer is then in r3 and linked too, and
// the function has 7456 bytes. copyrename refuses to join two names only for incompatible types, different memory tags, two
// user variables that are not from inline functions, two default definitions, or abnormal edges. With incompatible types PRE
// makes no common value for the sum and the destination (7264 to 7312 bytes). The other cases have not been reached.
// Round 29, 2 attempts (11 and 5 forms), none better. Same six words: the sum compared as a void pointer, the text stored as a
// void pointer, the destination as a reference or through a small iterator class. Twelve words, with exchanged operands of the
// comparison: the finished sum compared as an unsigned integer, or the test through the iterator class. Other sizes: the test
// on a difference (7260 and 7384 bytes), all of the test or the destination on integers (7308), the end of the text as a
// parameter or a reference (7312), and the copy repeated in the branch (6952).
// Round 41 (w11), 4 attempts, 29 builds, code unchanged. The six words are one register in three places. The size takes the first free register, r3. Nothing
// else is live in r3 there, so sums of frequencies do not decide it: retail's r2 has to come from a preference, as the cause above says.
// 1: the sum, the size or the start of the text as constant locals: 7312 bytes, or the same six words. 2: the debug flags -g, -gstabs+ and -ggdb3: the same.
// 3: fourteen forms of the test with two returns, a result variable, "?:", "|" and negations: the same six words, 7312 or 7352 bytes, or 133 words, because two
// returns (or a result variable) give other estimates and so other stack slots; the six words stay wrong there too. 4: seven ways to write the two
// additions in the loops: the chained, named and referenced ones are the same; append(" ") gives 7604 bytes, a local array 7224.
// Round 42 (w11), no build: the allocator's dump has one link for this size, to the destination address (sl), and none to r2 or to another register. The size
// is used only in the addition and is no argument of a call, so no statement here would give it a preference for r2.
// Round 45 (w09), calculated from the dumps, no form built; the code is unchanged. Four ways to r2 were checked. Scripts:
// build/workers/w09/r45.
// - Another value in r3: none is live there, in retail or here.
// - A neighbour that is not coloured yet and prefers r3, which would make r3 dearer: in the three places these are the addresses of the
//   stack guard and of s_player, the result object, mission, the buffer of a number and the address of text. None of the six found in the
//   dump has a register link for a copy.
// - A register changed after the allocation: no, the size has r3 from the allocator to the last pass.
// - A link to r2: it needs "text + size" of the test as a value of its own; retail has this addition twice, at 5a9854 and again at
//   5aa608. Here PRE makes two PHIs, one for the sum of the test and the hot branch, one for all branches, and copyrename4 joins them,
//   because all are compiler temporaries of compatible types. With incompatible types the values are not equal for PRE. So no form was
//   found on paper that keeps them apart.
// - Nothing to compare: in all of retail, the load of the size behind _M_dispose() with the text pointer ending in the addition occurs
//   only in these three places.
extern "C" {
void *memcpy(void *destination, const void *source, __SIZE_TYPE__ size);
unsigned int strlen(const char *text);
}

int exchangeAndAdd(volatile int *value, int amount); // Unnamed in retail.
void CustomFree(void *pointer, int hint);

template <typename T>
class GameAllocator {
public:
    GameAllocator() {}
    GameAllocator(const GameAllocator &) {}
    ~GameAllocator() {}

    typedef unsigned int size_type;
};

// The parts of the GNU library that this file uses: the reference-counted string and the input of one word.
namespace std {

void __throw_length_error(const char *text) __attribute__((noreturn));

template <typename T>
struct char_traits {
    static void assign(T &destination, const T &source) { destination = source; }
    static T *copy(T *destination, const T *source, __SIZE_TYPE__ count)
    {
        return static_cast<T *>(__builtin_memcpy(destination, source, count));
    }
    static int eof() { return -1; }
    static bool eq_int_type(const int &a, const int &b) { return a == b; }
    static T to_char_type(const int &value) { return static_cast<T>(value); }
    static int to_int_type(const T &value) { return static_cast<unsigned char>(value); }
};

template <typename Size>
inline void checkLength(Size available, Size count, const char *name)
{
    if (available < count)
        __throw_length_error(name);
}

template <typename Char>
inline bool isDisjunct(const Char *other, const Char *text, __SIZE_TYPE__ size)
{
    return other < text || text + size < other;
}

template <typename Char, typename Traits, typename Alloc>
class basic_string {
    typedef __SIZE_TYPE__ size_type;

    struct _Rep {
        size_type length;
        size_type capacity;
        int references;

        static const size_type _S_max_size = 0x3ffffffc;
        static size_type _S_empty_rep_storage[];

        static _Rep &_S_empty_rep()
        {
            void *storage = reinterpret_cast<void *>(&_S_empty_rep_storage);
            return *reinterpret_cast<_Rep *>(storage);
        }
        bool _M_is_shared() const { return references > 0; }
        void _M_set_sharable() { references = 0; }
        void _M_set_length_and_sharable(size_type count)
        {
            _M_set_sharable();
            length = count;
            _M_refdata()[count] = Char();
        }
        Char *_M_refdata() throw() { return reinterpret_cast<Char *>(this + 1); }
        static _Rep *_S_create(size_type capacity, size_type old_capacity, const Alloc &allocator);
        void _M_dispose(const Alloc &allocator)
        {
            if (__builtin_expect(this != &_S_empty_rep(), false))
                if (exchangeAndAdd(&references, -1) <= 0)
                    _M_destroy(allocator);
        }
        void _M_destroy(const Alloc &) throw()
        {
            // The shared empty string is never released.
            if (this != &_S_empty_rep())
                CustomFree(this, 0);
        }
        Char *_M_clone(const Alloc &allocator, size_type extra)
        {
            const size_type requested = this->length + extra;
            _Rep *copy = _Rep::_S_create(requested, this->capacity, allocator);
            if (this->length)
                _M_copy(copy->_M_refdata(), _M_refdata(), this->length);
            copy->_M_set_length_and_sharable(this->length);
            return copy->_M_refdata();
        }
    };

public:
    static const size_type npos = static_cast<size_type>(-1);

    basic_string() : text(_Rep::_S_empty_rep()._M_refdata()) {}
    ~basic_string() { _M_rep()->_M_dispose(this->get_allocator()); }

    size_type size() const { return _M_rep()->length; }
    size_type max_size() const { return _Rep::_S_max_size; }
    size_type capacity() const { return _M_rep()->capacity; }
    void reserve(size_type size)
    {
        if (size != this->capacity() || _M_rep()->_M_is_shared()) {
            if (size < this->size())
                size = this->size();
            Char *copy;
            const Alloc allocator = get_allocator();
            copy = _M_rep()->_M_clone(allocator, size - this->size());
            _M_rep()->_M_dispose(allocator);
            _M_data(copy);
        }
    }
    basic_string &operator+=(const basic_string &other) { return this->append(other); }
    basic_string &operator+=(const Char *other) { return this->append(other); }
    basic_string &append(const basic_string &other)
    {
        const size_type count = other.size();
        if (count) {
            const size_type length = count + this->size();
            if (length > this->capacity() || _M_rep()->_M_is_shared())
                this->reserve(length);
            _M_copy(_M_data() + this->size(), other._M_data(), count);
            _M_rep()->_M_set_length_and_sharable(length);
        }
        return *this;
    }
    basic_string &append(const Char *other) { return this->append(other, strlen(other)); }
    basic_string &append(const Char *other, size_type count)
    {
        if (count) {
            checkLength(this->max_size() - this->size(), count, "basic_string::append");
            const size_type length = count + this->size();
            if (length > this->capacity() || _M_rep()->_M_is_shared()) {
                if (isDisjunct(other, _M_data(), this->size()))
                    this->reserve(length);
                else {
                    const size_type offset = other - _M_data();
                    this->reserve(length);
                    other = _M_data() + offset;
                }
            }
            _M_copy(_M_data() + this->size(), other, count);
            _M_rep()->_M_set_length_and_sharable(length);
        }
        return *this;
    }
    basic_string &erase(size_type position = 0, size_type count = npos)
    {
        _M_mutate(position, _M_limit(position, count), size_type(0));
        return *this;
    }
    void clear() { _M_mutate(0, this->size(), 0); }
    const Char *c_str() const { return _M_data(); }
    Alloc get_allocator() const { return Alloc(); }

private:
    Char *_M_data() const { return text; }
    Char *_M_data(Char *value) { return text = value; }
    _Rep *_M_rep() const { return &((reinterpret_cast<_Rep *>(_M_data()))[-1]); }
    size_type _M_limit(size_type position, size_type count) const
    {
        const bool fits = count < this->size() - position;
        return fits ? count : this->size() - position;
    }
    static void _M_copy(Char *destination, const Char *source, size_type count)
    {
        if (count == 1)
            Traits::assign(*destination, *source);
        else
            Traits::copy(destination, source, count);
    }
    void _M_mutate(size_type position, size_type removed, size_type added);

    Char *text;
};

class locale {
public:
    locale(const locale &other) throw();
    ~locale() throw();

private:
    void *implementation;
};

class ctype_base {
public:
    typedef char mask;
    static const mask space = 1 << 3;
};

template <typename Char>
class ctype : public ctype_base {
public:
    bool is(mask kind, Char character) const { return table[static_cast<unsigned char>(character)] & kind; }

private:
    unsigned char unknown_00[24];
    const mask *table;
};

template <typename Facet>
const Facet &use_facet(const locale &source);

template <typename Char, typename Traits = char_traits<Char> >
class basic_streambuf {
public:
    virtual ~basic_streambuf();
    int sgetc()
    {
        int result;
        if (__builtin_expect(this->current < this->last, true))
            result = Traits::to_int_type(*this->current);
        else
            result = this->underflow();
        return result;
    }
    int sbumpc()
    {
        int result;
        if (__builtin_expect(this->current < this->last, true)) {
            result = Traits::to_int_type(*this->current);
            this->current += 1;
        } else
            result = this->uflow();
        return result;
    }
    int snextc()
    {
        int result = Traits::eof();
        if (__builtin_expect(!Traits::eq_int_type(this->sbumpc(), result), true))
            result = this->sgetc();
        return result;
    }

protected:
    virtual void imbue(const locale &source);
    virtual basic_streambuf *setbuf(char *buffer, int size);
    virtual int seekoff(int offset, int direction, int mode);
    virtual int seekpos(int position, int mode);
    virtual int sync();
    virtual int showmanyc();
    virtual int xsgetn(char *buffer, int size);
    virtual int underflow();
    virtual int uflow();

private:
    char *first;
    char *current;
    char *last;
};

extern template class basic_streambuf<char>;
typedef basic_streambuf<char> streambuf;

enum _Ios_Iostate { goodbit = 0, badbit = 1, eofbit = 2, failbit = 4 };
inline _Ios_Iostate operator|(_Ios_Iostate a, _Ios_Iostate b) { return _Ios_Iostate(int(a) | int(b)); }
inline _Ios_Iostate &operator|=(_Ios_Iostate &a, _Ios_Iostate b) { return a = a | b; }

class ios {
public:
    virtual ~ios();
    void clear(_Ios_Iostate state = goodbit);
    void setstate(_Ios_Iostate state) { this->clear(this->rdstate() | state); }
    _Ios_Iostate rdstate() const { return state; }
    bool fail() const { return (this->rdstate() & (badbit | failbit)) != 0; }
    operator void *() const { return this->fail() ? 0 : const_cast<ios *>(this); }
    int width() const { return field_width; }
    int width(int value)
    {
        int old = field_width;
        field_width = value;
        return old;
    }
    locale getloc() const { return location; }
    streambuf *rdbuf() const { return buffer; }

private:
    int precision;
    int field_width;
    int flags;
    int exceptions;
    _Ios_Iostate state;
    int unknown_18[21];
    locale location; // +0x6c
    void *tie;
    char fill;
    bool fill_set;
    streambuf *buffer; // +0x78
    void *facets[3];
};

template <typename Char, typename Traits = char_traits<Char> >
class basic_istream : virtual public ios {
public:
    class sentry {
    public:
        explicit sentry(basic_istream &stream, bool no_skip = false);
        operator bool() const { return ok; }

    private:
        bool ok;
    };
    virtual ~basic_istream();

private:
    int count;
};

typedef basic_istream<char> istream;

class ostream : virtual public ios {
public:
    virtual ~ostream();
    ostream &operator<<(int value);
};

ostream &operator<<(ostream &stream, const char *text);

class iostream : public istream, public ostream {
public:
    virtual ~iostream();
};

class stringstream : public iostream {
public:
    stringstream();
    virtual ~stringstream();

private:
    int buffer[10];
};

template <typename Char, typename Traits, typename Alloc>
__attribute__((used)) inline basic_istream<Char, Traits> &operator>>(basic_istream<Char, Traits> &in, basic_string<Char, Traits, Alloc> &word)
{
    typedef __SIZE_TYPE__ size_type;

    size_type extracted = 0;
    _Ios_Iostate error = goodbit;
    typename basic_istream<Char, Traits>::sentry ready(in, false);
    if (ready) {
        word.erase();
        char buffer[128];
        size_type length = 0;
        const int width = in.width();
        const size_type limit = width > 0 ? static_cast<size_type>(width) : word.max_size();
        const ctype<char> &types = use_facet<ctype<char> >(in.getloc());
        const int eof = Traits::eof();
        int character = in.rdbuf()->sgetc();

        while (extracted < limit && !Traits::eq_int_type(character, eof) &&
               !types.is(ctype_base::space, Traits::to_char_type(character))) {
            if (length == sizeof(buffer) / sizeof(char)) {
                word.append(buffer, sizeof(buffer) / sizeof(char));
                length = 0;
            }
            buffer[length++] = Traits::to_char_type(character);
            ++extracted;
            character = in.rdbuf()->snextc();
        }
        word.append(buffer, length);

        if (Traits::eq_int_type(character, eof))
            error |= eofbit;
        in.width(0);
    }
    if (!extracted)
        error |= failbit;
    if (error)
        in.setstate(error);
    return in;
}

}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

extern template std::istream &std::operator>>(std::istream &, GameString &);

template GameString &GameString::append(const GameString &);
template GameString &GameString::append(const char *, __SIZE_TYPE__);
template void GameString::reserve(__SIZE_TYPE__);
template GameString &GameString::operator+=(const char *);
template char *GameString::_Rep::_M_clone(const GameAllocator<char> &, __SIZE_TYPE__);
template void GameString::_Rep::_M_dispose(const GameAllocator<char> &);
template void GameString::_M_copy(char *, const char *, __SIZE_TYPE__);

namespace gameswf {

void free_internal(void *pointer, unsigned int size);

class ASValue;

// Partial layout of a 20-byte string that keeps short text inline.
class StringI {
public:
    StringI(const char *text);
    ~StringI()
    {
        if (isOnHeap())
            free_internal(value.heap.text, value.heap.capacity);
    }

private:
    bool isOnHeap() const { return value.local.length == -1; }

    union {
        struct {
            signed char length;
            char text[15];
        } local;
        struct {
            signed char length;
            int size;
            unsigned int capacity;
            char *text;
        } heap;
    } value;
    int hash;
};

class ASObject {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void unknown_10();
    virtual void unknown_14();
    virtual void unknown_18();
    virtual bool setMember(const StringI &name, const ASValue &value);
};

// Partial layout of a 12-byte script value.
class ASValue {
public:
    ASValue(double number) : type(NUMBER), flags(0) { setNumber(number); }
    ASValue(const char *text) : type(UNDEFINED), flags(0) { setString(text); }
    ~ASValue() { dropRefs(); }
    void setString(const char *text);
    void setNumber(double number) { __builtin_memcpy(value.number, &number, sizeof(number)); } // Name inferred.
    void dropRefs();
    ASObject *toObject() const { return type == OBJECT ? value.object : 0; }

private:
    enum Type { UNDEFINED = 0, NUMBER = 2, OBJECT = 5 };

    signed char type;
    unsigned char flags;
    union {
        ASObject *object;
        int number[2]; // An unaligned double.
    } value;
};

struct ArgumentStack {
    ASValue *values;
};

struct FunctionCall {
    const ASValue &arg(int index) const { return stack->values[first_argument - index]; }

    ASValue *result;
    void *unknown_04;
    void *unknown_08;
    ArgumentStack *stack;
    int argument_count;
    int first_argument;
};

}

namespace glot {
class TrackingManager {
public:
    static TrackingManager *GetInstance();
};
}

void TrackEvent(glot::TrackingManager *manager, int event, int value); // Unnamed in retail.

class Player {
public:
    int getNewLevelProgress();
    int getOldLevelProgress() const;
    void setOldLevelProgress(int progress);
    int getReputation();

    static Player *s_player;

    unsigned char unknown_000[1660];
    int level;         // +0x67c
    int previousLevel; // +0x680
    int fakeLevel;     // +0x684, name inferred
};

class AchievementManager {
public:
    class Stat {
    public:
        int getValue();
    };

    static AchievementManager *getInstance()
    {
        static AchievementManager s_achievementManager;
        return &s_achievementManager;
    }
    Stat *getConstStatFromID(int id);

private:
    int unknown_00;
};

// The counters of the missions are kept encoded. The names of the members are inferred.
class Mission {
public:
    void decode();
    int getMissionsDone()
    {
        decode();
        return missionsDone;
    }
    int getMissionCount() const { return missionCount; }
    int getJobsDone()
    {
        decode();
        return jobsDone;
    }
    int getJobCount() const { return jobCount; }

private:
    unsigned char unknown_00[44];
    int missionsDone; // +0x2c
    int unknown_30;
    int jobsDone; // +0x34
    unsigned char unknown_38[68];
    int missionCount; // +0x7c
    int jobCount;     // +0x80
};

class Race {
public:
    int getRacesDone()
    {
        decode();
        return racesDone;
    }
    int getRaceCount() const { return raceCount; }

private:
    void decode()
    {
        const int value = encoded / key;
        if (value != racesDone)
            racesDone = value;
    }

    unsigned char unknown_00[36];
    int raceCount; // +0x24
    int racesDone; // +0x28
    int key;
    int encoded;
};

class StoryManager {
public:
    static StoryManager *getInstance();
    int getReputation(int level) const;
    Mission *getMission() const { return mission; }
    Race *getRace() const { return race; }

private:
    int flags;
    Mission *mission;
    Race *race;
};

// Gives the pause menu the progress of the story and of the respect level.
void NativeGetProgressInfo(const gameswf::FunctionCall &call)
{
    gameswf::ASObject *result = call.arg(0).toObject();
    Mission *mission = StoryManager::getInstance()->getMission();
    TrackEvent(glot::TrackingManager::GetInstance(), 9160, Player::s_player->level + 1);

    const int overall = AchievementManager::getInstance()->getConstStatFromID(0)->getValue();
    result->setMember("overallProgress", gameswf::ASValue(static_cast<double>(overall)));

    // Each text is taken apart into its words, which are joined again with spaces.
    std::stringstream stream;
    stream << mission->getMissionsDone() << "/" << mission->getMissionCount();
    GameString text;
    GameString word;
    while (stream >> word) {
        text += word;
        text += " ";
    }
    result->setMember("missionProgress", gameswf::ASValue(text.c_str()));

    stream.clear();
    text.clear();
    word.clear();
    stream << mission->getJobsDone() << "/" << mission->getJobCount();
    while (stream >> word) {
        text += word;
        text += " ";
    }
    result->setMember("jobsProgress", gameswf::ASValue(text.c_str()));

    stream.clear();
    text.clear();
    word.clear();
    stream << StoryManager::getInstance()->getRace()->getRacesDone() << "/"
           << StoryManager::getInstance()->getRace()->getRaceCount();
    while (stream >> word) {
        text += word;
        text += " ";
    }
    result->setMember("racesProgress", gameswf::ASValue(text.c_str()));

    result->setMember("new_respectLevel", gameswf::ASValue(static_cast<double>(Player::s_player->level + 1)));
    if (Player::s_player->level == -1)
        result->setMember("fakeLevel", gameswf::ASValue(static_cast<double>(Player::s_player->fakeLevel + 1)));
    else
        result->setMember("fakeLevel", gameswf::ASValue(-1.0));
    result->setMember("old_respectLevel", gameswf::ASValue(static_cast<double>(Player::s_player->previousLevel + 1)));
    const int newProgress = Player::s_player->getNewLevelProgress();
    result->setMember("new_respectLevelPercent", gameswf::ASValue(static_cast<double>(newProgress)));
    const int oldProgress = Player::s_player->getOldLevelProgress();
    result->setMember("old_respectLevelPercent", gameswf::ASValue(static_cast<double>(oldProgress)));
    Player::s_player->setOldLevelProgress(newProgress);
    Player::s_player->previousLevel = Player::s_player->level;
    result->setMember("respectUnitTotal",
                      gameswf::ASValue(static_cast<double>(Player::s_player->getReputation())));
    result->setMember("respectUnitToNextLevel",
                      gameswf::ASValue(static_cast<double>(
                          StoryManager::getInstance()->getReputation(Player::s_player->level + 1))));
}
