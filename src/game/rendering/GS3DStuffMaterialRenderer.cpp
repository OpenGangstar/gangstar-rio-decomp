// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// GS3DStuff::CreateMaterialRenderer. It is kept apart from GS3DStuff.cpp because it needs the library's string
// streams on Glitch's allocator. The function follows gangstar-mv-decomp, src/game/rendering/GS3DStuff.cpp; Rio
// builds no shader here, only the technique and its texture parameter.
// The stream classes are the parts of libstdc++ 4.4.3 that the function needs. Layouts of the others are partial.

typedef unsigned int size_t;

extern "C" long lrand48();

namespace std {

typedef int streamsize;

template <class T> struct char_traits {};

template <class T, class Traits, class Allocator> class basic_string {
public:
    basic_string() : text(_Rep::_S_empty_rep()._M_refdata()) {}
    template <class Iterator> basic_string(Iterator first, Iterator last, const Allocator &allocator = Allocator());
    ~basic_string() { rep()->_M_dispose(Allocator()); }

    basic_string &operator=(const basic_string &other);
    const T *c_str() const { return text; }

private:
    struct _Rep {
        size_t length;
        size_t capacity;
        int references;

        static size_t _S_empty_rep_storage[];

        static _Rep &_S_empty_rep() { return *reinterpret_cast<_Rep *>(&_S_empty_rep_storage); }
        T *_M_refdata() { return reinterpret_cast<T *>(this + 1); }
        void _M_dispose(const Allocator &allocator);
    };

    _Rep *rep() const { return reinterpret_cast<_Rep *>(text) - 1; }

    T *text;
};

enum _Ios_Openmode { _S_in = 8, _S_out = 16 };

inline _Ios_Openmode operator|(_Ios_Openmode left, _Ios_Openmode right)
{
    return _Ios_Openmode(int(left) | int(right));
}

class ios_base {
public:
    virtual ~ios_base();

protected:
    ios_base();

    int unknown_04[27];
};

template <class T, class Traits> class basic_streambuf {
public:
    virtual ~basic_streambuf();

protected:
    basic_streambuf();

    T *pbase() const { return outBegin; }
    T *pptr() const { return outCurrent; }
    T *egptr() const { return inEnd; }

    T *inBegin;
    T *inCurrent;
    T *inEnd;
    T *outBegin;
    T *outCurrent;
    T *outEnd;
    void *locale;
};

template <class T, class Traits> class basic_ios : public ios_base {
public:
    virtual ~basic_ios();

protected:
    basic_ios();
    void init(basic_streambuf<T, Traits> *buffer);

    int unknown_70[6];
};

template <class T, class Traits> class basic_istream : virtual public basic_ios<T, Traits> {
public:
    virtual ~basic_istream();

protected:
    basic_istream();

    streamsize count;
};

template <class T, class Traits> class basic_ostream : virtual public basic_ios<T, Traits> {
public:
    virtual ~basic_ostream();

protected:
    basic_ostream();
};

template <class T, class Traits>
basic_ostream<T, Traits> &__ostream_insert(basic_ostream<T, Traits> &stream, const T *text, streamsize size);

template <class Traits>
inline basic_ostream<char, Traits> &operator<<(basic_ostream<char, Traits> &stream, char character)
{
    return __ostream_insert(stream, &character, 1);
}

template <class T, class Traits> class basic_iostream : public basic_istream<T, Traits>, public basic_ostream<T, Traits> {
public:
    virtual ~basic_iostream();

protected:
    basic_iostream();
};

template <class T, class Traits, class Allocator> class basic_stringbuf : public basic_streambuf<T, Traits> {
public:
    typedef basic_string<T, Traits, Allocator> string_type;

    explicit basic_stringbuf(_Ios_Openmode mode) : mode(mode), string() {}
    virtual ~basic_stringbuf();

    string_type str() const
    {
        string_type result;
        if (this->pptr()) {
            if (this->pptr() > this->egptr())
                result = string_type(this->pbase(), this->pptr());
            else
                result = string_type(this->pbase(), this->egptr());
        } else {
            result = string;
        }
        return result;
    }

private:
    _Ios_Openmode mode;
    string_type string;
};

template <class T, class Traits, class Allocator> class basic_stringstream : public basic_iostream<T, Traits> {
public:
    explicit basic_stringstream(_Ios_Openmode mode = _S_out | _S_in) : buffer(mode) { this->init(&buffer); }
    virtual ~basic_stringstream();

    basic_string<T, Traits, Allocator> str() const { return buffer.str(); }

private:
    basic_stringbuf<T, Traits, Allocator> buffer;
};

}

// Declared extern as in the library's own headers; the inline body is still expanded.
extern template std::basic_ostream<char, std::char_traits<char> > &std::operator<<(std::basic_ostream<char, std::char_traits<char> > &, char);

namespace boost {
template <class T> class intrusive_ptr;
}

namespace glitch {
namespace memory {
enum E_MEMORY_HINT { EMH_DEFAULT = 0 };
}

int atomicSubtract(volatile int *value, int amount); // unnamed in retail

namespace core {
template <class T, memory::E_MEMORY_HINT Hint = memory::EMH_DEFAULT> class SAllocator {
public:
    SAllocator() {}
    ~SAllocator() {}
};

typedef std::basic_string<char, std::char_traits<char>, SAllocator<char> > stringc;
typedef std::basic_stringstream<char, std::char_traits<char>, SAllocator<char> > stringstreamc;

// Makes a name of the given length from random letters and digits.
inline stringc randomString(int length)
{
    static const char alphanum[] = "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz";
    stringstreamc stream;
    for (int i = 0; i < length; ++i)
        stream << alphanum[lrand48() % (sizeof(alphanum) - 1)];
    return stream.str();
}

namespace detail {
struct SSharedStringHeapEntry {
    struct SData {
        int references;

        static SData *get(const char *text, bool create);
        static void release(SData *data);
    };
};

namespace sidedcollection {
struct SValueTraits;
}

template <class T, class Id, bool Flag, class Properties, class Traits> class SIDedCollection {
public:
    Id getId(const char *name) const;
};
}

class SSharedString {
public:
    SSharedString(const char *text) : data(detail::SSharedStringHeapEntry::SData::get(text, true)) {}
    ~SSharedString()
    {
        if (data) {
            if (data->references <= 1)
                detail::SSharedStringHeapEntry::SData::release(data);
            else
                glitch::atomicSubtract(&data->references, 1);
        }
    }

private:
    detail::SSharedStringHeapEntry::SData *data;
};
}

namespace thread {
namespace this_thread {
// What the material renderer manager keeps for each thread; only the member used here is named.
struct SThreadState {
    int unknown_00;
    void *materialCreation;
};
extern __thread SThreadState Tls;
}
}

namespace video {
class CMaterialRenderer;

enum E_SHADER_PARAMETER_TYPE { ESPT_TEXTURE = 2 };
enum E_SHADER_PARAMETER_VALUE_TYPE { ESPVT_TEXTURE = 13 };

namespace detail {
namespace materialrenderermanager {
struct SProperties;
}
}

class CMaterialRendererManager
    : public core::detail::SIDedCollection<boost::intrusive_ptr<CMaterialRenderer>, unsigned short, false,
                                           detail::materialrenderermanager::SProperties,
                                           core::detail::sidedcollection::SValueTraits> {
public:
    struct STemporaryID {
        int id;
    };

    bool beginMaterialRenderer(const char *name, bool unknown);
    bool beginTechnique(const char *name, bool unknown);
    STemporaryID endTechnique(bool unknown, unsigned short id);
    unsigned short endMaterialRenderer();

    void addParameter(const char *name, E_SHADER_PARAMETER_TYPE type, E_SHADER_PARAMETER_VALUE_TYPE valueType,
                      unsigned int count, bool unknown)
    {
        if (thread::this_thread::Tls.materialCreation)
            addParameterInternal(name, type, valueType, count, unknown);
    }

private:
    int addParameterInternal(const core::SSharedString &name, E_SHADER_PARAMETER_TYPE type,
                             E_SHADER_PARAMETER_VALUE_TYPE valueType, unsigned int count, bool unknown);
};

class IVideoDriver {
public:
    unsigned char unknown_00[196];
    CMaterialRendererManager *materials;
};
}
}

glitch::video::IVideoDriver *GetVideoDriver();

// The types that load asks for. Named ones follow the renderer names that it passes; the others are placeholders.
enum E_CUSTOM_MATERIAL_TYPE {
    ECMT_TYPE_20 = 20,
    ECMT_TYPE_21,
    ECMT_TYPE_22,
    ECMT_TYPE_25 = 25,
    ECMT_TYPE_26
};

class GS3DStuff {
public:
    static unsigned int CreateMaterialRenderer(const char *name, E_CUSTOM_MATERIAL_TYPE type);
};

unsigned int GS3DStuff::CreateMaterialRenderer(const char *name, E_CUSTOM_MATERIAL_TYPE type)
{
    glitch::video::CMaterialRendererManager *manager = GetVideoDriver()->materials;
    const unsigned int id = manager->getId(name);
    if (id != 0xffff)
        return id;
    if (!manager->beginMaterialRenderer(name, true))
        return manager->getId(name);
        manager->beginTechnique(glitch::core::randomString(14).c_str(), true);
        if (type == ECMT_TYPE_20 || type == ECMT_TYPE_21 || type == ECMT_TYPE_26 || type == ECMT_TYPE_25
            || type == ECMT_TYPE_22) {
            manager->addParameter("texture", glitch::video::ESPT_TEXTURE, glitch::video::ESPVT_TEXTURE, 0xffffffffu,
                                  true);
            manager->endTechnique(true, 0);
        } else {
            manager->endTechnique(true, 0);
        }
    return manager->endMaterialRenderer();
}
