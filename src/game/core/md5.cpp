// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
template <class T>
class GameAllocator {
};

namespace std {
template <class T>
struct char_traits;

template <class T, class Traits, class Allocator>
class basic_string {
    struct _Rep {
        T *_M_grab(const Allocator &first, const Allocator &second);
        unsigned int length;
        unsigned int capacity;
        int references;
    };

public:
    basic_string(const basic_string &other) : data(other.rep()->_M_grab(Allocator(), Allocator())) {}

private:
    _Rep *rep() const { return reinterpret_cast<_Rep *>(data) - 1; }

    T *data;
};
}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > String;

// Rio returns the text unchanged.
String md5(String text)
{
    return text;
}
