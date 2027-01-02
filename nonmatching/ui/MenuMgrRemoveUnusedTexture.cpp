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
class list {
    struct Node : _List_node_base {
        T data;
    };

public:
    list()
    {
        header.next = &header;
        header.previous = &header;
    }
    ~list()
    {
        const _List_node_base *const end = &header;
        _List_node_base *node = header.next;
        while (node != end) {
            _List_node_base *const removed = node;
            node = node->next;
            CustomFree(removed, 0);
        }
    }

private:
    _List_node_base header;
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

class IVideoDriver {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void unknown_10();
    virtual void unknown_14();
    virtual void unknown_18();
    virtual void unknown_1c();
    virtual void unknown_20();
    virtual void unknown_24();
    virtual void unknown_28();
    virtual void unknown_2c();
    virtual void unknown_30();
    virtual void unknown_34();
    virtual void unknown_38();
    virtual void unknown_3c();
    virtual void unknown_40();
    virtual void unknown_44();
    virtual void unknown_48();
    virtual void unknown_4c();
    virtual void unknown_50();
    virtual void unknown_54();
    virtual void unknown_58();
    virtual void unknown_5c();
    virtual void unknown_60();
    virtual void unknown_64();
    virtual void unknown_68();
    virtual void unknown_6c();
    virtual void unknown_70();
    virtual void unknown_74();
    virtual void unknown_78();
    virtual void unknown_7c();
    virtual void unknown_80();
    virtual void unknown_84();
    virtual void unknown_88();
    virtual void unknown_8c();
    virtual void removeUnusedTextures();
};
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

glitch::video::IVideoDriver *GetVideoDriver();
extern template glitch::video::ITexture *boost::intrusive_ptr<glitch::video::ITexture>::operator->() const;

struct PhonePerf {
    unsigned char unknown_000[270];
    bool unknown_10e;
};

extern PhonePerf *gPhonePerf;

namespace gameswf {
class HostInterface;

// The unnamed fields are cleared by the constructor.
struct InitializationParameters {
    InitializationParameters(HostInterface *host)
        : driver(0), unknown_04(0), unknown_0c(0), host(host), textureWidth(0), textureHeight(0),
          unknown_20(0), unknown_24(0), scale(1.0f)
    {
    }

    glitch::video::IVideoDriver *driver;
    int unknown_04;
    boost::intrusive_ptr<glitch::video::ITexture> texture_08;
    int unknown_0c;
    boost::intrusive_ptr<glitch::video::ITexture> texture_10;
    HostInterface *host;
    int textureWidth;  // Name inferred.
    int textureHeight; // Name inferred.
    int unknown_20;
    int unknown_24;
    float scale;
};

void initialize(const InitializationParameters &parameters);
}

extern gameswf::HostInterface s_hostInterface;
void RegisterNatives();

class Application {
public:
    static int GetViewportWidth();
    static int GetViewportHeight();
};

class LevelObject;

class MenuFlash {
public:
    virtual ~MenuFlash();
    const char *getName() const { return name; }

private:
    unsigned char unknown_004[272];
    const char *name;
};

// Finds a flash movie by its name.
struct isFlash {
    explicit isFlash(const GameString &name) : name(name) {}
    bool operator()(MenuFlash *flash) { return name == flash->getName(); }

    const GameString &name;
};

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

// Differs from retail: 6 of 140 words, first at +0x30. Only the temporaries of the second swap assignment and of reset()
// have exchanged stack slots (sp+20 and sp+28).
// Round 9 (two searches, 66 forms): retail's slots from the top are reset(), first assignment, second assignment, copy;
// here they are second, first, reset(), copy. An explicit instance of std::swap gives reset(), copy, first, second.
// Written out instead of std::swap the body grows by 4 bytes, so retail does call std::swap.
// Tried: every pair of delayed inline functions, other spellings of the loop, of swap, reset and the assignment.
// Round 10 (three attempts, 110 forms): the slot order follows the order in which the inliner creates the temporaries.
// Retail's order needs reset() expanded first and std::swap late, but with both assignments in their written order. Every
// subset of three to six delayed functions ("used"), always_inline with -fno-early-inlining, an assignment of a null
// pointer and nested reset() helpers give other orders. A while loop that advances only when nothing was removed
// gives retail's compare, because the index then keeps its own number, but the function becomes 8 bytes too short.
// Round 12, 6 attempts. GCC assigns the slots by rising DECL_UID, and "copy" shares the slot of alphaTexture, whose number
// decides its place. Retail's slots therefore need reset() expanded early, the assignments later and in statement order, and
// intrusive_ptr_release last. 1: std::iter_swap, no change. 2: operator= and intrusive_ptr_release "used": all four slots
// are right, but 20 words differ, because the two pointers of each assignment exchange r2 and r3. 3: std::swap "used" as
// well, the same. 6: std::swap and intrusive_ptr_release "used", the same.
// The compare keeps "count > i", because the increment of i is a later SSA name than the PHI of count. 4: declaring i
// first, and 5: a helper that takes count by reference, do not change that.
// Round 13, 6 attempts. 1, a search of 33 combinations of explicit instances (size, operator[], swap, operator=, reset, the
// constructors, get, resize): no change of slots or compare that also keeps the registers. 2, four bodies of
// intrusive_ptr::swap and seven loops: none. 3, unsigned types for index and count with a signed compare: this gives
// retail's compare, because both casts get new SSA names; an unsigned index or count alone does not. 4, a search of 50 sets
// of "used" marks on that form, 5, named temporaries, and 6, twelve loops with four of those sets: no match.
// The slots and the registers exclude each other here. operator= and intrusive_ptr_release expanded late give retail's
// slots, but then the value kept over the assignment and the value read from the other pointer have the same spill cost
// (5080), and the allocator gives r3 to the first. In the form below the rounding of the block frequencies makes the
// kept value cheaper (5070), it is coloured second and gets r2 as in retail.
void MenuMgr::RemoveUnusedTexture()
{
    unsigned int count = textures.size();
    for (unsigned int i = 0; static_cast<int>(i) < static_cast<int>(count); ++i) {
        if (textures[i]->counter.references == 2) {
            --count;
            std::swap(textures[i], textures[count]);
            textures[count].reset();
            --i;
        }
    }
    textures.resize(count);
    GetVideoDriver()->removeUnusedTextures();
}
