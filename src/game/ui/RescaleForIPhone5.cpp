// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector -fno-tree-ch
// Applies the position and scale corrections that a wide screen needs to a Flash menu.

extern "C" int sprintf(char *text, const char *format, ...);

namespace std {

template<class C> struct char_traits;
template<class T> class allocator;
template<class C, class Traits, class Allocator> class basic_string;
typedef basic_string<char, char_traits<char>, allocator<char> > string;

struct _Rb_tree_node_base {
    int color;
    _Rb_tree_node_base *parent;
    _Rb_tree_node_base *left;
    _Rb_tree_node_base *right;
};

_Rb_tree_node_base *_Rb_tree_increment(_Rb_tree_node_base *node);

template<class C, class Traits, class Allocator> class basic_string {
public:
    basic_string(const basic_string &other);
    ~basic_string();
    const C *c_str() const { return text; }

private:
    C *text;
};

}

struct FlashElementFix {
    enum eProperty { PROPERTY_X = 0, PROPERTY_Y = 1, PROPERTY_XSCALE = 2, PROPERTY_YSCALE = 3 }; // names inferred

    const char *getPropertyName() const
    {
        switch (property) {
        case PROPERTY_X:
            return "_x";
        case PROPERTY_Y:
            return "_y";
        case PROPERTY_XSCALE:
            return "_xscale";
        case PROPERTY_YSCALE:
            return "_yscale";
        }
    }
    const char *getValueAsString()
    {
        static char val_out[64];
        sprintf(val_out, "%f", value);
        return val_out;
    }

    unsigned char property;
    float value;
};

// One entry of the map from a Flash element name to its corrections.
struct FlashFixNode : public std::_Rb_tree_node_base {
    std::string name;
    FlashElementFix *begin;
    FlashElementFix *end;
    FlashElementFix *capacity;
};

struct FlashFixMap {
    int compare;
    std::_Rb_tree_node_base header;
    unsigned int count;
};

FlashFixMap &findFlashFixes(const std::string &menu); // unnamed in retail; name inferred

namespace gameswf {

class ASValue {
public:
    ASValue(const char *value) : type(0), flags(0) { setString(value); }
    ~ASValue() { dropRefs(); }
    void setString(const char *value);
    void dropRefs();

private:
    unsigned char type;
    unsigned char flags;
    int number[2];
};

class Character;

class CharacterHandle {
public:
    CharacterHandle(Character *character);
    ~CharacterHandle();
    void setMember(const char *name, const ASValue &value);

private:
    unsigned char unknown_00[36];
};

class RenderFX {
public:
    CharacterHandle find(const char *name, CharacterHandle parent);
};

}

class MenuFlash : public gameswf::RenderFX {
};

// The comparison goes through references, as in the iterators of the standard library.
template<class T, class U> inline bool differs(T *const &left, U *const &right)
{
    return left != right;
}

void RescaleForIPhone5(std::string menu, MenuFlash *flash)
{
    FlashFixMap &fixes = findFlashFixes(menu);
    std::_Rb_tree_node_base *node = fixes.header.left;
    const std::_Rb_tree_node_base *const end = &fixes.header;
    for (; differs(end, node); node = std::_Rb_tree_increment(node)) {
        FlashFixNode *entry = static_cast<FlashFixNode *>(node);
        gameswf::CharacterHandle element = flash->find(entry->name.c_str(), gameswf::CharacterHandle(0));
        for (FlashElementFix *fix = entry->begin; differs(entry->end, fix); ++fix) {
            element.setMember(fix->getPropertyName(), gameswf::ASValue(fix->getValueAsString()));
        }
    }
}
