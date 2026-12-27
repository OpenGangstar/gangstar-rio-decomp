// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
extern "C" int printf(const char *format, ...);

template<class T> class GameAllocator {
};

namespace std {

template<class C> struct char_traits;

// The parts of the reference-counted libstdc++ string that this file uses.
template<class C, class Traits, class Allocator> class basic_string {
    struct _Rep {
        unsigned int length;
        unsigned int capacity;
        int references;

        static unsigned int _S_empty_rep_storage[];
        static _Rep &empty()
        {
            void *storage = reinterpret_cast<void *>(&_S_empty_rep_storage);
            return *reinterpret_cast<_Rep *>(storage);
        }
        C *data() { return reinterpret_cast<C *>(this + 1); }
        void _M_dispose(const Allocator &allocator);
    };

public:
    basic_string() : text(_Rep::empty().data()) {}
    ~basic_string() { (reinterpret_cast<_Rep *>(text) - 1)->_M_dispose(Allocator()); }
    const C *c_str() const { return text; }

private:
    C *text;
};

template<class C, class Traits> class basic_istream {
    int unknown_00[2];
};

template<class C, class Traits, class Allocator>
basic_istream<C, Traits> &operator>>(basic_istream<C, Traits> &stream, basic_string<C, Traits, Allocator> &text);

class ostream {
public:
    ostream &operator<<(int value); // unnamed in retail

private:
    int unknown_00;
};

// Only the offset of the output stream and the total size are known, both from the callers.
class stringstream : public basic_istream<char, char_traits<char> >, public ostream {
public:
    stringstream();  // unnamed in retail
    ~stringstream(); // unnamed in retail

private:
    int unknown_0c[44];
};

}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

namespace gameswf {

class ASValue {
public:
    ASValue(const char *value) : type(0), flags(0) { setString(value); }
    ~ASValue() { dropRefs(); }
    ASValue &operator=(const ASValue &other);
    void setString(const char *value);
    void dropRefs();

private:
    unsigned char type;
    unsigned char flags;
    int number[2];
};

struct FunctionCall {
    ASValue *result;
};

}

class Application {
public:
    bool isLandscapeReversed() const;

    static Application *s_application;

    struct Accelerometer { // name inferred
        unsigned char unknown_00[72];
        float yaw;
    };

    unsigned char unknown_00[96984];
    Accelerometer *accelerometer;
};

void NativeGetCurrentCalibration(const gameswf::FunctionCall &call)
{
    float yaw = Application::s_application->accelerometer->yaw;
    if (Application::s_application->isLandscapeReversed())
        yaw = -yaw;
    yaw = yaw * 180.0f / 3.14f;
    printf("yaw (x) : %.2f    ", yaw);
    std::stringstream stream;
    stream << static_cast<int>(yaw);
    GameString text;
    stream >> text;
    *call.result = text.c_str();
}
