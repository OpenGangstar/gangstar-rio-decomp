// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
// The unlock message of InGameTextLayout. It is the only method of the class that uses streams.
#include <stddef.h>

extern "C" size_t strlen(const char *text);
void CustomFree(void *pointer, int hint);
int exchangeAndAdd(volatile int *value, int amount); // Unnamed in retail.

template <typename T>
class GameAllocator {
};

namespace __gnu_cxx {

// The parts of the libstdc++ pointer iterator that this file uses.
template <typename Iterator, typename Container>
class __normal_iterator {
public:
    explicit __normal_iterator(const Iterator &iterator) : current(iterator) {}
    template <typename Other>
    __normal_iterator(const __normal_iterator<Other, Container> &other) : current(other.base()) {}
    __typeof__(*Iterator()) &operator*() const { return *current; }
    __normal_iterator &operator++()
    {
        ++current;
        return *this;
    }
    __normal_iterator operator++(int) { return __normal_iterator(current++); }
    __normal_iterator operator+(int count) const { return __normal_iterator(current + count); }
    const Iterator &base() const { return current; }

private:
    Iterator current;
};

template <typename Left, typename Right, typename Container>
inline bool operator==(const __normal_iterator<Left, Container> &left, const __normal_iterator<Right, Container> &right)
{
    return left.base() == right.base();
}

template <typename Left, typename Right, typename Container>
inline bool operator!=(const __normal_iterator<Left, Container> &left, const __normal_iterator<Right, Container> &right)
{
    return left.base() != right.base();
}

template <typename Left, typename Right, typename Container>
inline int operator-(const __normal_iterator<Left, Container> &left, const __normal_iterator<Right, Container> &right)
{
    return left.base() - right.base();
}

}

// The parts of the reference-counted libstdc++ string that this file uses.
namespace std {

template <typename T>
class allocator {
};

template <typename T>
struct char_traits;

template <typename Char, typename Traits, typename Alloc>
class basic_string {
    struct _Rep {
        static size_t _S_empty_rep_storage[];

        void dispose(const Alloc &)
        {
            // Retail compares the two addresses as integers.
            if (__builtin_expect(reinterpret_cast<size_t>(this) != reinterpret_cast<size_t>(&_S_empty_rep_storage), false)) {
                if (exchangeAndAdd(&references, -1) <= 0)
                    CustomFree(this, 0);
            }
        }

        size_t length;
        size_t capacity;
        int references;
    };

public:
    basic_string() : data(reinterpret_cast<Char *>(reinterpret_cast<_Rep *>(&_Rep::_S_empty_rep_storage) + 1)) {}
    basic_string(const Char *text, const Alloc &allocator = Alloc());
    ~basic_string() { rep()->dispose(Alloc()); }
    basic_string &operator=(const Char *text);
    basic_string &operator+=(const Char *text);
    const Char *c_str() const { return data; }
    bool empty() const { return rep()->length == 0; }

private:
    _Rep *rep() const { return reinterpret_cast<_Rep *>(data) - 1; }

    Char *data;
};

typedef basic_string<char, char_traits<char>, allocator<char> > string;

// The general string releases its storage out of line.
template <>
void string::_Rep::dispose(const allocator<char> &allocator);

}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

namespace std {

class ostream {
public:
    ostream &operator<<(int value);

private:
    int vtable;
};

class stringbuf {
public:
    string str() const;

private:
    int unknown_00[44];
};

// Offsets follow the retail call sites; the stream has no names in retail.
class stringstream {
public:
    stringstream();
    ~stringstream();
    ostream &output() { return output_stream; }
    string str() const { return buffer.str(); }

private:
    int unknown_00[2];
    ostream output_stream;
    stringbuf buffer;
};

ostream &__ostream_insert(ostream &stream, const char *text, int length);

inline ostream &operator<<(ostream &stream, const char *text)
{
    return __ostream_insert(stream, text, strlen(text));
}

// The parts of the libstdc++ vector that this file uses.
template <typename T, typename Alloc>
class vector {
public:
    typedef __gnu_cxx::__normal_iterator<T *, vector> iterator;
    typedef __gnu_cxx::__normal_iterator<const T *, vector> const_iterator;

    ~vector()
    {
        if (start)
            CustomFree(start, 0);
    }
    iterator begin() { return iterator(start); }
    iterator end() { return iterator(finish); }
    const_iterator begin() const { return const_iterator(start); }
    const_iterator end() const { return const_iterator(finish); }
    size_t size() const;

private:
    T *start;
    T *finish;
    T *end_of_storage;
};

}

namespace gameswf {

// Partial layout of a 12-byte script value.
class ASValue {
public:
    ASValue() : type(UNDEFINED), flags(0) {}
    ASValue(const char *text) : type(UNDEFINED), flags(0) { setString(text); }
    ASValue(double number) : type(NUMBER), flags(0) { setDouble(number); }
    ASValue(bool boolean) : type(BOOLEAN), flags(0) { value.boolean = boolean; }
    ~ASValue() { dropRefs(); }
    void dropRefs();
    void setString(const char *text);
    void setDouble(double number) { __builtin_memcpy(value.number, &number, sizeof number); }

private:
    enum Type { UNDEFINED = 0, BOOLEAN = 1, NUMBER = 2 };

    unsigned char type;
    unsigned char flags;
    union {
        bool boolean;
        int number[2]; // An unaligned double.
        void *object;
    } value;
};

// The size and the character buffer follow from the retail stack frame.
class Character;

class CharacterHandle {
public:
    CharacterHandle(Character *character);
    ~CharacterHandle();
    bool isVisible() const;
    void invokeMethod(const char *name, const ASValue *arguments, int count);

private:
    char unknown_00[36];
};

class PlayerContext;

void clearFonts(PlayerContext *context);
void clearGlyphTextureCaches(PlayerContext *context);

class RenderFX {
public:
    CharacterHandle getRootHandle() const;
    CharacterHandle find(const char *name, CharacterHandle parent);
};

}

class MenuFlash : public gameswf::RenderFX {
public:
    MenuFlash(const char *name, const char *file);

private:
    unsigned char unknown_000[280];
};

class StringManager {
public:
    const char *getString(int id) const;
};

class Application {
public:
    static Application *s_application;

    unsigned char unknown_00000[0x17ae8];
    StringManager *strings;
};

class MenuMgr {
public:
    static MenuMgr *getInstance();

    unsigned char unknown_00[0xe0];
    bool unknown_e0;
};

class StoryManager {
public:
    typedef std::vector<int, GameAllocator<int> > IntList;

    static StoryManager *getInstance();
    IntList GetShopItemUnlockedWithLevel(int level, bool unknown);
};

class SpecialFlashLayout {
public:
    SpecialFlashLayout(MenuFlash *flash_) : flash(flash_), owns_flash(true), paused(false) {}
    virtual ~SpecialFlashLayout()
    {
        if (owns_flash)
            Release();
    }
    virtual void Update(int elapsed);
    virtual void Render();
    void Release();

protected:
    MenuFlash *flash;
    bool owns_flash;
    bool paused;
};

class InGameTextLayout : public SpecialFlashLayout {
public:
    void setUnlockedItemInfo(int level, bool unknown, int title, int description);
};

// Shows the shop items that become available at a level. The movie gets their numbers as a comma-separated list.
void InGameTextLayout::setUnlockedItemInfo(int level, bool unknown, int title, int description)
{
    enum { ONE_ITEM_TITLE = 12870, SEVERAL_ITEMS_TITLE = 12871, DEFAULT_DESCRIPTION = 12872 };

    StoryManager::IntList items = StoryManager::getInstance()->GetShopItemUnlockedWithLevel(level, unknown);
    const StringManager *strings = Application::s_application->strings;
    if (title == -1)
        title = items.size() == 1 ? ONE_ITEM_TITLE : SEVERAL_ITEMS_TITLE;
    if (description == -1)
        description = DEFAULT_DESCRIPTION;
    GameString title_text(strings->getString(title));
    GameString description_text(strings->getString(description));

    StoryManager::IntList::iterator item = items.begin();
    std::stringstream numbers;
    numbers.output() << "";
    if (item != items.end()) {
        numbers.output() << *item;
        for (++item; item != items.end(); ++item) {
            numbers.output() << ",";
            numbers.output() << *item;
        }
        std::string list = numbers.str();
        gameswf::ASValue arguments[3] = { gameswf::ASValue(list.c_str()), gameswf::ASValue(title_text.c_str()),
            gameswf::ASValue(description_text.c_str()) };
        flash->getRootHandle().invokeMethod("showUnlockPopup", arguments, 3);
        MenuMgr::getInstance()->unknown_e0 = false;
    }
}
