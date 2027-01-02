// FLAGS: -O3 -fstack-protector -fno-strict-aliasing -fsigned-char
// FLAGS: --param inline-unit-growth=0 --param large-unit-insns=760
//
// Application::LoadProfile: looks up the colour correction of the device in a text file. Member names
// are inferred from use; unknown_ members and virtual functions are named after their offset.
//
// The two limits in the flags are fitted (750 to 765 match): they stand in for the rest of the original file, which used up the
// growth that GCC allows for inlining. Four of the "extern template" lines below are stand-ins too: each of them only decides when GCC
// expands a call, and the function does not match without any one of them. The line for the destructor of the string is none, because
// the library holds it. The static m_appSettings has to be defined here as well, see there.

#define GAME_INLINE_STRING_RELEASE
#define GAME_INLINE_STRING_EDITING
#define GAME_VECTOR_RESERVE
#include "../core/LibraryContainers.h"

extern "C" {
void __assert2(const char *file, int line, const char *function, const char *condition);
char *strstr(const char *text, const char *part);
char *strcpy(char *destination, const char *source);
int sscanf(const char *text, const char *format, ...);
int tolower(int character);
}

void operator delete(void *memory) throw();

namespace std {

void __throw_bad_alloc() __attribute__((noreturn));

template <class T>
class allocator {
public:
    template <class U>
    struct rebind {
        typedef allocator<U> other;
    };

    allocator() throw() {}
    allocator(const allocator &) throw() {}
    template <class U>
    allocator(const allocator<U> &) throw() {}
    ~allocator() throw() {}

    size_t max_size() const throw() { return size_t(-1) / sizeof(T); }
    T *allocate(size_t count, const void * = 0)
    {
        if (__builtin_expect(count > this->max_size(), false))
            std::__throw_bad_alloc();
        return static_cast<T *>(::operator new(count * sizeof(T)));
    }
    void deallocate(T *memory, size_t) { ::operator delete(memory); }
    void construct(T *place, const T &value) { ::new (static_cast<void *>(place)) T(value); }
    void destroy(T *object) { object->~T(); }
};

typedef basic_string<char, char_traits<char>, allocator<char> > string;

// The library holds these functions.
template <>
string::basic_string(const string &other);
template <>
string::basic_string(const char *text, const allocator<char> &allocator);
template <>
string &string::assign(const string &other);
template <>
void string::_M_leak_hard();
template <>
void string::_Rep::_M_destroy(const allocator<char> &allocator) throw();

template <class T, class Alloc>
inline vector<T, Alloc> &vector<T, Alloc>::operator=(const vector &other)
{
    if (&other != this) {
        const size_t length = other.size();
        if (length > capacity()) {
            T *storage = _M_allocate_and_copy(length, other._M_impl._M_start, other._M_impl._M_finish);
            std::_Destroy(this->_M_impl._M_start, this->_M_impl._M_finish, this->_M_get_Tp_allocator());
            this->_M_deallocate(this->_M_impl._M_start, this->_M_impl._M_end_of_storage - this->_M_impl._M_start);
            this->_M_impl._M_start = storage;
            this->_M_impl._M_end_of_storage = this->_M_impl._M_start + length;
        } else if (size() >= length) {
            std::_Destroy(std::copy(other.begin(), other.end(), begin()), end(), this->_M_get_Tp_allocator());
        } else {
            std::copy(other._M_impl._M_start, other._M_impl._M_start + size(), this->_M_impl._M_start);
            std::__uninitialized_copy_a(other._M_impl._M_start + size(), other._M_impl._M_finish, this->_M_impl._M_finish,
                                        this->_M_get_Tp_allocator());
        }
        this->_M_impl._M_finish = this->_M_impl._M_start + length;
    }
    return *this;
}

// The library holds both functions. The second line is a stand-in: it delays the inlining of _M_dispose(), so three calls of it stay
// calls as in retail, and the releases do not use up the limit before operator= of the vector is expanded.
extern template string::~basic_string();
extern template void string::_Rep::_M_dispose(const allocator<char> &);

inline bool operator==(const string &left, const string &right)
{
    return left.size() == right.size() && !char_traits<char>::compare(left.data(), right.data(), left.size());
}

template <class InputIterator, class OutputIterator, class Operation>
inline OutputIterator transform(InputIterator first, InputIterator last, OutputIterator result, Operation operation)
{
    for (; first != last; ++first, ++result)
        *result = operation(*first);
    return result;
}

}

namespace glitch {

class IReferenceCounted {
public:
    virtual ~IReferenceCounted();

private:
    int m_references;
};

void intrusive_ptr_release(const IReferenceCounted *object);

}

namespace boost {

template <class T>
class intrusive_ptr {
public:
    ~intrusive_ptr()
    {
        if (px)
            intrusive_ptr_release(px);
    }
    bool operator!() const { return px == 0; }
    T *get() const { return px; }
    T *operator->() const
    {
        if (!px)
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__,
                      "px != 0");
        return px;
    }

private:
    T *px;
};

}

namespace glitch {

namespace io {

class IReadFile : public IReferenceCounted {
public:
    virtual void unknown_v008();
    virtual int read(void *buffer, unsigned int size);
    virtual void unknown_v010(); virtual void unknown_v014();
    virtual bool seek(long position, bool relative);
    virtual void unknown_v01c();
    virtual long getSize() const;
};

class IFileSystem : public IReferenceCounted {
public:
    virtual void unknown_v008();
    virtual boost::intrusive_ptr<IReadFile> createAndOpenFile(const char *name);
};

}

class IDevice {
public:
    io::IFileSystem *getFileSystem() const { return m_fileSystem; }

private:
    unsigned char unknown_00[44];
    io::IFileSystem *m_fileSystem;
};

}

namespace glf {

class App {
public:
    virtual ~App();

private:
    unsigned char unknown_00004[96916];
};

class Console {
public:
    static void Println(const char *format, ...);
};

}

// Stand-in: keeps the check of the pointer in front of seek() a call until GCC has estimated the branches. Retail holds a copy.
extern template glitch::io::IReadFile *boost::intrusive_ptr<glitch::io::IReadFile>::operator->() const;

namespace MyMath {

struct Vect3D {
    Vect3D() {}

    union {
        struct {
            float x, y, z;
        };
        float elements[3];
    };
};

struct Mat4D {
    union {
        float m[4][4];
        float elements[16];
    };
};

Mat4D ComputeColorOffsetMatrix(Vect3D shadows, Vect3D midtones, Vect3D highlights, Vect3D offset, float amount);

}

// Stand-in: GCC expands this assignment late, so the exception inside it does not count as an exit of the loop in LoadProfile.
extern template std::vector<std::string, std::allocator<std::string> > &
std::vector<std::string, std::allocator<std::string> >::operator=(
    const std::vector<std::string, std::allocator<std::string> > &);

const char *AndroidGetPhoneManufacturer();
const char *AndroidGetDeviceModel();
const char *AndroidGetDeviceFW();
int ReplaceChar(char *text, char from, char to);
std::vector<std::string, std::allocator<std::string> > GetTokens(const char *text, std::string separators, bool unknown);

extern float g_ColorMatrix[16];
extern char COLOR_CORRECTION[];

class Application : public glf::App {
public:
    int LoadProfile(const char *name);

    static std::string m_appSettings;

private:
    unsigned char unknown_17a98[36];
    glitch::IDevice *m_device;
};

// Retail's initializer of this unit (0x4188ec) constructs this string and registers the library's ~basic_string() for it with
// __aeabi_atexit(). With the address of the destructor in use its body stays visible to the inliner, which LoadProfile needs to match.
std::string Application::m_appSettings;

// Inferred: brings the names of a line into the form of the names of the device, if the line holds all values.
template <class T>
inline bool prepareNames(T &tokens, size_t count)
{
    if (tokens.size() < 3)
        return false;
    ReplaceChar(const_cast<char *>(tokens[0].c_str()), '_', ' ');
    ReplaceChar(const_cast<char *>(tokens[1].c_str()), '_', ' ');
    ReplaceChar(const_cast<char *>(tokens[2].c_str()), '_', ' ');
    if (tokens.size() < count)
        return false;
    std::transform(tokens[0].begin(), tokens[0].end(), tokens[0].begin(), tolower);
    std::transform(tokens[1].begin(), tokens[1].end(), tokens[1].begin(), tolower);
    return true;
}
// Stand-in: the function is a template only for this line, which makes GCC expand it late.
extern template bool prepareNames(std::vector<std::string, std::allocator<std::string> > &, size_t);

int Application::LoadProfile(const char *name)
{
    boost::intrusive_ptr<glitch::io::IReadFile> file = m_device->getFileSystem()->createAndOpenFile(name);
    if (!file) {
        glf::Console::Println("Couldn't open file %s", name);
        return 0;
    }

    std::vector<std::string, std::allocator<std::string> > tokens;
    std::string manufacturer(AndroidGetPhoneManufacturer());
    std::string model(AndroidGetDeviceModel());
    std::string firmware(AndroidGetDeviceFW());
    glf::Console::Println("Manufacturer : %s", manufacturer.c_str());
    glf::Console::Println("Model : %s", model.c_str());
    glf::Console::Println("Firmware : %s", firmware.c_str());
    ReplaceChar(const_cast<char *>(manufacturer.c_str()), '_', ' ');
    ReplaceChar(const_cast<char *>(model.c_str()), '_', ' ');
    ReplaceChar(const_cast<char *>(firmware.c_str()), '_', ' ');

    int found = 0;
    float amount;
    MyMath::Vect3D shadows;
    MyMath::Vect3D midtones;
    MyMath::Vect3D highlights;
    MyMath::Vect3D offset;
    char line[1024];
    const unsigned int size = file->getSize();
    int position = 0;
    while (file->read(line, 128) && size > position) {
        const char *end = strstr(line, "\r\n");
        position += end ? end + 2 - line : 128;
        file->seek(position, false);
        tokens = GetTokens(line, " ", true);
        if (!prepareNames(tokens, 16))
            continue;
        if (tokens[0] == manufacturer && tokens[1] == model) {
            sscanf(tokens[3].c_str(), "%f", &shadows.x);
            sscanf(tokens[4].c_str(), "%f", &shadows.y);
            sscanf(tokens[5].c_str(), "%f", &shadows.z);
            sscanf(tokens[6].c_str(), "%f", &midtones.x);
            sscanf(tokens[7].c_str(), "%f", &midtones.y);
            sscanf(tokens[8].c_str(), "%f", &midtones.z);
            sscanf(tokens[9].c_str(), "%f", &highlights.x);
            sscanf(tokens[10].c_str(), "%f", &highlights.y);
            sscanf(tokens[11].c_str(), "%f", &highlights.z);
            sscanf(tokens[12].c_str(), "%f", &offset.x);
            sscanf(tokens[13].c_str(), "%f", &offset.y);
            sscanf(tokens[14].c_str(), "%f", &offset.z);
            sscanf(tokens[15].c_str(), "%f", &amount);
            glf::Console::Println("Found color correction profile!");
            strcpy(COLOR_CORRECTION, "#define COLOR_CORRECTION\n");
            found = 1;
            break;
        }
    }

    const MyMath::Mat4D matrix = MyMath::ComputeColorOffsetMatrix(shadows, midtones, highlights, offset, amount);
    g_ColorMatrix[0] = matrix.elements[0];
    g_ColorMatrix[1] = matrix.elements[1];
    g_ColorMatrix[2] = matrix.elements[2];
    g_ColorMatrix[3] = matrix.elements[3];
    g_ColorMatrix[4] = matrix.elements[4];
    g_ColorMatrix[5] = matrix.elements[5];
    g_ColorMatrix[6] = matrix.elements[6];
    g_ColorMatrix[7] = matrix.elements[7];
    g_ColorMatrix[8] = matrix.elements[8];
    g_ColorMatrix[9] = matrix.elements[9];
    g_ColorMatrix[10] = matrix.elements[10];
    g_ColorMatrix[11] = matrix.elements[11];
    g_ColorMatrix[12] = matrix.elements[12];
    g_ColorMatrix[13] = matrix.elements[13];
    g_ColorMatrix[14] = matrix.elements[14];
    g_ColorMatrix[15] = matrix.elements[15];
    return found;
}
