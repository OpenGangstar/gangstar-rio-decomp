// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
namespace std {

template <class T>
class allocator {
public:
    allocator() throw() {}
    ~allocator() throw() {}
};

template <class T>
struct char_traits;

template <class T, class Traits, class Allocator>
class basic_string {
public:
    basic_string(const T *text, const Allocator &allocator = Allocator());
    ~basic_string();

private:
    T *data;
};

typedef basic_string<char, char_traits<char>, allocator<char> > string;

}

// The Android version has no identifier to report.
std::string getDeviceIdentifier()
{
    return "";
}
