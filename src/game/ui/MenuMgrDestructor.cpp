// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Partial layouts; members named unknown_ and most other member names are inferred.
#include <stddef.h>

void CustomFree(void *memory, int unknown);
void operator delete(void *memory) throw();
extern "C" int memcmp(const void *left, const void *right, size_t size);
extern "C" void __assert2(const char *file, int line, const char *function, const char *condition);

namespace std {
template <class T>
class allocator {
public:
    allocator() {}
    ~allocator() {}
};
}

template <class T>
class GameAllocator : public std::allocator<T> {
};

// Unnamed in retail: libstdc++'s atomic addition, which returns the old value.
int exchangeAndAdd(int *value, int amount);

namespace std {
template <class T>
inline const T &min(const T &first, const T &second)
{
    if (second < first)
        return second;
    return first;
}

template <class T>
struct char_traits {
    static unsigned int length(const char *text) { return __builtin_strlen(text); }
    static int compare(const char *left, const char *right, unsigned int count) { return memcmp(left, right, count); }
};

template <class C, class Traits, class Allocator>
class basic_string {
public:
    basic_string() : data(_Rep::_S_empty_rep().characters()) {}
    basic_string(const C *text, const Allocator &allocator = Allocator());
    basic_string(const basic_string &other);
    ~basic_string() { rep()->dispose(); }

    basic_string &operator=(const basic_string &other) { return assign(other); }
    basic_string &operator=(const C *text);
    basic_string &assign(const basic_string &other);

    const C *c_str() const { return data; }
    unsigned int size() const { return rep()->length; }

    int compare(const C *text) const;

private:
    // The difference of two sizes, limited to the range of int.
    static int compareSizes(unsigned int left, unsigned int right)
    {
        const int difference = int(left - right);
        if (difference > 0x7fffffff)
            return 0x7fffffff;
        else if (difference < int(0x80000000))
            return int(0x80000000);
        else
            return int(difference);
    }

    struct _Rep {
        unsigned int length;
        unsigned int capacity;
        int references;

        static unsigned int _S_empty_rep_storage[];
        static _Rep &_S_empty_rep() { return *reinterpret_cast<_Rep *>(&_S_empty_rep_storage); }
        C *characters() { return reinterpret_cast<C *>(this + 1); }
        void dispose()
        {
            if (__builtin_expect(this != &_S_empty_rep(), false)) {
                if (exchangeAndAdd(&references, -1) <= 0)
                    CustomFree(this, 0);
            }
        }
    };

    _Rep *rep() const { return &reinterpret_cast<_Rep *>(data)[-1]; }

    C *data;
};

template <class C, class Traits, class Allocator>
int basic_string<C, Traits, Allocator>::compare(const C *text) const
{
    const unsigned int ownSize = size();
    const unsigned int otherSize = Traits::length(text);
    const unsigned int shared = min(ownSize, otherSize);
    int result = Traits::compare(data, text, shared);
    if (!result)
        result = compareSizes(ownSize, otherSize);
    return result;
}

template <class C, class Traits, class Allocator>
inline bool operator==(const basic_string<C, Traits, Allocator> &left, const C *right)
{
    return left.compare(right) == 0;
}
}


typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

namespace std {
template <class T>
inline void destroy(T *first, T *last)
{
    for (; first != last; ++first)
        first->~T();
}

template <class T>
class _Vector_base {
public:
    _Vector_base() : start(0), finish(0), endOfStorage(0) {}
    ~_Vector_base() { _M_deallocate(start); }
    void _M_deallocate(T *memory)
    {
        if (memory)
            CustomFree(memory, 0);
    }

protected:
    T *start;
    T *finish;
    T *endOfStorage;
};

template <class T, class Allocator>
class vector : protected _Vector_base<T> {
    using _Vector_base<T>::start;
    using _Vector_base<T>::finish;

public:
    typedef T *iterator;

    ~vector() { destroy(start, finish); }

    bool empty() const { return start == finish; }
    int size() const { return finish - start; }
    T &operator[](size_t index) { return start[index]; }
    iterator begin() { return start; }
    iterator end() { return finish; }
    void resize(size_t count) // Only for a count that is not larger than the size.
    {
        const iterator position = start + count;
        destroy(position, finish);
        finish = position;
    }
};

struct _List_node_base {
    _List_node_base *next;
    _List_node_base *previous;
};

template <class T, class Allocator>
class _List_base {
protected:
    struct Node : _List_node_base {
        T data;
    };
    ~_List_base() { clear(); }
    void clear()
    {
        Node *current = static_cast<Node *>(header.next);
        while (current != &header) {
            Node *node = current;
            current = static_cast<Node *>(current->next);
            CustomFree(node, 0);
        }
    }
    _List_node_base header;
};

template <class T, class Allocator>
class list : protected _List_base<T, Allocator> {
    using _List_base<T, Allocator>::header;

public:
    list()
    {
        header.next = &header;
        header.previous = &header;
    }
};

template <class T>
inline void swap(T &first, T &second)
{
    T copy = first;
    first = second;
    second = copy;
}
}

namespace boost {
template <class T>
class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
    intrusive_ptr(const intrusive_ptr &other) : px(other.px)
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    ~intrusive_ptr()
    {
        if (px)
            intrusive_ptr_release(px);
    }
    intrusive_ptr &operator=(const intrusive_ptr &other)
    {
        intrusive_ptr(other).swap(*this);
        return *this;
    }
    void reset() { intrusive_ptr().swap(*this); }
    void swap(intrusive_ptr &other)
    {
        T *const previous = px;
        px = other.px;
        other.px = previous;
    }

    T *get() const { return px; }
    T *operator->() const
    {
        if (!px)
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__, "px != 0");
        return px;
    }

private:
    T *px;
};
}

namespace glitch {
class ReferenceCounter {
public:
    int getReferences() const { return references; }
    int references;
};

// Unnamed in retail: change a counter and return its new value.
int raiseReferences(const ReferenceCounter *counter, int amount);
int lowerReferences(const ReferenceCounter *counter, int amount);

class IReferenceCounted;
void intrusive_ptr_release(const IReferenceCounted *object);

namespace video {
class ITexture;
}
}

// Retail calls this destructor, except where std::vector destroys its elements.
namespace boost {
template <>
intrusive_ptr<glitch::video::ITexture>::~intrusive_ptr();
}

namespace glitch {
namespace video {
enum E_ORIENTATION { EO_DEFAULT };

class ITexture {
public:
    virtual ~ITexture();
    void removeFromTextureManager() const;

    ReferenceCounter counter;
    unsigned char unknown_08[72];
    boost::intrusive_ptr<ITexture> alphaTexture;
};

inline void intrusive_ptr_add_ref(const ITexture *texture) { raiseReferences(&texture->counter, 1); }

inline void intrusive_ptr_release(const ITexture *texture)
{
    if (lowerReferences(&texture->counter, 1) == 0) {
        delete texture;
    } else if (texture->counter.references == 1) {
        boost::intrusive_ptr<ITexture> alphaTexture(texture->alphaTexture);
        texture->removeFromTextureManager();
    }
}

class CMaterial : public ReferenceCounter {
public:
    ~CMaterial();
    void removeFromRootSceneNode() const;
};

inline void intrusive_ptr_release(const CMaterial *material)
{
    if (material->references == 2)
        material->removeFromRootSceneNode();
    if (lowerReferences(material, 1) == 0) {
        // Unlike a delete expression, this has no null test. The branch order in retail shows that.
        material->~CMaterial();
        operator delete(const_cast<CMaterial *>(material));
    }
}

}
}

namespace std {
template <>
inline void destroy(boost::intrusive_ptr<glitch::video::ITexture> *first,
                    boost::intrusive_ptr<glitch::video::ITexture> *last)
{
    for (; first != last; ++first) {
        if (first->get())
            intrusive_ptr_release(first->get());
    }
}
}

class LevelObject;

class MenuFlash;

// An object that is shown on the map and in the tracking view.
struct TrackingSpot {
    LevelObject *object;
    int icon;
    int index;
    int unknown_0c;
};

class MenuListener {
public:
    virtual ~MenuListener();
};

class MenuMgr {
public:
    MenuMgr();
    ~MenuMgr();
    void Unload();
    void InitPostEffect();
    void RemoveUnusedTexture();
    MenuFlash *GetFlash(const char *name);

private:
    typedef std::list<TrackingSpot, GameAllocator<TrackingSpot> > TrackingSpotList;

    int unknown_00;
    MenuListener *unknown_04;
    int unknown_08;
    int unknown_0c;
    unsigned char unknown_10[36];
    int unknown_34;
    int unknown_38;
    int unknown_3c;
    int unknown_40;
    int unknown_44;
    int unknown_48;
    int unknown_4c;
    int unknown_50;
    int unknown_54;
    int unknown_58;
    int unknown_5c;
    float unknown_60;
    std::vector<GameString, GameAllocator<GameString> > names;
    bool unknown_70;
    std::vector<boost::intrusive_ptr<glitch::video::ITexture>, GameAllocator<boost::intrusive_ptr<glitch::video::ITexture> > > textures;
    boost::intrusive_ptr<glitch::IReferenceCounted> renderTarget;
    boost::intrusive_ptr<glitch::video::CMaterial> material_84;
    boost::intrusive_ptr<glitch::video::CMaterial> blurMaterial;
    boost::intrusive_ptr<glitch::video::ITexture> texture_8c;
    boost::intrusive_ptr<glitch::video::ITexture> texture_90;
    int unknown_94;
    boost::intrusive_ptr<glitch::video::ITexture> texture_98;
    glitch::video::E_ORIENTATION orientation;
    bool orientationChanged;
    std::vector<MenuFlash *, GameAllocator<MenuFlash *> > flashes;
    MenuFlash *shopsFlash;
    bool unknown_b4;
    bool unknown_b5;
    bool inShopMenu;
    bool unknown_b7;
    float aspectRatio;
    bool unknown_bc;
    int unknown_c0;
    bool unknown_c4;
    bool unknown_c5;
    bool unknown_c6;
    unsigned char unknown_c7[2];
    bool asianFont;
    bool unknown_ca;
    bool unknown_cb;
    bool unknown_cc;
    bool unknown_cd;
    float unknown_d0;
    float unknown_d4;
    float unknown_d8;
    unsigned char unknown_dc;
    bool unknown_dd;
    unsigned char unknown_de;
    bool unknown_df;
    bool unknown_e0;
    bool unknown_e1;
    int unknown_e4;
    unsigned char unknown_e8[4];
    int trackingSpotCount;
    int unknown_f0;
    int unknown_f4;
    int unknown_f8;
    TrackingSpotList trackingSpots;
};

MenuMgr::~MenuMgr()
{
    Unload();
    delete unknown_04;
    unknown_04 = 0;
}
