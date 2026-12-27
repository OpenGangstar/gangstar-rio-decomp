// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Cinematic::Create needs the complete string stream declarations, which Cinematic.cpp does not.
// The size of cinematicNames matters: with an array of unknown size GCC steps the pointer differently.
typedef unsigned int size_t;

extern "C" {
size_t strlen(const char *text);
int memcmp(const void *left, const void *right, size_t size);
}

void *CustomAlloc(size_t size, const char *file, int line, int category);

inline void *operator new(size_t size, const char *file, int line, int category)
{
    return CustomAlloc(size, file, line, category);
}

#define TWEAK_FILE "e:\\HRP\\GangstarRio\\project_vs2008/../sources/Core/tweak.cpp"

namespace std {

template <class T> struct char_traits {
    static size_t length(const T *text) { return strlen(text); }
    static int compare(const T *left, const T *right, size_t size) { return memcmp(left, right, size); }
};

template <class T> class allocator {
public:
    allocator() {}
    ~allocator() {}
};

template <class T> inline const T &min(const T &left, const T &right) { return right < left ? right : left; }

template <class T, class Traits, class Allocator> class basic_string {
public:
    basic_string(const T *text, const Allocator &allocator = Allocator());
    ~basic_string() { rep()->_M_dispose(Allocator()); }

    basic_string &assign(const T *text, size_t size);
    basic_string &operator=(const T *text) { return assign(text, Traits::length(text)); }
    const T *c_str() const { return data; }
    size_t size() const { return rep()->length; }

    // Out of line in retail, except in the loop of lower_bound.
    int compare(const basic_string &other) const;
    int compareInline(const basic_string &other) const
    {
        const size_t ownSize = size();
        const size_t otherSize = other.size();
        int result = Traits::compare(data, other.data, min(ownSize, otherSize));
        if (!result)
            result = ownSize - otherSize;
        return result;
    }

private:
    struct _Rep {
        size_t length;
        size_t capacity;
        int references;

        void _M_dispose(const Allocator &allocator);
    };

    _Rep *rep() const { return reinterpret_cast<_Rep *>(data) - 1; }

    T *data;
};

typedef basic_string<char, char_traits<char>, allocator<char> > string;

class ios_base {
public:
    enum iostate { badbit = 1 };

protected:
    unsigned char unknown_00[20];
    int state;
};

inline ios_base::iostate operator|(ios_base::iostate left, ios_base::iostate right)
{
    return ios_base::iostate(int(left) | int(right));
}

class ios : public ios_base {
public:
    void clear(iostate newState);
    void setstate(iostate newState) { clear(iostate(state | newState)); }
};

class ostream : virtual public ios {
public:
    ostream &operator<<(int value);
};

ostream &__ostream_insert(ostream &stream, const char *text, int size);

inline ostream &operator<<(ostream &stream, const char *text)
{
    if (!text)
        stream.setstate(ios_base::badbit);
    else
        __ostream_insert(stream, text, char_traits<char>::length(text));
    return stream;
}

class stringbuf {
public:
    string str() const;

private:
    int unknown_00[10];
};

// Offsets follow the retail call sites; the stream has no names in retail.
class stringstream {
public:
    stringstream();
    ~stringstream();
    ostream &output() { return *reinterpret_cast<ostream *>(output_stream); }
    string str() const { return buffer.str(); }

private:
    int unknown_00[2];
    int output_stream[1];
    stringbuf buffer;
    unsigned char unknown_34[136];
};

}

namespace glitch {
class IDevice;
}

namespace glf { namespace debugger {
class Tweakable {
public:
    Tweakable();
    virtual ~Tweakable();
    virtual const char *GetInstanceName() const = 0;
    virtual void *GetXML() const;
    virtual void WriteValues(std::string &values);
    virtual void OnSetValue(const std::string &name) = 0;

private:
    unsigned char unknown_04[60];

protected:
    std::string instanceName;
    unsigned char unknown_44[16];
};
} }

namespace glitch { namespace debugger {
class CTweakable : public glf::debugger::Tweakable {
public:
    CTweakable(void *instance) : instance(instance) {}
    virtual ~CTweakable() {}
    virtual const char *GetInstanceName() const;
    virtual void OnSetValue(const std::string &name);
    virtual const char *getInstanceName() const;
    virtual void onSetValue(const std::string &name);

protected:
    void registerVariable(const char *name, int &value);
    void registerVariable(const char *name, std::string &value);
    void setRangeDesc(const char *name, const char *range, const char *description);

    void *instance;
};
} }

extern const char *cinematicNames[93];
extern int cinematicNamesCount;
extern std::string btn;

// Debugger panel that plays one of the listed cinematics.
class Cinematic : public glitch::debugger::CTweakable {
public:
    static Cinematic *Create(glitch::IDevice *device);
    virtual ~Cinematic() {}
    virtual void onSetValue(const std::string &name);

private:
    Cinematic(glitch::IDevice *device) : CTweakable(device), selected(0)
    {
        instanceName = "Cinematic";
        std::stringstream range;
        for (int i = 0; i < cinematicNamesCount; ++i)
            range.output() << i << "=" << cinematicNames[i] << ";";
        registerVariable("Cinematic", selected);
        setRangeDesc("Cinematic", range.str().c_str(), "");
        registerVariable("Play", btn);
    }

    int selected;
};

Cinematic *Cinematic::Create(glitch::IDevice *device)
{
    return new (TWEAK_FILE, 1065, 1) Cinematic(device);
}
