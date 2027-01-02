// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector --param max-inline-insns-single=60
// --param max-inline-insns-single=60 is fitted and stands for something in retail's source that is not known: without
// it CharacterTab::~CharacterTab() has 320 bytes in place of 28.
// CharacterTab's destructors, apart from the rest of the class: retail's large source file reached GCC's
// inlining limits, so the deleting destructor calls the complete one. The limit in FLAGS repeats that.
// Partial layout; names without a retail symbol are inferred from their use.
void CustomFree(void *memory, int type);
void operator delete(void *memory) throw();

int exchangeAndAdd(int *value, int change); // unnamed in retail

template<class T> class GameAllocator {
public:
    GameAllocator() {}
    GameAllocator(const GameAllocator &) {}
    ~GameAllocator() {}
    void destroy(T *object) { object->~T(); }
    void deallocate(T *memory, unsigned int) { CustomFree(memory, 0); }
};

namespace std {

template<class T> class allocator {
public:
    allocator() {}
    allocator(const allocator &) {}
    ~allocator() {}
};

template<class T> struct char_traits;

// The parts of the reference-counted libstdc++ string that this file uses.
template<class C, class Traits, class Allocator> class basic_string {
    struct _Rep {
        unsigned int length;
        unsigned int capacity;
        int references;

        static unsigned int _S_empty_rep_storage[];
        static _Rep &empty() { return *reinterpret_cast<_Rep *>(&_S_empty_rep_storage); }
        C *data() { return reinterpret_cast<C *>(this + 1); }
        void _M_destroy(const Allocator &allocator) throw();
        void _M_dispose(const Allocator &allocator)
        {
            if (__builtin_expect(this != &empty(), false))
                if (exchangeAndAdd(&references, -1) <= 0)
                    _M_destroy(allocator);
        }
    };

public:
    basic_string() : text(_Rep::empty().data()) {}
    basic_string(const C *text, const Allocator &allocator = Allocator());
    basic_string(const basic_string &other);
    ~basic_string() { (reinterpret_cast<_Rep *>(text) - 1)->_M_dispose(Allocator()); }
    basic_string &operator=(const C *text) { return assign(text, __builtin_strlen(text)); }
    basic_string &operator=(const basic_string &other) { return assign(other); }
    basic_string &assign(const C *text, unsigned int length);
    basic_string &assign(const basic_string &other);
    int compare(const C *text) const;
    const C *c_str() const { return text; }

private:
    C *text;
};

typedef basic_string<char, char_traits<char>, allocator<char> > string;

// Only the storage and destruction of the vector.
template<class T, class Allocator> class VectorBase {
public:
    VectorBase() {}
    ~VectorBase() { deallocateStorage(impl.start, impl.endOfStorage - impl.start); }

protected:
    void deallocateStorage(T *memory, unsigned int count)
    {
        if (memory)
            implementation().deallocate(memory, count);
    }
    Allocator &implementation() { return impl; }

    struct Impl : public Allocator {
        T *start;
        T *finish;
        T *endOfStorage;
    } impl;
};

template<class T, class Allocator> class vector : protected VectorBase<T, Allocator> {
public:
    ~vector() { destroy(this->impl.start, this->impl.finish, this->implementation()); }

private:
    static void destroy(T *first, T *last, Allocator &allocator)
    {
        for (; first != last; ++first)
            allocator.destroy(&*first);
    }
};

}

namespace glitch {

class IDevice;

}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;
namespace std {

template<> inline void GameString::_Rep::_M_destroy(const GameAllocator<char> &) throw()
{
    CustomFree(this, 0);
}

}

namespace glf {

namespace debugger {

class Tweakable {
public:
    Tweakable();
    virtual ~Tweakable();
    virtual const char *GetInstanceName() const = 0;
    virtual void *GetXML() const;
    virtual void WriteValues(std::string &values);
    virtual void OnSetValue(const std::string &name) = 0;

protected:
    unsigned char unknown_04[56];
    void *currentGroup;
    std::string instanceName;
    unsigned char unknown_44[16];
};

}

}

namespace glitch {

namespace debugger {

class CTweakable : public glf::debugger::Tweakable {
public:
    CTweakable(IDevice *device) : device(device) {}
    virtual ~CTweakable() {}
    virtual const char *GetInstanceName() const;
    virtual void OnSetValue(const std::string &name);
    virtual const char *getInstanceName() const;
    virtual void onSetValue(const std::string &name);

protected:
    IDevice *device;
};

}

}

class Character;

class CharacterTab : public glitch::debugger::CTweakable {
public:
    CharacterTab(Character *character, const char *prefix, const char *suffix);
    // Stand-in for users elsewhere in the retail file: without used GCC does not emit this function.
    __attribute__((used)) virtual ~CharacterTab() {}
    virtual void onSetValue(const std::string &name);

private:
    // A named path or animation; both names are guesses.
    struct NamedValue {
        GameString name;
        int value;
    };

    std::vector<NamedValue, GameAllocator<NamedValue> > unknown_58;
    Character *character;
    int unknown_68[42];
    unsigned char unknown_110[200];
    std::string button;
    std::string marker;
};
