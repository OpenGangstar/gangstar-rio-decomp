// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector --param inline-unit-growth=0 --param large-unit-insns=1784
// WorldPart::LoadGraphicalMap. The library declarations follow libstdc++ of GCC 4.4 and hold only what this file uses.
// The class views are partial; members named unknown_ have no confirmed use and most other member names are inferred.
//
// The --param options stand for the size of retail's unit, which limits the expansion of inline functions. The value is
// fitted, not recovered: in the order of GCC's priorities the last expansions are operator->() of the driver and of the
// node, and the calls of String::_Rep::_M_dispose() that follow stay calls, as in retail. At least 1780 to 1792 fit.
//
// What the exact code depends on:
// - Stack slots: GCC joins variables of the same size in the order of their declaration numbers, and the copies of an
//   inline function have later numbers than the variables of the caller. So the search for the ranges is a function.
// - Order of the blocks: __throw_logic_error() is noreturn, "count != 1" comes first in _M_copy(), and the explicit
//   instances below give their functions the other users that retail's unit has.
// - strstr() is declared with the result const char *, which puts the tests out of line as in retail. That type is fitted:
//   bionic declares char *, so the original must reach the same order in another way.
// - The comparison of the two names at +0x164: GCC orders the operands by the version numbers of the SSA names. Reads that
//   GCC removes free such numbers for the partial redundancy elimination. compare() therefore reads the sizes again,
//   operator[] of vector goes through begin(), and the passes of the material are read again. The original has such
//   reads too, but which ones is not known.
// - Scene node: the references are counted in a base class at offset 4, and the table has a base class whose constructor
//   calls next_prime().
typedef __SIZE_TYPE__ size_t;
typedef __PTRDIFF_TYPE__ ptrdiff_t;

extern "C" {
void __assert2(const char *file, int line, const char *function, const char *expression);
void *memcpy(void *destination, const void *source, size_t size);
int memcmp(const void *left, const void *right, size_t size);
int sprintf(char *buffer, const char *format, ...);
const char *strstr(const char *text, const char *part);
double ceil(double value);
}

#define WORLD_SOURCE "e:\\HRP\\GangstarRio\\project_vs2008/../sources_spec/Game/World/World.cpp"

inline void *operator new(size_t, void *memory) throw() { return memory; }
void *CustomAlloc(size_t size, const char *file, int line, int hint);
void CustomFree(void *memory, int hint);
void *operator new(size_t size, int, int, const char *file, int line);
inline void *operator new(size_t size, int hint, const char *file, int line)
{
    return CustomAlloc(size, file, line, hint);
}
void operator delete(void *memory) throw();

namespace glf {
template <size_t Size>
int Sprintf_s(char (&buffer)[Size], const char *format, ...);
}

namespace __gnu_cxx {
int __exchange_and_add(volatile int *value, int amount); // Not named in retail.
}

template <typename T>
class GameAllocator {
public:
    GameAllocator() throw() {}
    GameAllocator(const GameAllocator &) throw() {}
    ~GameAllocator() throw() {}
    void deallocate(void *memory, size_t) { CustomFree(memory, 0); }
};

template <typename T>
inline bool operator==(const GameAllocator<T> &, const GameAllocator<T> &)
{
    return true;
}

namespace std {
void __throw_logic_error(const char *text) __attribute__((noreturn)); // Not named in retail.

template <typename T>
class allocator {
public:
    allocator() throw() {}
    allocator(const allocator &) throw() {}
    ~allocator() throw() {}
};

template <typename T>
inline const T &min(const T &a, const T &b)
{
    return b < a ? b : a;
}

template <typename T>
inline bool __is_null_pointer(T *pointer)
{
    return pointer == 0;
}

template <typename Char>
struct char_traits;

template <>
struct char_traits<char> {
    static size_t length(const char *text) { return __builtin_strlen(text); }
    static int compare(const char *left, const char *right, size_t count) { return memcmp(left, right, count); }
    static void assign(char &to, const char &from) { to = from; }
    static char *copy(char *to, const char *from, size_t count) { return static_cast<char *>(memcpy(to, from, count)); }
};

template <typename Char, typename Traits, typename Alloc>
class basic_string {
    struct _Rep {
        size_t _M_length;
        size_t _M_capacity;
        int _M_refcount;

        static size_t _S_empty_rep_storage[];
        static _Rep &_S_empty_rep() { return *reinterpret_cast<_Rep *>(&_S_empty_rep_storage); }
        static _Rep *_S_create(size_t length, size_t capacity, const Alloc &allocator);
        Char *_M_refdata() throw() { return reinterpret_cast<Char *>(this + 1); }
        void _M_set_length_and_sharable(size_t length)
        {
            _M_refcount = 0;
            _M_length = length;
            _M_refdata()[length] = Char();
        }
        Char *_M_grab(const Alloc &own, const Alloc &other);
        void _M_destroy(const Alloc &) throw();
        void _M_dispose(const Alloc &allocator)
        {
            if (__builtin_expect(this != &_S_empty_rep(), false))
                if (__gnu_cxx::__exchange_and_add(&_M_refcount, -1) <= 0)
                    _M_destroy(allocator);
        }
    };

    struct _Alloc_hider : Alloc {
        _Alloc_hider(Char *data, const Alloc &allocator) : Alloc(allocator), _M_p(data) {}

        Char *_M_p;
    };

public:
    static const size_t npos = static_cast<size_t>(-1);

    basic_string(const basic_string &other)
        : _M_dataplus(other._M_copyOf(other.get_allocator()), other.get_allocator())
    {
    }
    basic_string(const basic_string &other, size_t position, size_t count)
        : _M_dataplus(_S_construct(other._M_data() + position,
                                   other._M_data() + position + other._M_limit(position, count), Alloc()), Alloc())
    {
    }
    basic_string(const Char *text, const Alloc &allocator = Alloc());
    ~basic_string() { _M_rep()->_M_dispose(this->get_allocator()); }
    basic_string &operator=(const basic_string &other) { return this->assign(other); }
    basic_string &assign(const basic_string &other)
    {
        if (_M_rep() != other._M_rep()) {
            const Alloc allocator = this->get_allocator();
            Char *data = other._M_rep()->_M_grab(allocator, other.get_allocator());
            _M_rep()->_M_dispose(allocator);
            _M_data(data);
        }
        return *this;
    }
    basic_string &append(const Char *text);
    size_t size() const { return _M_rep()->_M_length; }
    bool empty() const { return size() == 0; }
    const Char *c_str() const { return _M_data(); }
    Alloc get_allocator() const { return _M_dataplus; }
    size_t find(Char character, size_t position = 0) const;
    size_t find(const Char *text, size_t position = 0) const { return this->find(text, position, Traits::length(text)); }
    size_t find(const Char *text, size_t position, size_t count) const;
    basic_string substr(size_t position = 0, size_t count = npos) const;
    int compare(const basic_string &other) const
    {
        // std::min() would make both sizes addressable, and GCC then keeps the address of the text in the loop (round 22).
        const size_t length = size() < other.size() ? size() : other.size();
        int result = Traits::compare(_M_data(), other._M_data(), length);
        if (!result)
            result = static_cast<int>(size() - other.size());
        return result;
    }

private:
    // Inferred: one more level here puts the two allocators of the copy in retail's order on the stack.
    Char *_M_copyOf(const Alloc &allocator) const { return _M_rep()->_M_grab(Alloc(allocator), allocator); }
    Char *_M_data() const { return _M_dataplus._M_p; }
    Char *_M_data(Char *data) { return _M_dataplus._M_p = data; }
    _Rep *_M_rep() const { return &reinterpret_cast<_Rep *>(_M_data())[-1]; }
    size_t _M_limit(size_t position, size_t count) const
    {
        const bool less = count < size() - position;
        return less ? count : size() - position;
    }
    static void _M_copy(Char *to, const Char *from, size_t count)
    {
        if (count != 1)
            Traits::copy(to, from, count);
        else
            Traits::assign(*to, *from);
    }
    static void _S_copy_chars(Char *to, const Char *first, const Char *last) { _M_copy(to, first, last - first); }
    static Char *_S_construct(const Char *first, const Char *last, const Alloc &allocator)
    {
        if (first == last && allocator == Alloc())
            return _Rep::_S_empty_rep()._M_refdata();
        if (__builtin_expect(__is_null_pointer(first) && first != last, false))
            std::__throw_logic_error("basic_string::_S_construct NULL not valid");
        const size_t length = last - first;
        _Rep *rep = _Rep::_S_create(length, 0, allocator);
        _S_copy_chars(rep->_M_refdata(), first, last);
        rep->_M_set_length_and_sharable(length);
        return rep->_M_refdata();
    }

    _Alloc_hider _M_dataplus;
};

// Retail holds a copy of this function for the text ".bdae" (0x41d520). Its body is here because GCC then sees that it
// has no side effects, which decides the estimate for the branch that calls it.
template <typename Char, typename Traits, typename Alloc>
size_t basic_string<Char, Traits, Alloc>::find(const Char *text, size_t position, size_t count) const
{
    const size_t size = this->size();
    const Char *data = _M_data();
    if (count == 0)
        return position <= size ? position : npos;
    if (count <= size) {
        for (; position <= size - count; ++position)
            if (data[position] == text[0] && Traits::compare(data + position + 1, text + 1, count - 1) == 0)
                return position;
    }
    return npos;
}

template <typename Char, typename Traits, typename Alloc>
inline basic_string<Char, Traits, Alloc> operator+(const basic_string<Char, Traits, Alloc> &left, const Char *right)
{
    basic_string<Char, Traits, Alloc> result(left);
    result.append(right);
    return result;
}

template <typename Char, typename Traits, typename Alloc>
inline bool operator==(const basic_string<Char, Traits, Alloc> &left, const basic_string<Char, Traits, Alloc> &right)
{
    return left.compare(right) == 0;
}

typedef basic_string<char, char_traits<char>, allocator<char> > string;

template <typename First, typename Second>
struct pair;

}

namespace __gnu_cxx {
// The iterator of the library's vector: one pointer.
template <typename T>
class __normal_iterator {
public:
    explicit __normal_iterator(T *const &position) : current(position) {}

    T &operator*() const { return *current; }
    T *operator->() const { return current; }
    __normal_iterator &operator++()
    {
        ++current;
        return *this;
    }
    T *const &base() const { return current; }
    __normal_iterator operator+(ptrdiff_t count) const { return __normal_iterator(current + count); }

private:
    T *current;
};

template <typename T>
inline bool operator!=(const __normal_iterator<T> &left, const __normal_iterator<T> &right)
{
    return left.base() != right.base();
}
}

namespace std {
template <typename T, typename Alloc = allocator<T> >
class vector {
public:
    typedef __gnu_cxx::__normal_iterator<T> iterator;

    iterator begin() { return iterator(first); }
    iterator end() { return iterator(last); }
    size_t size() const { return last - first; }
    T &operator[](size_t index) { return *(begin() + index); }
    const T &operator[](size_t index) const { return first[index]; }

private:
    size_t _M_check_len(size_t count, const char *text) const;
    T *_M_allocate(size_t count);
    void _M_insert_aux(iterator position, const T &value);

    T *first;
    T *last;
    T *limit;
};

template <typename Input, typename Output>
Output copy_backward(Input first, Input last, Output result);
template <typename T, typename Alloc>
T *__uninitialized_move_a(T *first, T *last, T *result, Alloc &allocator);

template <typename T, typename Alloc>
void vector<T, Alloc>::_M_insert_aux(iterator position, const T &value)
{
    if (last != limit) {
        ::new (static_cast<void *>(last)) T(*(last - 1));
        ++last;
        T copy = value;
        std::copy_backward(position.base(), last - 2, last - 1);
        *position = copy;
    } else {
        const size_t length = _M_check_len(1, "vector::_M_insert_aux");
        T *const newFirst = _M_allocate(length);
        Alloc allocator;
        ::new (static_cast<void *>(newFirst + (position.base() - first))) T(value);
        T *newLast = std::__uninitialized_move_a(first, position.base(), newFirst, allocator);
        newLast = std::__uninitialized_move_a(position.base(), last, newLast + 1, allocator);
        for (T *item = first; item != last; ++item)
            item->~T();
        if (first)
            allocator.deallocate(first, limit - first);
        first = newFirst;
        last = newLast;
        limit = newFirst + length;
    }
}
}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > String;

namespace std {
template <>
inline void String::_Rep::_M_destroy(const GameAllocator<char> &) throw()
{
    CustomFree(this, 0);
}
}

namespace glitch {
int atomicAdd(int *value, int amount);      // Not named in retail.
int atomicSubtract(int *value, int amount); // Not named in retail.

class IReferenceCountedBase {
public:
    IReferenceCountedBase() : references(0) {}

    mutable int references;
};

class IReferenceCounted : public IReferenceCountedBase {
public:
    virtual ~IReferenceCounted();
};

template <typename T>
inline void intrusive_ptr_add_ref(const T *object)
{
    const IReferenceCountedBase *base = object;
    atomicAdd(&base->references, 1);
}
void intrusive_ptr_add_ref(const IReferenceCountedBase *object);
void intrusive_ptr_release(const IReferenceCounted *object);

namespace memory {
enum E_MEMORY_HINT { EMH_DEFAULT };
}

namespace core {
template <typename T, memory::E_MEMORY_HINT Hint>
class SAllocator {
};

template <typename T>
class vector3d {
public:
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}

    T X, Y, Z;
};

class quaternion {
public:
    quaternion() : X(0), Y(0), Z(0), W(1) {}

    float X, Y, Z, W;
};
}
}

namespace boost {
template <typename T>
class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
    intrusive_ptr(T *pointer) : px(pointer)
    {
        if (px != 0)
            intrusive_ptr_add_ref(px);
    }
    intrusive_ptr(const intrusive_ptr &other) : px(other.px)
    {
        if (px != 0)
            intrusive_ptr_add_ref(px);
    }
    ~intrusive_ptr()
    {
        if (px != 0)
            intrusive_ptr_release(px);
    }
    intrusive_ptr &operator=(const intrusive_ptr &other)
    {
        intrusive_ptr(other).swap(*this);
        return *this;
    }
    intrusive_ptr &operator=(T *pointer)
    {
        intrusive_ptr(pointer).swap(*this);
        return *this;
    }
    void swap(intrusive_ptr &other)
    {
        T *const old = px;
        px = other.px;
        other.px = old;
    }
    T *operator->() const
    {
        if (!px)
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__, "px != 0");
        return px;
    }
    T *get() const { return px; }

private:
    T *px;
};

template <typename T>
class scoped_ptr {
public:
    void reset(T *pointer)
    {
        if (pointer != px) {
            delete px;
            px = pointer;
        }
    }
    T *operator->() const { return px; }
    T *get() const { return px; }

private:
    T *px;
};

template <bool Condition, typename T>
struct enable_if_c {
    typedef T type;
};
template <typename Condition, typename T>
struct enable_if : enable_if_c<Condition::value, T> {
};

namespace unordered_detail {
size_t next_prime(size_t count);

// The first part of the table. Retail keeps its address over next_prime(), which needs this class of its own.
template <typename Alloc>
class hash_buckets {
public:
    explicit hash_buckets(size_t count) : elementAllocator(0), bucketCount(next_prime(count)), buckets(0) {}

    int bucketAllocator; // Both allocators are inferred.
    int elementAllocator;
    size_t bucketCount;
    void *buckets;
};
template <typename Alloc>
class hash_table_data_unique_keys : public hash_buckets<Alloc> {
public:
    explicit hash_table_data_unique_keys(size_t count) : hash_buckets<Alloc>(count), elementCount(0) { create_buckets(); }
    void create_buckets();

    size_t elementCount;
};
}
}

namespace glitch {
template <typename T>
class ISharedMemoryBlockHeader {
};

namespace io {
class IReadFile : public IReferenceCounted {
public:
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void unknown_10();
    virtual void unknown_14();
    virtual void unknown_18();
    virtual void unknown_1c();
    virtual int getSize() const;
};

typedef boost::intrusive_ptr<IReadFile> ReadFilePtr;

class CZipReader {
public:
    CZipReader(const ReadFilePtr &file, bool ignoreCase, bool ignorePaths, unsigned int unknown, bool unknown2);
    virtual ~CZipReader();
    virtual void unknown_08();
    virtual ReadFilePtr openFile(const char *name);

private:
    unsigned char unknown_04[40];
};

class IFileSystem {
public:
    virtual ~IFileSystem();
    virtual void unknown_08();
    virtual ReadFilePtr createAndOpenFile(const char *name);
};
}

namespace collada {
class CColladaFactory;
}

namespace video {
enum E_SHADER_PARAMETER_TYPE { ESPT_TEXTURE = 2, ESPT_COLOR_5 = 5, ESPT_COLOR_6 = 6 };

class SColor {
public:
    SColor(unsigned char red, unsigned char green, unsigned char blue, unsigned char alpha)
        : red(red), green(green), blue(blue), alpha(alpha)
    {
    }

    unsigned char red, green, blue, alpha;
};

class IBuffer;

class ITexture {
public:
    virtual ~ITexture();
    void removeFromTextureManager() const;
    unsigned short getId() const { return id; }

    mutable int references;
    unsigned char unknown_08[44];
    unsigned short id;
    unsigned char unknown_36[26];
    boost::intrusive_ptr<ITexture> alphaTexture;
};

}
}

namespace boost {
// Only declared: retail calls the copy that other functions of the original file share.
template <>
intrusive_ptr<glitch::video::ITexture>::intrusive_ptr(const intrusive_ptr &other);
template <>
intrusive_ptr<glitch::video::IBuffer> &intrusive_ptr<glitch::video::IBuffer>::operator=(const intrusive_ptr &other);
}

namespace glitch {
namespace video {
class IBuffer : public IReferenceCounted {
};

struct MaterialPass {
    int unknown_00;
    unsigned int flags;
    unsigned char unknown_08[40];
    bool changed;
};

struct MaterialTechnique {
    int unknown_00[2];
    MaterialPass *passes;
};

class CMaterialRenderer {
public:
    ~CMaterialRenderer();
    unsigned short getParameterID(E_SHADER_PARAMETER_TYPE type, unsigned short index, bool unknown) const;

    mutable int references;
    unsigned char unknown_04[20];
    MaterialTechnique *techniques;
};

namespace detail {
template <typename T>
struct SIsValidSetMaterialParamaterOverload {
    static const bool value = true;
};

template <typename T, typename Header>
class IMaterialParameters {
public:
    template <typename Value>
    typename boost::enable_if<SIsValidSetMaterialParamaterOverload<Value>, bool>::type
    getParameter(unsigned short id, unsigned int index, Value &value) const;
    template <typename Value>
    typename boost::enable_if<SIsValidSetMaterialParamaterOverload<Value>, bool>::type
    setParameter(unsigned short id, unsigned int index, const Value &value);
};
}

class CMaterial : public detail::IMaterialParameters<CMaterial, ISharedMemoryBlockHeader<CMaterial> > {
public:
    ~CMaterial();
    static boost::intrusive_ptr<CMaterial> allocate(const boost::intrusive_ptr<CMaterialRenderer> &renderer,
                                                    const char *name, unsigned char unknown);
    void removeFromRootSceneNode() const;
    unsigned char getTechnique() const;

    // Changes a render state of the first pass of the technique in use.
    void enableFlag(unsigned int flag)
    {
        MaterialPass *pass = renderer->techniques[getTechnique()].passes;
        const unsigned int old = pass->flags;
        pass->flags = old | flag;
        if (!(old & flag))
            pass->changed = true;
    }

    mutable int references;
    boost::intrusive_ptr<CMaterialRenderer> renderer;
};

class CMaterialVertexAttributeMap {
public:
    ~CMaterialVertexAttributeMap();

    mutable int references;
};

inline void intrusive_ptr_add_ref(const ITexture *texture) { atomicAdd(&texture->references, 1); }
inline void intrusive_ptr_release(const ITexture *texture)
{
    if (atomicSubtract(&texture->references, 1) == 0) {
        delete texture;
    } else if (texture->references == 1) {
        boost::intrusive_ptr<ITexture> alphaTexture(texture->alphaTexture);
        texture->removeFromTextureManager();
    }
}

inline void intrusive_ptr_add_ref(const CMaterial *material) { atomicAdd(&material->references, 1); }
inline void intrusive_ptr_release(const CMaterial *material)
{
    if (material->references == 2)
        material->removeFromRootSceneNode();
    if (atomicSubtract(&material->references, 1) == 0) {
        material->~CMaterial();
        operator delete(const_cast<CMaterial *>(material));
    }
}

inline void intrusive_ptr_add_ref(const CMaterialRenderer *renderer) { atomicAdd(&renderer->references, 1); }
inline void intrusive_ptr_release(const CMaterialRenderer *renderer)
{
    if (atomicSubtract(&renderer->references, 1) == 0) {
        delete renderer;
    }
}

inline void intrusive_ptr_release(const CMaterialVertexAttributeMap *map)
{
    if (atomicSubtract(&map->references, 1) == 0) {
        delete map;
    }
}

class CTextureManager {
public:
    const char *getTextureFileName(unsigned short id) const;
};

// Names from retail's symbol of Invalid.
namespace detail {
namespace materialrenderermanager {
struct SProperties {
    int unknown_00;
};
}
}
}

namespace core {
namespace detail {
namespace sidedcollection {
struct SValueTraits;
}

// A table of values by their identifier. An unknown identifier gives Invalid.
template <typename T, typename Id, bool Flag, typename Properties, typename Traits>
class SIDedCollection {
public:
    const T &get(Id id) const { return id < entries.size() ? entries[id].value : Invalid; }

private:
    struct Entry {
        T value;
        Properties properties;
    };

    static const T Invalid;

    unsigned char unknown_00[24];
    std::vector<Entry> entries;
};
}
}

namespace video {
class CMaterialRendererManager
    : public core::detail::SIDedCollection<boost::intrusive_ptr<CMaterialRenderer>, unsigned short, false,
                                           detail::materialrenderermanager::SProperties,
                                           core::detail::sidedcollection::SValueTraits> {
};

class IVideoDriver : public IReferenceCounted {
public:
    virtual ~IVideoDriver();
    virtual void unknown_08(); virtual void unknown_0c(); virtual void unknown_10(); virtual void unknown_14();
    virtual void unknown_18(); virtual void unknown_1c(); virtual void unknown_20(); virtual void unknown_24();
    virtual void unknown_28(); virtual void unknown_2c(); virtual void unknown_30(); virtual void unknown_34();
    virtual void unknown_38(); virtual void unknown_3c(); virtual void unknown_40(); virtual void unknown_44();
    virtual void unknown_48(); virtual void unknown_4c(); virtual void unknown_50(); virtual void unknown_54();
    virtual boost::intrusive_ptr<IBuffer> createBuffer(int type, int usage, int size, const void *data, bool unknown);

    unsigned char unknown_08_[188];
    CMaterialRendererManager *materialRendererManager;
    CTextureManager *textureManager;
};

inline void intrusive_ptr_add_ref(const IVideoDriver *driver)
{
    glitch::intrusive_ptr_add_ref(static_cast<const IReferenceCountedBase *>(driver));
}
inline void intrusive_ptr_release(const IVideoDriver *driver)
{
    glitch::intrusive_ptr_release(static_cast<const IReferenceCounted *>(driver));
}
}

namespace scene {
enum E_SCENE_NODE_TYPE { ESNT_LIGHT = 0x7468676c };

class SProactiveMemoryAllocator;
class IStreamingAlgo;
class ILodChangeCallback;
class IOnBatchEventCallback;

class IStreamingCallback {
public:
    virtual ~IStreamingCallback();
};

class IStreamable {
public:
    virtual ~IStreamable();
};

class CSceneManager;

// Name unknown: the interface that every scene node shares.
class SceneNodeBase : public virtual IReferenceCounted {
public:
    SceneNodeBase() {}
    virtual ~SceneNodeBase();
    virtual void unknown_08();
    virtual void unknown_0c();
};

class ISceneNode : public virtual SceneNodeBase {
public:
    virtual void unknown_10(); virtual void unknown_14();
    virtual void unknown_18(); virtual void unknown_1c(); virtual void unknown_20(); virtual void unknown_24();
    virtual void unknown_28(); virtual void unknown_2c(); virtual void unknown_30(); virtual void unknown_34();
    virtual void unknown_38(); virtual void unknown_3c(); virtual void unknown_40(); virtual void unknown_44();
    virtual void unknown_48(); virtual void unknown_4c(); virtual void unknown_50();
    virtual void setVisible(bool visible);

    void getSceneNodesFromType(E_SCENE_NODE_TYPE type,
                               std::vector<boost::intrusive_ptr<ISceneNode>,
                                           core::SAllocator<boost::intrusive_ptr<ISceneNode>, memory::EMH_DEFAULT> >
                                   &nodes);

    unsigned char unknown_04[260];
};

typedef std::vector<boost::intrusive_ptr<ISceneNode>,
                    core::SAllocator<boost::intrusive_ptr<ISceneNode>, memory::EMH_DEFAULT> >
    SceneNodeList;

class IMeshSceneNode : public ISceneNode {
public:
    IMeshSceneNode(int id, const core::vector3d<float> &position, const core::quaternion &rotation,
                   const core::vector3d<float> &scale);
    virtual ~IMeshSceneNode();
    virtual void unknown_58(); virtual void unknown_5c(); virtual void unknown_60(); virtual void unknown_64();
    virtual void unknown_68(); virtual void unknown_6c(); virtual void unknown_70(); virtual void unknown_74();
    virtual void unknown_78(); virtual void unknown_7c(); virtual void unknown_80(); virtual void unknown_84();
    virtual void unknown_88(); virtual void unknown_8c(); virtual void unknown_90(); virtual void unknown_94();
    virtual void unknown_98(); virtual void unknown_9c(); virtual void unknown_a0(); virtual void unknown_a4();
    virtual void unknown_a8(); virtual void unknown_ac(); virtual void unknown_b0(); virtual void unknown_b4();
    virtual void unknown_b8(); virtual void unknown_bc(); virtual void unknown_c0(); virtual void unknown_c4();
    virtual void unknown_c8(); virtual void unknown_cc(); virtual void unknown_d0(); virtual void unknown_d4();
    virtual void unknown_d8(); virtual void unknown_dc(); virtual void unknown_e0(); virtual void unknown_e4();
    virtual void unknown_e8(); virtual void unknown_ec(); virtual void unknown_f0(); virtual void unknown_f4();
    virtual void unknown_f8(); virtual void unknown_fc();
};

template <typename Segment, typename Policy, typename Allocator>
class CStreamedBatchMesh : public IReferenceCounted, public IStreamable {
public:
    CStreamedBatchMesh(boost::intrusive_ptr<video::IVideoDriver> driver, const io::ReadFilePtr &streamInfo,
                       const io::ReadFilePtr &batchInfo, const io::ReadFilePtr &materials,
                       collada::CColladaFactory *factory, unsigned int unknown, unsigned int memory,
                       boost::intrusive_ptr<video::IBuffer> vertexBuffer);
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual unsigned int getMaterialCount() const;
    virtual void unknown_14();
    virtual boost::intrusive_ptr<video::CMaterial> getMaterial(unsigned int index) const;
    virtual void unknown_1c();
    virtual void setMaterial(unsigned int index, const boost::intrusive_ptr<video::CMaterial> &material,
                             const boost::intrusive_ptr<video::CMaterialVertexAttributeMap> &attributes);
    void addStreamingAlgo(IStreamingAlgo *algorithm);
    void registerStreamingCallback(IStreamingCallback *callback);

    ILodChangeCallback *lodCallback;
    unsigned char unknownData_10[184];
    IOnBatchEventCallback *loadCallback;
    IOnBatchEventCallback *unloadCallback;
    unsigned char unknownData_d0[8];
    IStreamingCallback *gridCallback;
    unsigned char unknownData_dc[480];
    bool unknownFlag;
    unsigned char unknownData_2bd[11];
};

template <typename T>
class CRegularGridStreaming;

class IStreamingAlgo {
public:
    virtual ~IStreamingAlgo();
    virtual void setStreamable(IStreamable *streamable);
};

template <typename T>
class CRegularGridStreaming : public IStreamingAlgo, public IStreamingCallback {
public:
    CRegularGridStreaming(const io::ReadFilePtr &structure, const io::ReadFilePtr &data, bool unknown);
    void setRadiusAdd(float radius);
    void setRadiusSafe(float radius);

private:
    unsigned char unknown_08[232];
};

class CRangedBasedLODSelector : public IReferenceCounted {
public:
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void unknown_10();
    virtual void unknown_14();
    virtual void unknown_18();
    virtual const char *getName() const;
    void setRanges(const float *ranges, const float *fades, const float *scales, unsigned int count, float distance);
};

template <typename Mesh, typename GroupData, typename LodData, typename GroupPolicy, typename LodPolicy>
class CLODStreaming : public IStreamingAlgo, public IStreamingCallback {
public:
    CLODStreaming(const io::ReadFilePtr &selectors, const io::ReadFilePtr &data, const io::ReadFilePtr &table,
                  CSceneManager *sceneManager);

    unsigned char unknown_08[24];
    std::vector<boost::intrusive_ptr<CRangedBasedLODSelector> > selectors;
    unsigned char unknown_2c[48];
    Mesh *mesh;
    unsigned char unknown_60[16];
    ILodChangeCallback *callback;
    unsigned char unknown_74[140];
};

// The table that holds the visibility of the batches. Its members follow boost::unordered_map.
template <typename Mesh>
class CStreamedBatchSceneNode : public IMeshSceneNode {
public:
    struct SBatchVisibilityInfo;

    CStreamedBatchSceneNode(const boost::intrusive_ptr<Mesh> &mesh, const boost::intrusive_ptr<video::IVideoDriver> &driver)
        : IMeshSceneNode(-1, core::vector3d<float>(0, 0, 0), core::quaternion(), core::vector3d<float>(1, 1, 1)),
          driver(driver), unknown_134(true), unknown_138(-1), unknown_13c(0), unknown_140(0), unknown_144(0),
          unknown_148(0), unknown_154(-1), unknown_158(false)
    {
        this->mesh = mesh.get();
        indexBuffer = driver->createBuffer(1, 4, 0, 0, true);
        unknown_150 = 2;
    }

private:
    struct VisibilityMap {
        VisibilityMap() : functors(0), maximumLoadFactor(1.0f), table(11)
        {
            maximumLoad = toSize(ceil(double(maximumLoadFactor) * table.bucketCount));
        }
        static size_t toSize(double value) { return value >= 4294967295.0 ? size_t(-1) : static_cast<size_t>(value); }

        int unknown_00;
        int functors;
        float maximumLoadFactor;
        size_t maximumLoad;
        boost::unordered_detail::hash_table_data_unique_keys<
            core::SAllocator<std::pair<const unsigned int, SBatchVisibilityInfo>, memory::EMH_DEFAULT> > table;
    };

    // Counts through the shared counter directly, which retail does here.
    struct DriverPtr {
        DriverPtr(const boost::intrusive_ptr<video::IVideoDriver> &other) : px(other.get())
        {
            if (px != 0)
                atomicAdd(&px->references, 1);
        }
        ~DriverPtr();

        video::IVideoDriver *px;
    };

    Mesh *mesh;
    VisibilityMap visibility;
    DriverPtr driver;
    bool unknown_134;
    int unknown_138;
    int unknown_13c;
    int unknown_140;
    int unknown_144;
    int unknown_148;
    boost::intrusive_ptr<video::IBuffer> indexBuffer;
    int unknown_150;
    int unknown_154;
    bool unknown_158;
};

}

class CGlitchDevice {
public:
    scene::CSceneManager *getSceneManager() const { return sceneManager; }

private:
    unsigned char unknown_00[24];
    scene::CSceneManager *sceneManager;
};
}

glitch::video::IVideoDriver *GetVideoDriver();
glitch::CGlitchDevice *GetDevice();

enum E_CUSTOM_MATERIAL_TYPE { MATERIAL_TYPE_BATCH = 25 };

class GS3DStuff {
public:
    static unsigned int CreateMaterialRenderer(const char *technique, E_CUSTOM_MATERIAL_TYPE type);
};

class PhonePerf {
public:
    unsigned char unknown_00[88];
    unsigned int streamingMemory;
    unsigned char unknown_5c[120];
    int streamingRadiusAdd;
    unsigned char unknown_d8[12];
    int streamingRadiusSafe;
};

struct ApplicationDevice {
    unsigned char unknown_00[44];
    glitch::io::IFileSystem *fileSystem;
};

class Application {
public:
    static Application *s_application;

    unsigned char unknown_00[96956];
    ApplicationDevice *device;
};

// A car that can be rented. The members' names are not known. Only the instance of vector::_M_insert_aux() below uses it.
struct CarRentalItem {
    virtual void unknown_slot();

    int unknown_04[3];
    bool unknown_10[4];
    int unknown_14[5];
    bool unknown_28;
    int unknown_2c[3];
    String unknown_38;
};

// The distances of one kind of model at which its details change.
struct LodInfo {
    int unknown_00;
    std::vector<float> scales;
    String name;
    std::vector<float> ranges;
    std::vector<float> fades;
    unsigned char unknown_2c[52];
};

class GameObjectManager {
public:
    static GameObjectManager sGom;

    unsigned char unknown_00[180];
    std::vector<LodInfo> lodInfos;
};

class SSegmentExtPtr;
class ExtraDataHandlingPolicy;
class GroupExtraDataHandlingPolicy;
class LodExtraDataHandlingPolicy;

extern bool gUseDesignData;
extern PhonePerf *gPhonePerf;
extern boost::intrusive_ptr<glitch::video::IBuffer> gVertexBuffer;

// The batched part of a world map.
class WorldPart {
public:
    void LoadGraphicalMap();

private:
    typedef glitch::scene::CStreamedBatchMesh<SSegmentExtPtr, ExtraDataHandlingPolicy,
                                              glitch::scene::SProactiveMemoryAllocator> Mesh;
    typedef glitch::scene::CStreamedBatchSceneNode<Mesh> Node;
    typedef glitch::scene::CRegularGridStreaming<unsigned short> Grid;
    typedef glitch::scene::CLODStreaming<Mesh, SSegmentExtPtr, SSegmentExtPtr, GroupExtraDataHandlingPolicy,
                                         LodExtraDataHandlingPolicy> LodStreaming;

    void *callbackTable; // This class is itself the callback for changes of detail.
    int unknown_04;
    int unknown_08;
    String fileName;
    int unknown_10;
    int unknown_14;
    int unknown_18;
    boost::scoped_ptr<glitch::io::CZipReader> archive;
    boost::intrusive_ptr<Mesh> mesh;
    boost::intrusive_ptr<Node> node;
    boost::scoped_ptr<Grid> grid;
    boost::scoped_ptr<LodStreaming> lodStreaming;
    int resourceFactory;
    glitch::scene::SceneNodeList lights;
    int loadCallback[3];
    int unloadCallback[3];
    String loadedFileName;
    unsigned char unknown_5c[208];
    float streamedRadiusAdd;
    float streamedRadiusSafe;
    float streamedDistance;
};

// Other functions of the original file use these members too, so retail has a copy of each and calls it here.

typedef glitch::scene::CStreamedBatchMesh<SSegmentExtPtr, ExtraDataHandlingPolicy,
                                          glitch::scene::SProactiveMemoryAllocator> SegmentMesh;
template SegmentMesh *boost::intrusive_ptr<SegmentMesh>::operator->() const;
template boost::intrusive_ptr<glitch::video::CMaterialRenderer>::~intrusive_ptr();
template glitch::scene::ISceneNode *boost::intrusive_ptr<glitch::scene::ISceneNode>::operator->() const;
template glitch::video::ITexture *boost::intrusive_ptr<glitch::video::ITexture>::operator->() const;

// Stand-ins for other users in retail's unit (round 23). operator->() of the driver and of the node needs a second user to
// give retail's order of the unlikely blocks. Retail's unit holds a copy of vector<CarRentalItem>::_M_insert_aux()
// (0x4062e4) with two calls of String::_Rep::_M_dispose(); its text follows the library. More unexpanded users of
// _M_dispose() delay its expansion, as retail needs. The destructor and the copy constructor of String are instances so
// that GCC expands them late, which gives their allocators retail's stack slots; no copies in this unit are known for them.
template glitch::video::IVideoDriver *boost::intrusive_ptr<glitch::video::IVideoDriver>::operator->() const;
template glitch::scene::CStreamedBatchSceneNode<SegmentMesh> *boost::intrusive_ptr<glitch::scene::CStreamedBatchSceneNode<SegmentMesh> >::operator->() const;
template void std::vector<CarRentalItem, GameAllocator<CarRentalItem> >::_M_insert_aux(__gnu_cxx::__normal_iterator<CarRentalItem>, const CarRentalItem &);
template std::basic_string<char, std::char_traits<char>, GameAllocator<char> >::~basic_string();
template std::basic_string<char, std::char_traits<char>, GameAllocator<char> >::basic_string(const std::basic_string<char, std::char_traits<char>, GameAllocator<char> > &);

// Inferred: a function of its own, because one more level of expansion gives the index and the start of the vector
// retail's registers. The names of this function and the next are not known.
static inline void applyRanges(glitch::scene::CRangedBasedLODSelector *selector, LodInfo &info)
{
    const unsigned int count = info.ranges.size();
    float scales[10] = {1, 1, 1, 1, 1, 1, 1, 1, 1, 1};
    for (int j = 0; j < info.scales.size(); ++j)
        scales[j] = info.scales[j];
    selector->setRanges(&info.ranges[0], &info.fades[0], scales, count, 100.0f);
}

// Inferred: an inline function of its own, because only its copied variables give retail's stack slots.
static inline void setSelectorRanges(glitch::scene::CRangedBasedLODSelector *selector)
{
    const std::string fullName(selector->getName());
    const String name(fullName.substr(0, fullName.find('#')).c_str());
    std::vector<LodInfo> &lodInfos = GameObjectManager::sGom.lodInfos;
    for (std::vector<LodInfo>::iterator info = lodInfos.begin(); info != lodInfos.end(); ++info) {
        if (info->name == name) {
            applyRanges(selector, *info);
            break;
        }
    }
}

// Opens the archive of the map, builds its streamed mesh and scene node, sets the distances for the details, and
// replaces the materials with ones that show both sides.
void WorldPart::LoadGraphicalMap()
{
    if (fileName.empty())
        return;
    if (gUseDesignData) {
        const size_t extension = fileName.find(".bdae");
        if (extension == String::npos)
            fileName.append("_design");
        else
            fileName = String(fileName, 0, extension) + "_design.bdae";
    }
    loadedFileName = fileName;
    streamedRadiusAdd = gPhonePerf->streamingRadiusAdd;
    streamedRadiusSafe = gPhonePerf->streamingRadiusSafe;
    streamedDistance = -1;

    glitch::video::IVideoDriver *driver = GetVideoDriver();
    GetDevice();
    char path[256];
    if (fileName.find(".bdae") == String::npos)
        glf::Sprintf_s(path, "%s.bdae", fileName.c_str());
    else
        glf::Sprintf_s(path, "%s", fileName.c_str());
    const unsigned int memory = gPhonePerf->streamingMemory;
    glitch::io::ReadFilePtr file = Application::s_application->device->fileSystem->createAndOpenFile(path);
    if (!file.get())
        return;

    char materialsName[256];
    sprintf(materialsName, "%s_materials.bdae", fileName.c_str());
    archive.reset(new (0, 0, WORLD_SOURCE, 488) glitch::io::CZipReader(file, false, true, 0, false));
    glitch::io::ReadFilePtr streamInfo = archive->openFile("stream_info.bin");
    glitch::io::ReadFilePtr gridData = archive->openFile("bih_data.bin");
    glitch::io::ReadFilePtr gridStructure = archive->openFile("bih_struct.bin");
    glitch::io::ReadFilePtr batchInfo = archive->openFile("batch_info.bin");
    glitch::io::ReadFilePtr materials = archive->openFile(materialsName);
    glitch::io::ReadFilePtr lodData = archive->openFile("lod_data.bin");
    glitch::io::ReadFilePtr lodSelectors = archive->openFile("lod_selector.bin");
    glitch::io::ReadFilePtr lodTable = archive->openFile("lod_table.bin");

    grid.reset(new (1, WORLD_SOURCE, 499) Grid(gridStructure, gridData, false));
    mesh = new (1, WORLD_SOURCE, 501)
        Mesh(driver, streamInfo, batchInfo, materials,
             reinterpret_cast<glitch::collada::CColladaFactory *>(&resourceFactory), 1024, memory, gVertexBuffer);
    mesh->unknownFlag = false;
    node = new (1, WORLD_SOURCE, 508) Node(mesh, driver);
    mesh->lodCallback = reinterpret_cast<glitch::scene::ILodChangeCallback *>(this);
    mesh->loadCallback = reinterpret_cast<glitch::scene::IOnBatchEventCallback *>(&loadCallback);
    mesh->unloadCallback = reinterpret_cast<glitch::scene::IOnBatchEventCallback *>(&unloadCallback);
    grid->setRadiusAdd(gPhonePerf->streamingRadiusAdd);
    grid->setRadiusSafe(gPhonePerf->streamingRadiusSafe);
    grid->setStreamable(mesh.get());
    mesh->addStreamingAlgo(grid.get());
    mesh->gridCallback = grid.get();

    if (lodSelectors.get() && lodSelectors.get()->getSize() > 0) {
        glitch::scene::CSceneManager *sceneManager = GetDevice()->getSceneManager();
        lodStreaming.reset(new (1, WORLD_SOURCE, 524) LodStreaming(lodSelectors, lodData, lodTable, sceneManager));
        lodStreaming->mesh = mesh.get();
        mesh->addStreamingAlgo(lodStreaming.get());
        mesh->registerStreamingCallback(lodStreaming.get());
        lodStreaming->callback = reinterpret_cast<glitch::scene::ILodChangeCallback *>(this);
        if (lodStreaming.get()) {
            for (unsigned int i = 0; i < lodStreaming->selectors.size(); ++i) {
                glitch::scene::CRangedBasedLODSelector *selector =
                    boost::intrusive_ptr<glitch::scene::CRangedBasedLODSelector>(lodStreaming->selectors[i]).get();
                setSelectorRanges(selector);
            }
        }
    }

    for (int i = 0; i < mesh->getMaterialCount(); ++i) {
        glitch::video::CMaterial *original = mesh->getMaterial(i).get();
        boost::intrusive_ptr<glitch::video::ITexture> texture;
        original->getParameter(original->renderer->getParameterID(glitch::video::ESPT_TEXTURE, 0, false), 0, texture);
        if (texture.get()) {
        const String textureName(GetVideoDriver()->textureManager->getTextureFileName(texture->getId()));
        char name[256];
        glf::Sprintf_s(name, "%s_%d", textureName.c_str(), i);
        const unsigned short renderer =
            GS3DStuff::CreateMaterialRenderer("LIT_TEXTURED_BACKFACE_CULLING", MATERIAL_TYPE_BATCH);
        boost::intrusive_ptr<glitch::video::CMaterial> material = glitch::video::CMaterial::allocate(
            boost::intrusive_ptr<glitch::video::CMaterialRenderer>(
                GetVideoDriver()->materialRendererManager->get(renderer)),
            0, 0);
        material->setParameter(material->renderer->getParameterID(glitch::video::ESPT_COLOR_6, 0, false), 0,
                               glitch::video::SColor(255, 255, 255, 255));
        const unsigned short color = material->renderer->getParameterID(glitch::video::ESPT_COLOR_5, 0, false);
        if (color != 0xffff)
            material->setParameter(color, 0, glitch::video::SColor(255, 255, 255, 255));
        material->setParameter(material->renderer->getParameterID(glitch::video::ESPT_TEXTURE, 0, false), 0, texture);
        if (!strstr(name, "alpha_atlas") && !strstr(name, "vegetation") && !strstr(name, "gloweffect")
            && !strstr(name, "fence02") && !strstr(name, "MetroMover_00")) {
            mesh->setMaterial(i, material, boost::intrusive_ptr<glitch::video::CMaterialVertexAttributeMap>());
            const unsigned char technique = material->getTechnique();
            // Each read of the passes that GCC removes frees a name for its later passes (see above).
            glitch::video::MaterialTechnique *const techniques = material->renderer->techniques;
            glitch::video::MaterialPass *const pass = techniques[technique].passes;
            const unsigned int flags = techniques[technique].passes->flags;
            techniques[technique].passes->flags = flags | 0x200000;
            if (!(flags & 0x200000))
                pass->changed = true;
        }
    }
    }

    node->getSceneNodesFromType(glitch::scene::ESNT_LIGHT, lights);
    for (unsigned int i = 0; i < lights.size(); ++i)
        lights[i]->setVisible(false);
}
