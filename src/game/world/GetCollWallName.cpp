// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include <stddef.h>

namespace __gnu_cxx {

int __exchange_and_add(volatile int *value, int amount);

}

// The parts of libstdc++ 4.4.3 that this file uses.
namespace std {

template <class T>
class allocator {
public:
    allocator() throw() {}
    allocator(const allocator &) throw() {}
    ~allocator() throw() {}
};

template <class T>
struct char_traits {
    static size_t length(const T *text) { return __builtin_strlen(text); }
};

template <class T, class Traits, class Allocator>
class basic_string {
public:
    basic_string() : text(_Rep::_S_empty_rep().data()) {}
    basic_string(const T *text, const Allocator &allocator = Allocator());
    basic_string(const basic_string &other);
    ~basic_string() { rep()->_M_dispose(Allocator()); }

    basic_string &assign(const T *text, size_t length);
    basic_string &append(const T *text);

private:
    struct _Rep {
        size_t length;
        size_t capacity;
        int references;

        static size_t _S_empty_rep_storage[];
        static _Rep &_S_empty_rep() { return *reinterpret_cast<_Rep *>(&_S_empty_rep_storage); }
        T *data() { return reinterpret_cast<T *>(this + 1); }
        void _M_dispose(const Allocator &allocator)
        {
            if (__builtin_expect(this != &_S_empty_rep(), false))
                if (__gnu_cxx::__exchange_and_add(&references, -1) <= 0)
                    _M_destroy(allocator);
        }
        void _M_destroy(const Allocator &allocator) throw();
    };

    _Rep *rep() const { return reinterpret_cast<_Rep *>(text) - 1; }

    T *text;
};

typedef basic_string<char, char_traits<char>, allocator<char> > string;
extern template class basic_string<char, char_traits<char>, allocator<char> >;

}

extern "C" size_t strlen(const char *text);
extern "C" char *strstr(const char *text, const char *pattern);

namespace glitch {
namespace scene {

class ISceneNodeBase {
public:
    virtual void slot_00();
    virtual void slot_04();
    virtual void slot_08();
    virtual void slot_0c();
    virtual void slot_10();
    virtual void slot_14();
    virtual void slot_18();
    virtual void slot_1c();
    virtual void slot_20();
    virtual void slot_24();
    virtual void slot_28();
    virtual void slot_2c();
    virtual void slot_30();
    virtual void slot_34();
    virtual void slot_38();
    virtual void slot_3c();
    virtual void slot_40();
    virtual void slot_44();
    virtual void slot_48();
    virtual void slot_4c();
    virtual void slot_50();
    virtual void slot_54();
    virtual void slot_58();
    virtual void slot_5c();
    virtual void slot_60();
    virtual void slot_64();
    virtual const char *getName() const; // +0x68
    virtual void slot_6c();
    virtual void slot_70();
    virtual void slot_74();
    virtual void slot_78();
    virtual void slot_7c();
    virtual void slot_80();
    virtual void slot_84();
    virtual void slot_88();
    virtual void slot_8c();
    virtual void slot_90();
    virtual void slot_94();
    virtual void slot_98();
    virtual void slot_9c();
    virtual void slot_a0();
    virtual void slot_a4();
    virtual void slot_a8();
    virtual void slot_ac();
    virtual void slot_b0();
    virtual void slot_b4();
    virtual void slot_b8();
    virtual void slot_bc();
    virtual void slot_c0();
    virtual int getType() const; // +0xc4
};

class ISceneNode : public ISceneNodeBase {
public:
    unsigned char unknown_04[0xd4];
    ISceneNode *parent;
};

}
}

// Returns the name of the collision wall that a node belongs to: the name of the node or of the
// nearest ancestor of another type than 'daem', without the exporter's suffix.
std::string GetCollWallName(glitch::scene::ISceneNode *node)
{
    while (node->getType() == 0x6d656164) // "daem"
        node = node->parent;

    const char *suffixes[] = {"-node_PIVOT", "-node", "-mesh"};
    const char *name = node->getName();
    std::string result(name);
    for (int i = 0; i < 3; ++i) {
        const char *suffix = suffixes[i];
        const char *position = strstr(name, suffix);
        size_t length = strlen(suffix);
        if (position) {
            result.assign(name, position - name);
            result.append(position + length);
            break;
        }
    }
    return result;
}
