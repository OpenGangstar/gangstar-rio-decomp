// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
namespace glitch {

namespace memory {

enum E_MEMORY_HINT { EMH_DEFAULT };

}

namespace core {

template<class T, memory::E_MEMORY_HINT Hint> class SAllocator;

}

namespace video {

class CMaterial;

}

}

namespace boost {

template<class T> class intrusive_ptr;

}

namespace std {

template<class T> struct char_traits;
template<class T> struct less;
template<class T> class allocator;
template<class C, class Traits, class Allocator> class basic_string;
template<class First, class Second> struct pair;
template<class Pair> struct _Select1st;

struct _Rb_tree_node_base {
    int color;
    _Rb_tree_node_base *parent;
    _Rb_tree_node_base *left;
    _Rb_tree_node_base *right;
};

template<class Value> struct _Rb_tree_node : public _Rb_tree_node_base {
};

template<class Key, class Value, class KeyOfValue, class Compare, class Allocator> class _Rb_tree {
public:
    void clear()
    {
        _M_erase(static_cast<_Rb_tree_node<Value> *>(header.parent));
        header.left = &header;
        header.parent = 0;
        header.right = &header;
        count = 0;
    }

private:
    void _M_erase(_Rb_tree_node<Value> *node);

    int compare;
    _Rb_tree_node_base header;
    unsigned int count;
};

template<class Key, class Value, class Compare, class Allocator> class map {
public:
    void clear() { tree.clear(); }

private:
    typedef pair<const Key, Value> Entry;

    _Rb_tree<Key, Entry, _Select1st<Entry>, Compare, Allocator> tree;
};

}

typedef std::basic_string<char, std::char_traits<char>,
                          glitch::core::SAllocator<char, glitch::memory::EMH_DEFAULT> >
    GlitchString;
typedef boost::intrusive_ptr<glitch::video::CMaterial> MaterialPointer;
typedef std::map<GlitchString, MaterialPointer, std::less<GlitchString>,
                 std::allocator<std::pair<const GlitchString, MaterialPointer> > >
    MaterialMap;

extern MaterialMap mapTexMat;

void ClearMapTexMat()
{
    mapTexMat.clear();
}
