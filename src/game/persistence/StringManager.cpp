// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
// Partly adapted from gangstar-mv-decomp src/game/persistence/StringManager.cpp; the
// layout and most bodies follow the Rio bytes.
extern "C" {
void *memcpy(void *destination, const void *source, unsigned int size);
void *memmove(void *destination, const void *source, unsigned int size);
int memcmp(const void *left, const void *right, unsigned int size);
unsigned int strlen(const char *text);
void *memset(void *destination, int value, unsigned int size);
char *strcat(char *destination, const char *source);
char *strncat(char *destination, const char *source, unsigned int count);
char *strcpy(char *destination, const char *source);
char *strchr(const char *text, int character);
char *strstr(const char *text, const char *pattern);
}

void *CustomAlloc(unsigned int size);
void CustomFree(void *memory, int pool);
void operator delete(void *) throw();
inline void *operator new(unsigned int, void *place) { return place; }

// Unnamed in the retail symbol table: atomic operations of the C++ library. The
// first returns the old value.
extern int exchangeAndAdd(volatile int *value, int amount);
extern void atomicAdd(volatile int *value, int amount);
// Also unnamed: reports a string that would be too long.
extern void throwLengthError(const char *message) __attribute__((noreturn));

template <class T> class GameAllocator {
public:
    T *allocate(unsigned int count) { return static_cast<T *>(CustomAlloc(count * sizeof(T))); }
    void deallocate(T *memory, unsigned int) { CustomFree(memory, 0); }
};

template <class C> struct ci_traits;

namespace std {
template <class T> class allocator {
public:
    void deallocate(T *memory, unsigned int) { operator delete(memory); }
};

template <class C> struct char_traits {
    static unsigned int length(const C *text) { return strlen(text); }
    static int compare(const C *left, const C *right, unsigned int count) { return memcmp(left, right, count); }
};

template <class T> inline const T &min(const T &a, const T &b) { return b < a ? b : a; }

// The parts of the libstdc++ copy-on-write string that are used here. The names
// with a leading underscore are fixed by retail symbols.
template <class C, class Traits, class Allocator>
class basic_string {
public:
    basic_string() : data(_Rep::_S_empty_rep().characters()) {}
    basic_string(const basic_string &other) : data(other.rep()->_M_grab(Allocator(), Allocator())) {}
    ~basic_string() { rep()->_M_dispose(Allocator()); }

    basic_string &operator=(const basic_string &other) { return assign(other); }
    basic_string &operator=(const C *text) { return assign(text, strlen(text)); }

    basic_string &assign(const basic_string &other)
    {
        if (rep() != other.rep()) {
            const Allocator allocator = Allocator();
            C *copy = other.rep()->_M_grab(allocator, Allocator());
            rep()->_M_dispose(allocator);
            data = copy;
        }
        return *this;
    }

    basic_string &assign(const C *text, unsigned int count)
    {
        if (count > 0x3ffffffcu)
            throwLengthError("basic_string::assign");
        if (text < data || data + size() < text || rep()->references > 0) {
            replaceRange(0, size(), count);
            if (count)
                _M_copy(data, text, count);
            return *this;
        }
        const unsigned int position = text - data;
        if (position >= count)
            _M_copy(data, text, count);
        else if (position)
            _M_move(data, text, count);
        rep()->setLength(count);
        return *this;
    }

    void clear() { replaceRange(0, size(), 0); }

    const C *c_str() const { return data; }
    unsigned int size() const { return rep()->length; }
    unsigned int capacity() const { return rep()->capacity; }
    bool empty() const { return size() == 0; }

    // Retail calls this function where the game compares directly and has the same
    // steps inline in operator==.
    int compare(const C *text) const __attribute__((noinline));

    bool equals(const C *text) const
    {
        const unsigned int ownSize = size();
        const unsigned int otherSize = Traits::length(text);
        const int result = Traits::compare(data, text, min(ownSize, otherSize));
        return result == 0 && ownSize == otherSize;
    }

private:
    // The difference of two sizes, limited to the range of int.
    static int compareSizes(unsigned int left, unsigned int right)
    {
        const int difference = int(left - right);
        if (difference > 0x7fffffff)
            return 0x7fffffff;
        else if (difference < int(0x80000000))
            return int(0x80000000);
        else
            return int(difference);
    }

    struct _Rep {
        unsigned int length;
        unsigned int capacity;
        int references;

        static unsigned int _S_empty_rep_storage[];
        static _Rep &_S_empty_rep() { return *reinterpret_cast<_Rep *>(&_S_empty_rep_storage); }
        static _Rep *_S_create(unsigned int capacity, unsigned int oldCapacity, const Allocator &allocator);

        C *characters() { return reinterpret_cast<C *>(this + 1); }

        void setLength(unsigned int count)
        {
            references = 0;
            length = count;
            characters()[count] = C();
        }

        C *_M_grab(const Allocator &allocator, const Allocator &other);

        C *share()
        {
            if (__builtin_expect(this != &_S_empty_rep(), false))
                atomicAdd(&references, 1);
            return characters();
        }

        C *_M_clone(const Allocator &allocator, unsigned int extra = 0)
        {
            _Rep *copy = _S_create(length + extra, capacity, allocator);
            if (length)
                _M_copy(copy->characters(), characters(), length);
            copy->setLength(length);
            return copy->characters();
        }

        void _M_dispose(const Allocator &allocator);
    };

    static void _M_copy(C *destination, const C *source, unsigned int count)
    {
        if (count == 1)
            *destination = *source;
        else
            memcpy(destination, source, count);
    }

    static void _M_move(C *destination, const C *source, unsigned int count)
    {
        if (count == 1)
            *destination = *source;
        else
            memmove(destination, source, count);
    }

    // Replaces a range by one of another length; the new characters are not set.
    void replaceRange(unsigned int position, unsigned int oldCount, unsigned int newCount)
    {
        const unsigned int oldSize = size();
        const unsigned int newSize = oldSize + newCount - oldCount;
        const unsigned int tail = oldSize - position - oldCount;
        if (newSize > capacity() || rep()->references > 0) {
            const Allocator allocator = Allocator();
            _Rep *copy = _Rep::_S_create(newSize, capacity(), allocator);
            if (position)
                _M_copy(copy->characters(), data, position);
            if (tail)
                _M_copy(copy->characters() + position + newCount, data + position + oldCount, tail);
            rep()->_M_dispose(allocator);
            data = copy->characters();
        } else if (tail && oldCount != newCount) {
            _M_move(data + position + newCount, data + position + oldCount, tail);
        }
        rep()->setLength(newSize);
    }

    _Rep *rep() const { return &reinterpret_cast<_Rep *>(data)[-1]; }

    C *data;
};

template <class C, class Traits, class Allocator>
C *basic_string<C, Traits, Allocator>::_Rep::_M_grab(const Allocator &allocator, const Allocator &)
{
    return references >= 0 ? share() : _M_clone(allocator);
}

template <class C, class Traits, class Allocator>
void basic_string<C, Traits, Allocator>::_Rep::_M_dispose(const Allocator &allocator)
{
    if (__builtin_expect(this != &_S_empty_rep(), false)) {
        if (exchangeAndAdd(&references, -1) <= 0)
            Allocator(allocator).deallocate(reinterpret_cast<C *>(this), 0);
    }
}

template <class C, class Traits, class Allocator>
inline bool operator==(const basic_string<C, Traits, Allocator> &left, const C *right)
{
    return left.equals(right);
}

// The storage of a vector, released after the elements are destroyed.
template <class T, class Allocator>
struct _Vector_base {
    _Vector_base() : first(0), last(0), capacityEnd(0) {}
    ~_Vector_base()
    {
        if (first)
            Allocator().deallocate(first, 0);
    }

    T *first;
    T *last;
    T *capacityEnd;
};

template <class T, class Allocator>
class vector : private _Vector_base<T, Allocator> {
    using _Vector_base<T, Allocator>::first;
    using _Vector_base<T, Allocator>::last;
    using _Vector_base<T, Allocator>::capacityEnd;

public:
    vector() {}
    vector(const vector &other)
    {
        const unsigned int count = other.size();
        first = count ? Allocator().allocate(count) : 0;
        last = first;
        capacityEnd = first + count;
        T *destination = first;
        for (const T *source = other.first; source != other.last; ++source, ++destination)
            ::new (static_cast<void *>(destination)) T(*source);
        last = destination;
    }
    ~vector()
    {
        destroy(first, last);
    }

    unsigned int size() const { return last - first; }
    T &operator[](unsigned int index) { return first[index]; }
    const T &operator[](unsigned int index) const { return first[index]; }

private:
    static void destroy(T *item, T *end)
    {
        for (; item != end; ++item)
            item->~T();
    }
};
}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;
typedef std::basic_string<char, ci_traits<char>, std::allocator<char> > CaseInsensitiveString;

template <class C, class Traits, class Allocator>
int std::basic_string<C, Traits, Allocator>::compare(const C *text) const
{
    const unsigned int ownSize = size();
    const unsigned int otherSize = Traits::length(text);
    const unsigned int shared = std::min(ownSize, otherSize);
    int result = Traits::compare(data, text, shared);
    if (!result)
        result = compareSizes(ownSize, otherSize);
    return result;
}

void strRev(char *text);
char *strchrs(char *text, const char *characters);
void removeAccent(char *text);

class Stream;

// Reads values from another stream in a chosen byte order.
class DataStream {
public:
    enum endian { ENDIAN_0 };
    DataStream(Stream &stream, endian order);
    virtual ~DataStream() {}
    int Read(void *buffer, int size);

private:
    Stream *stream;
    int unknown_08;
    int unknown_0c;
};

class ResStream {
public:
    ResStream(const char *path, int mode);
    virtual ~ResStream();

    operator Stream &() { return *reinterpret_cast<Stream *>(this); }

    bool isOpen; // +0x04
    char unknown_05[0x41b];
};

namespace glf {
template <int Size> int Sprintf_s(char (&buffer)[Size], const char *format, ...);

class App {
public:
    static App *GetInstance();
    bool isXperia() const;
};
}

class MenuMgr {
public:
    static char GetAutoLineFeed();
};

class Preferences {
public:
    Preferences();
    ~Preferences();
    static const char *GetDefaultFilename();
    bool Exist(const char *path);

private:
    int unknown_00[2];
};

class StringManager;

class Application {
public:
    static Application *GetInstance() { return s_application; }
    StringManager *getStringManager() const { return stringManager; }

private:
    static Application *s_application;

    char unknown_00000[0x17ae8];
    StringManager *stringManager; // +0x17ae8
};

namespace std {
// Retail keeps this destructor out of line.
template <> vector<GameString, GameAllocator<GameString> >::~vector();
}

class StringManager {
public:
    struct String {
        String &operator=(const String &other)
        {
            name = other.name;
            text = other.text;
            return *this;
        }

        GameString name;
        CaseInsensitiveString text;
    };

    struct Sheet {
        bool isLoaded;
        GameString name;
        std::vector<String, GameAllocator<String> > strings;
    };

    StringManager();
    virtual ~StringManager();

    void init();
    const char *getCurrentPackString() const;
    const char *getPackString(int pack) const;
    static int Str2Lang(const char *name);
    const char *getFontName() const;
    static bool isAsian(int language);
    static bool isRussian(int language);
    static bool isKorean(int language);
    static bool isJapanese(int language);
    static bool isChinese(int language);
    bool isAsian() const;
    bool isPackLoaded(unsigned int pack) const;
    bool isPackSheetLoaded(unsigned int pack, unsigned int sheet) const;
    int getNumberOfLoadedPack() const;
    const Sheet *getTableByName(const char *name) const;
    int getStringId(const char *table, const char *name) const;
    const char *getString(const char *path) const;
    const char *getString(const char *table, const char *name) const;
    const char *getString(int id) const;
    int loadPackSheet(unsigned int pack, unsigned int sheet);
    int loadPack(unsigned int pack);
    void unloadPack(unsigned int pack);
    void unloadPackSheet(unsigned int pack, unsigned int sheet);
    bool switchPack(unsigned int pack);
    static int GetLanguagePackId(const GameString &language, bool useCurrent);
    static bool haveToShowLanguageSelectionScreen();
    static void showLanguageSelectionScreen(bool show);
    const char *formatAmount(int amount, bool html, bool currency) const;
    static bool isURL(const char *text);
    static void formatURL(const char *text, char *output);

private:
    static bool m_showLanguageSelectionScreen;

    enum { PACK_COUNT = 10 };

    std::vector<GameString, GameAllocator<GameString> > packNames; // +0x04
    std::vector<Sheet, GameAllocator<Sheet> > sheets;              // +0x10
    int currentPack;                                               // +0x1c
};

const char *StringManager::getCurrentPackString() const
{
    return packNames[currentPack].c_str();
}

const char *StringManager::getPackString(int pack) const
{
    return packNames[pack].c_str();
}

StringManager::~StringManager()
{
    for (unsigned int pack = 0; pack < PACK_COUNT; ++pack)
        unloadPack(pack);
}

const char *StringManager::getFontName() const
{
    if (currentPack == 5)
        return "font_japanese.ttf";
    if (currentPack == 6)
        return "font_korean.ttf";
    if (currentPack == 7)
        return "font_chinese.ttf";
    if (currentPack == 9)
        return "font_russian.ttf";
    return "font_latin.ttf";
}

bool StringManager::isAsian(int language)
{
    return language >= 5 && language <= 7;
}

bool StringManager::isRussian(int language)
{
    return language == 9;
}

bool StringManager::isKorean(int language)
{
    return language == 6;
}

bool StringManager::isJapanese(int language)
{
    return language == 5;
}

bool StringManager::isChinese(int language)
{
    return language == 7;
}

bool StringManager::isAsian() const
{
    return isAsian(currentPack);
}

bool StringManager::isPackLoaded(unsigned int pack) const
{
    return currentPack == pack;
}

bool StringManager::isPackSheetLoaded(unsigned int, unsigned int sheet) const
{
    return sheets[sheet].isLoaded;
}

int StringManager::getNumberOfLoadedPack() const
{
    int count = 0;
    for (unsigned int pack = 0; pack < PACK_COUNT; ++pack)
        count += isPackLoaded(pack);
    return count;
}

const StringManager::Sheet *StringManager::getTableByName(const char *name) const
{
    for (unsigned int i = 0; i < sheets.size(); ++i) {
        if (sheets[i].name == name)
            return &sheets[i];
    }
    return 0;
}

// The argument has the form "table.name".
const char *StringManager::getString(const char *path) const
{
    char table[32] = {0};
    char name[32] = {0};
    const char *separator = strchr(path, '.');
    if (separator) {
        strncat(table, path, separator - path);
        strcat(name, separator + 1);
        return getString(getStringId(table, name));
    }
    return getString(-1);
}

const char *StringManager::getString(const char *table, const char *name) const
{
    return getString(getStringId(table, name));
}

int StringManager::loadPack(unsigned int pack)
{
    if (!isPackLoaded(pack)) {
        for (unsigned int sheet = 0; sheet < sheets.size(); ++sheet)
            loadPackSheet(pack, sheet);
        switchPack(pack);
    }
    return 0;
}

void StringManager::unloadPack(unsigned int pack)
{
    if (isPackLoaded(pack)) {
        for (unsigned int sheet = 0; sheet < sheets.size(); ++sheet)
            unloadPackSheet(pack, sheet);
    }
}

bool StringManager::switchPack(unsigned int pack)
{
    currentPack = pack;
    return true;
}

bool StringManager::haveToShowLanguageSelectionScreen()
{
    return m_showLanguageSelectionScreen;
}

void StringManager::showLanguageSelectionScreen(bool show)
{
    m_showLanguageSelectionScreen = show;
}

// The Xperia versions of some strings have their own identifiers.
const char *StringManager::getString(int id) const
{
    static const char *missing = "";
    if (glf::App::GetInstance()->isXperia()) {
        switch (id) {
        case 0x3105:
            id = 0x3255;
            break;
        case 0x3107:
            id = 0x3256;
            break;
        case 0x3109:
            id = 0x3257;
            break;
        case 0x310b:
            id = 0x3258;
            break;
        case 0x310d:
            id = 0x3259;
            break;
        case 0x310f:
            id = 0x325a;
            break;
        case 0x3111:
            id = 0x325b;
            break;
        case 0x3113:
            id = 0x325c;
            break;
        case 0x3115:
            id = 0x325d;
            break;
        case 0x3117:
            id = 0x325e;
            break;
        case 0x3119:
            id = 0x325f;
            break;
        case 0x311b:
            id = 0x3260;
            break;
        case 0x311d:
            id = 0x3261;
            break;
        case 0x311f:
            id = 0x3262;
            break;
        case 0x3121:
            id = 0x3263;
            break;
        case 0x3123:
            id = 0x3264;
            break;
        case 0x3125:
            id = 0x3265;
            break;
        case 0x3127:
            id = 0x3266;
            break;
        case 0x3129:
            id = 0x3267;
            break;
        case 0x312b:
            id = 0x3268;
            break;
        case 0x312d:
            id = 0x3269;
            break;
        case 0x312f:
            id = 0x326a;
            break;
        case 0x3131:
            id = 0x326b;
            break;
        case 0x3133:
            id = 0x326c;
            break;
        case 0x3135:
            id = 0x326d;
            break;
        case 0x3137:
            id = 0x326e;
            break;
        case 0x313b:
            id = 0x326f;
            break;
        case 0x313d:
            id = 0x3270;
            break;
        }
    }
    if (id < 0)
        return missing;
    const unsigned int sheet = (static_cast<unsigned int>(id) >> 12) & 15;
    const unsigned int index = id & 0xfff;
    if (!isPackSheetLoaded(currentPack, sheet))
        const_cast<StringManager *>(this)->loadPackSheet(currentPack, sheet);
    return sheets[sheet].strings[index].text.c_str();
}

// Writes the digits backwards, then reverses the buffer.
const char *StringManager::formatAmount(int amount, bool, bool currency) const
{
    static const char *nbsp = ";psbn&";
    static int nbspSize = strlen(nbsp);
    static char buffer[64];
    memset(buffer, 0, sizeof(buffer));
    char *output = buffer;
    if (!amount)
        *output++ = '0';
    else {
        int digits = 0;
        int remaining = amount;
        while (remaining) {
            const int quotient = remaining / 10;
            *output++ = remaining - quotient * 10 + '0';
            ++digits;
            if (digits == 3 && quotient) {
                *output++ = '.';
                digits = 0;
            }
            remaining = quotient;
        }
    }
    if (currency) {
        *output++ = '$';
        *output++ = 'R';
    }
    *output = 0;
    strRev(buffer);
    return buffer;
}

bool StringManager::isURL(const char *text)
{
    return strstr(text, "http://") != 0;
}

// Wraps the text in the link colour tag.
void StringManager::formatURL(const char *text, char *output)
{
    strcpy(output, "<font color=\"#2040FF\">");
    strcat(output, text);
    strcat(output, "</font>");
}
