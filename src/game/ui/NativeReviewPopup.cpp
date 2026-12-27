// FLAGS: -O3 -fno-strict-aliasing -fsigned-char

// Partial layouts; member names are inferred.
#include <stddef.h>

extern "C" size_t strlen(const char *text);

namespace std {

template <typename T>
class allocator {
public:
    allocator() {}
    ~allocator() {}
};

template <typename Char>
struct char_traits;

template <typename Char, typename Traits, typename Alloc>
class basic_string {
    struct _Rep {
        size_t length;
        size_t capacity;
        int references;

        void _M_dispose(const Alloc &allocator);
    };

public:
    basic_string(const Char *text, const Alloc &allocator = Alloc())
        : data(_S_construct(text, __builtin_expect(text != 0, 0) ? text + strlen(text) : text + npos, allocator))
    {
    }
    ~basic_string() { rep()->_M_dispose(Alloc()); }
    int compare(const Char *text) const;

    static const size_t npos = static_cast<size_t>(-1);

private:
    template <typename Iterator>
    static Char *_S_construct(Iterator first, Iterator last, const Alloc &allocator);
    _Rep *rep() const { return reinterpret_cast<_Rep *>(data) - 1; }

    Char *data;
};

template <typename Char, typename Traits, typename Alloc>
inline bool operator==(const basic_string<Char, Traits, Alloc> &left, const Char *right)
{
    return left.compare(right) == 0;
}

}

template <typename T>
class GameAllocator : public std::allocator<T> {
};

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

namespace gameswf {

class ASValue {
public:
    bool isString() const { return m_type == 3 || m_type == 4; }
    const char *toCStr() const;

private:
    unsigned char m_type;
    int unknown_04;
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

class Application {
public:
    static bool s_reviewPopup_launching;
    static bool s_reviewPopup_update;
    static int g_numLaunch;
};

class StoryManager {
public:
    static bool s_reviewPopup;
};

class MenuMgr {
public:
    enum ReviewAnswer {
        REVIEW_NO = 1,
        REVIEW_YES = 2,
        REVIEW_LATER = 3
    };

    static MenuMgr *getInstance();
    void setReviewAnswer(ReviewAnswer answer)
    {
        m_reviewAnswered = true;
        m_reviewAnswer = answer;
    }

private:
    unsigned char unknown_00[188];
    bool m_reviewAnswered;
    ReviewAnswer m_reviewAnswer;
};

class Preferences {
public:
    Preferences();
    ~Preferences();
    static const char *GetDefaultFilename();
    void SampleAndSave(const char *fileName);

private:
    int unknown_00[2];
};

class SaveGame {
public:
    SaveGame();
    ~SaveGame();
    static const char *GetDefaultFilename();
    void SampleAndSave(const char *fileName);

private:
    int unknown_00[2];
};

// Retail has this constructor as a separate function too. The instantiation makes GCC inline it
// late, after it has predicted the branches here, which decides the order of the blocks.
template std::basic_string<char, std::char_traits<char>, GameAllocator<char> >::basic_string(const char *, const GameAllocator<char> &);

void NativeReviewPopup(const gameswf::FunctionCall &call)
{
    const gameswf::ASValue &argument = call.arg(0);
    GameString answer(argument.isString() ? argument.toCStr() : 0);
    if (answer == "yes") {
        if (Application::s_reviewPopup_launching)
            Application::s_reviewPopup_update = true;
        else
            StoryManager::s_reviewPopup = true;
        MenuMgr::getInstance()->setReviewAnswer(MenuMgr::REVIEW_YES);
    } else if (answer == "no") {
        if (Application::s_reviewPopup_launching)
            Application::s_reviewPopup_update = true;
        else
            StoryManager::s_reviewPopup = true;
        MenuMgr::getInstance()->setReviewAnswer(MenuMgr::REVIEW_NO);
    } else if (answer == "later") {
        MenuMgr::getInstance()->setReviewAnswer(MenuMgr::REVIEW_LATER);
        if (Application::g_numLaunch <= 2)
            Application::g_numLaunch = 3;
    }
    if (Application::s_reviewPopup_launching) {
        Preferences preferences;
        preferences.SampleAndSave(Preferences::GetDefaultFilename());
        Application::s_reviewPopup_launching = false;
    } else {
        SaveGame saveGame;
        saveGame.SampleAndSave(SaveGame::GetDefaultFilename());
    }
}
