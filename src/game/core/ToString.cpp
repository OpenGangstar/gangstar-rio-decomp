// FLAGS: -fno-strict-aliasing -fsigned-char
#include <stddef.h>

extern "C" size_t strlen(const char *text);

template <typename T>
class GameAllocator;

namespace std {

template <typename T>
class allocator {
public:
    allocator() {}
    ~allocator() {}
};

template <typename Char>
struct char_traits {
    static size_t length(const Char *text) { return strlen(text); }
};

// The parts of the reference-counted libstdc++ string that this file uses.
template <typename Char, typename Traits = char_traits<Char>, typename Alloc = allocator<Char> >
class basic_string {
    struct Rep {
        size_t length;
        size_t capacity;
        int references;

        void dispose(const Alloc &allocator);
    };

public:
    basic_string(const Char *text, const Alloc &allocator = Alloc())
        : data(_S_construct(text, text ? text + Traits::length(text) : text - 1, allocator)) {}
    ~basic_string() { (reinterpret_cast<Rep *>(data) - 1)->dispose(Alloc()); }
    const Char *c_str() const { return data; }

private:
    template <typename Iterator>
    static Char *_S_construct(Iterator first, Iterator last, const Alloc &allocator);

    Char *data;
};

typedef basic_string<char> string;

class ostream {
public:
    ostream &operator<<(int value);
    ostream &operator<<(double value);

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

}

template <typename T>
class GameAllocator : public std::allocator<T> {
};

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

template <typename T>
GameString ToString(const T &value)
{
    std::stringstream stream;
    stream.output() << value;
    return GameString(stream.str().c_str());
}

// Retail has these instances as separate functions.
template GameString ToString<int>(const int &value);
template GameString ToString<double>(const double &value);
