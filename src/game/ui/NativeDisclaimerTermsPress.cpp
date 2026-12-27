// FLAGS: -fno-strict-aliasing -fsigned-char
#include <stddef.h>
extern "C" int __android_log_print(int priority, const char *tag, const char *format, ...);

namespace gameswf {
struct FunctionCall;
}

// The parts of the reference-counted libstdc++ string that this file uses.
namespace std {

template <typename T>
class allocator {
public:
    allocator() {}
    allocator(const allocator &) {}
    ~allocator() {}
};

template <typename T>
struct char_traits;

template <typename Char, typename Traits, typename Alloc>
class basic_string {
    struct Rep {
        size_t length;
        size_t capacity;
        int references;

        void dispose(const Alloc &allocator);
    };

public:
    basic_string(const Char *text, const Alloc &allocator = Alloc());
    ~basic_string() { rep()->dispose(get_allocator()); }
    const Char *c_str() const { return data; }
    Alloc get_allocator() const { return Alloc(); }

private:
    Rep *rep() const { return reinterpret_cast<Rep *>(data) - 1; }

    Char *data;
};

typedef basic_string<char, char_traits<char>, allocator<char> > string;

}

namespace glf {
void AndroidSetBaseUrl(const char *url);
void AndroidOpenUrl(const char *url);
}

enum { ANDROID_LOG_INFO = 4 };

void NativeDisclaimerTermsPress(const gameswf::FunctionCall &)
{
    __android_log_print(ANDROID_LOG_INFO, "hhg", "hhg NativeOpenToU");
    std::string base_url("");
    glf::AndroidSetBaseUrl(base_url.c_str());
    glf::AndroidOpenUrl("termsofuse");
    __android_log_print(ANDROID_LOG_INFO, "hhg", "hhg 2 NativeOpenToU");
}
