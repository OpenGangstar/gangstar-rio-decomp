// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
void CustomFree(void *memory, int category);

namespace __gnu_cxx {
int __exchange_and_add(volatile int *value, int amount);
}

namespace std {
template <typename T>
class allocator {
public:
    allocator() {}
    ~allocator() {}
};

template <typename T>
struct char_traits;

// Only the parts of the reference-counted libstdc++ string that this file uses.
template <typename Char, typename Traits, typename Alloc>
class basic_string {
    struct _Rep {
        static _Rep &emptyRep()
        {
            void *storage = reinterpret_cast<void *>(&_S_empty_rep_storage);
            return *reinterpret_cast<_Rep *>(storage);
        }

        void dispose(const Alloc &allocator)
        {
            // The library compares the pointers. Compared as integers, the operands of the second destructor in
            // inAppShopDisplayedMessage have the order of retail.
            if (__builtin_expect(reinterpret_cast<unsigned int>(this) != reinterpret_cast<unsigned int>(&emptyRep()),
                                 false))
                if (__gnu_cxx::__exchange_and_add(&references, -1) <= 0)
                    allocator.deallocate(reinterpret_cast<char *>(this), 0);
        }

        static unsigned int _S_empty_rep_storage[];
        unsigned int length;
        unsigned int capacity;
        int references;
    };

public:
    basic_string(const Char *text, const Alloc &allocator = Alloc());
    ~basic_string() { (reinterpret_cast<_Rep *>(data) - 1)->dispose(Alloc()); }
    const Char *c_str() const { return data; }

private:
    Char *data;
};
}

template <typename T>
class GameAllocator : public std::allocator<T> {
public:
    void deallocate(char *memory, unsigned int) const { CustomFree(memory, 0); }
};

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

namespace gameswf {

class ASValue {
public:
    ASValue() : type(UNDEFINED), flags(0) {}
    ASValue(const char *text) : type(UNDEFINED), flags(0) { setString(text); }
    ~ASValue() { dropRefs(); }
    ASValue &operator=(const ASValue &other);
    void setString(const char *text);
    void dropRefs();

private:
    enum Type { UNDEFINED = 0 };

    unsigned char type;
    unsigned char flags;
    union {
        bool boolean;
        int number[2]; // An unaligned double.
        void *object;
    } data;
};

class CharacterHandle {
public:
    ~CharacterHandle();
    int invokeMethod(const char *name, const ASValue *arguments, int count);

private:
    unsigned char unknown_00[36];
};

class RenderFX {
public:
    CharacterHandle getRootHandle() const;
};

}

class MenuFlash : public gameswf::RenderFX {
};

class StringManager {
public:
    const char *getString(int id) const;
};

class Application {
public:
    static Application *s_application;

    unsigned char unknown_00000[0x17ae8];
    StringManager *stringManager;
};


class MenuMgr {
public:
    static MenuMgr *getInstance();
    MenuFlash *GetShopsFlash();
};

class SpecialFlashLayout {
public:
    SpecialFlashLayout(MenuFlash *flash, bool ownsFlash) : flash(flash), ownsFlash(ownsFlash) {}
    virtual ~SpecialFlashLayout()
    {
        if (ownsFlash)
            Release();
    }
    virtual void Update(int elapsed);
    virtual void Render();
    void Release();

protected:
    MenuFlash *flash;
    bool ownsFlash;
};

class RespectShopLayout : public SpecialFlashLayout {
public:
    RespectShopLayout();
    virtual ~RespectShopLayout();
    virtual void Update(int elapsed);
    virtual void Render();
    void inAppShopDisplayedMessage(int titleId, int messageId);
};

RespectShopLayout::RespectShopLayout()
    : SpecialFlashLayout(MenuMgr::getInstance()->GetShopsFlash(), false)
{
}

RespectShopLayout::~RespectShopLayout()
{
}

void RespectShopLayout::Update(int elapsed)
{
    flash = MenuMgr::getInstance()->GetShopsFlash();
    SpecialFlashLayout::Update(elapsed);
}

void RespectShopLayout::Render()
{
    SpecialFlashLayout::Render();
}

void RespectShopLayout::inAppShopDisplayedMessage(int titleId, int messageId)
{
    gameswf::ASValue arguments[2];
    GameString title(titleId != -1 ? Application::s_application->stringManager->getString(titleId) : "");
    arguments[0] = title.c_str();
    GameString message(messageId != -1 ? Application::s_application->stringManager->getString(messageId) : "");
    arguments[1] = message.c_str();
    flash->getRootHandle().invokeMethod("menuIAPShowMessage", arguments, 2);
}
