// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector --param large-unit-insns=0 --param inline-unit-growth=20
#include <stddef.h>

// Partial declarations; the layouts hold only what is used here. The members called unknown_ have no known meaning.

void *CustomAlloc(size_t size, const char *file, int line, int category);
void CustomFree(void *memory, int unknown);
void operator delete(void *memory) throw();

inline void *operator new(size_t size, const char *file, int line, int category)
{
    return CustomAlloc(size, file, line, category);
}

namespace __gnu_cxx {
int __exchange_and_add(volatile int *value, int change);

inline int __gthread_active_p()
{
    return 1;
}

inline int __exchange_and_add_single(int *value, int change)
{
    int result = *value;
    *value += change;
    return result;
}

inline int __exchange_and_add_dispatch(int *value, int change)
{
    if (__gthread_active_p())
        return __exchange_and_add(value, change);
    else
        return __exchange_and_add_single(value, change);
}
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

// Partial copy-on-write string: only the parts that are used here.
template <typename Char, typename Traits, typename Alloc>
class basic_string {
    struct _Rep {
        size_t length;
        size_t capacity;
        int references;

        static size_t _S_empty_rep_storage[];
        static _Rep &empty() { return *reinterpret_cast<_Rep *>(&_S_empty_rep_storage); }
        void _M_destroy(const Alloc &allocator) throw();
        void _M_dispose(const Alloc &allocator)
        {
            if (__builtin_expect(this != &empty(), false))
                if (__gnu_cxx::__exchange_and_add_dispatch(&references, -1) <= 0)
                    _M_destroy(allocator);
        }
    };

public:
    basic_string(const Char *text, const Alloc &allocator = Alloc());
    ~basic_string() { (reinterpret_cast<_Rep *>(data) - 1)->_M_dispose(Alloc()); }
    basic_string &operator=(const basic_string &other);
    size_t size() const { return (reinterpret_cast<_Rep *>(data) - 1)->length; }
    const Char *c_str() const { return data; }

private:
    Char *data;
};

typedef basic_string<char, char_traits<char>, allocator<char> > string;

class ostream {
public:
    ostream &operator<<(int value);

private:
    int unknown_00;
};

ostream &operator<<(ostream &stream, const char *text);
ostream &__ostream_insert(ostream &stream, const char *text, int length);

inline ostream &operator<<(ostream &stream, const string &text)
{
    return __ostream_insert(stream, text.c_str(), text.size());
}

class stringbuf {
public:
    string str() const;

private:
    int unknown_00[10];
};

class stringstream {
public:
    stringstream();
    ~stringstream();
    ostream &output() { return stream; }
    string str() const { return buffer.str(); }

private:
    int unknown_00[2];
    ostream stream;
    stringbuf buffer;
    int unknown_34[34];
};

}

extern template class std::basic_string<char, std::char_traits<char>, std::allocator<char> >;
template <typename T>
class GameAllocator : public std::allocator<T> {
};

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

namespace std {
template <>
inline void GameString::_Rep::_M_destroy(const GameAllocator<char> &) throw()
{
    CustomFree(this, 0);
}
}

namespace gameswf {

class ASValue {
public:
    ASValue(const char *text) : type(0), flags(0) { setString(text); }
    ~ASValue() { dropRefs(); }
    void setString(const char *text);
    void dropRefs();

private:
    signed char type;
    signed char flags;
    int words[2];
};

class CharacterHandle {
public:
    ~CharacterHandle();
    void invokeMethod(const char *name, const ASValue *arguments, int count);

private:
    char unknown_00[36];
};

class RenderFX {
public:
    CharacterHandle getRootHandle() const;
};

}

class MenuFlash : public gameswf::RenderFX {
public:
    MenuFlash(const char *name, const char *file);

private:
    unsigned char unknown_00[280];
};

void RescaleForIPhone5(std::string file, MenuFlash *flash);
extern bool gIsIPhone5;

class StringManager {
public:
    const char *getString(int id) const;
};

class Application {
public:
    static Application *s_application;

    unsigned char unknown_00[97000];
    StringManager *strings;
};

class JumpParentMarker {
public:
    static int s_running;
};

class Player {
public:
    virtual void slot_00();
    virtual void slot_04();
    virtual void slot_08();
    virtual void slot_0c();
    virtual void slot_10();
    virtual void slot_14();
    virtual void slot_18();
    virtual void slot_1c();
    virtual void slot_20();
    virtual void slot_24();
    virtual void slot_28();
    virtual void slot_2c();
    virtual void slot_30();
    virtual void slot_34();
    virtual void slot_38();
    virtual void slot_3c();
    virtual void slot_40();
    virtual void slot_44();
    virtual void slot_48();
    virtual void slot_4c();
    virtual void slot_50();
    virtual void slot_54();
    virtual void slot_58();
    virtual void slot_5c();
    virtual void slot_60();
    virtual void slot_64();
    virtual void slot_68();
    virtual void slot_6c();
    virtual void slot_70();
    virtual void slot_74();
    virtual void slot_78();
    virtual void slot_7c();
    virtual void slot_80();
    virtual void slot_84();
    virtual void slot_88();
    virtual void slot_8c();
    virtual void slot_90();
    virtual void slot_94();
    virtual void slot_98();
    virtual void slot_9c();
    virtual void slot_a0();
    virtual void slot_a4();
    virtual void slot_a8();
    virtual void slot_ac();
    virtual void slot_b0();
    virtual void slot_b4();
    virtual void slot_b8();
    virtual void slot_bc();
    virtual void slot_c0();
    virtual void slot_c4();

    static Player *s_player;
};

class TouchScreenBase {
public:
    void clear();

    static TouchScreenBase *s_touchScreenBase;
};

class CHudManager {
public:
    static CHudManager *getInstance();
    void show();
    void hide();
    void activateScreen();
    void deactivateScreen();
    void lock();
    void unlock();
};

// Owns a Flash movie that is drawn over the game.
class SpecialFlashLayout {
public:
    SpecialFlashLayout(MenuFlash *flash) : flash(flash), ownsFlash(true) {}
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

// Shows the dialogue of a cut scene.
class CinematicLayout : public SpecialFlashLayout {
public:
    CinematicLayout();
    virtual ~CinematicLayout();
    virtual void Update(int elapsed);
    virtual void Render();
    void SetShowSkipButton(bool value);
    bool GetShowSkipButton();
    void RemoveSkipButton();
    void setName(int textId);
    void setDialog(int textId);

private:
    bool showSkipButton;
};

CinematicLayout::~CinematicLayout()
{
    CHudManager::getInstance()->show();
    CHudManager::getInstance()->activateScreen();
    CHudManager::getInstance()->unlock();
}

void CinematicLayout::SetShowSkipButton(bool value)
{
    showSkipButton = value;
}

bool CinematicLayout::GetShowSkipButton()
{
    return showSkipButton;
}

void CinematicLayout::Update(int elapsed)
{
    SpecialFlashLayout::Update(elapsed);
}

void CinematicLayout::Render()
{
    SpecialFlashLayout::Render();
}

void CinematicLayout::setName(int textId)
{
    if (flash) {
        GameString text(textId != -1 ? Application::s_application->strings->getString(textId) : "");
        gameswf::ASValue argument(text.c_str());
        flash->getRootHandle().invokeMethod("setTextName", &argument, 1);
    }
}

void CinematicLayout::setDialog(int textId)
{
    if (flash) {
        std::string text(textId != -1 ? Application::s_application->strings->getString(textId) : "");
        std::stringstream stream;
        stream.output() << "<font size=\"" << 20 << "\">" << text << "</font>";
        text = stream.str();
        gameswf::ASValue argument(text.c_str());
        flash->getRootHandle().invokeMethod("setTextDialogue", &argument, 1);
    }
}

void CinematicLayout::RemoveSkipButton()
{
    SetShowSkipButton(false);
}
