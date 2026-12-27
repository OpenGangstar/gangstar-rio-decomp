// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector --param inline-unit-growth=0 --param large-unit-insns=710
//
// World::Load() alone, because it needs the complete layout of WorldPart and the library's deque.
// The limit in the flags stands for the size of the original file: retail calls operator- of the deque iterator once
// and expands it once, which is where the inliner reached its limit. The explicit instantiations stand for the other
// users of the iterator in that file.
// Partial layouts; members named unknown_ have no confirmed use and most other member names are inferred.
typedef __SIZE_TYPE__ size_t;

extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);
void operator delete(void *memory);
void *CustomAlloc(unsigned int size, const char *file, int line, int hint);
inline void *operator new(size_t, void *place) { return place; }
inline void *operator new[](size_t size, const char *file, int line, int hint)
{
    return CustomAlloc(size, file, line, hint);
}

#define SOURCE_FILE "e:\\HRP\\GangstarRio\\project_vs2008/../sources_spec/Game/World/World.cpp"

template<class T> class GameAllocator {
};

namespace std {

template<class T> struct char_traits;
template<class T> struct less;

template<class T> class allocator {
public:
    allocator() {}
    allocator(const allocator &) {}
    ~allocator() {}

    void deallocate(T *pointer, size_t) { ::operator delete(pointer); }
};

// The parts of the reference-counted string that this file uses.
template<class C, class Traits, class Allocator> class basic_string {
    struct _Rep {
        size_t _M_length;
        size_t _M_capacity;
        int _M_refcount;

        static size_t _S_empty_rep_storage[];
        static _Rep &_S_empty_rep() { return *reinterpret_cast<_Rep *>(&_S_empty_rep_storage); }
        C *_M_refdata() { return reinterpret_cast<C *>(this + 1); }
    };

public:
    basic_string() : text(_Rep::_S_empty_rep()._M_refdata()) {}
    ~basic_string();

    size_t length() const { return (reinterpret_cast<_Rep *>(text) - 1)->_M_length; }
    bool empty() const { return length() == 0; }
    const C *c_str() const { return text; }

private:
    C *text;
};

template<class T, class Allocator> class vector {
public:
    vector() : first(0), last(0), limit(0) {}
    ~vector();

private:
    T *first;
    T *last;
    T *limit;
};

template<class T, class Compare, class Allocator> class set {
    struct NodeBase {
        int color;
        NodeBase *parent;
        NodeBase *left;
        NodeBase *right;
    };

public:
    set() : header(), count(0)
    {
        header.color = 0;
        header.parent = 0;
        header.left = &header;
        header.right = &header;
    }
    ~set();

private:
    int compare;
    NodeBase header;
    size_t count;
};

inline size_t __deque_buf_size(size_t size) { return size < 512 ? size_t(512 / size) : size_t(1); }

template<class T, class Reference, class Pointer> struct _Deque_iterator {
    typedef _Deque_iterator<T, T &, T *> iterator;
    typedef int difference_type;
    typedef T **_Map_pointer;

    static size_t _S_buffer_size() { return __deque_buf_size(sizeof(T)); }

    _Deque_iterator() : _M_cur(0), _M_first(0), _M_last(0), _M_node(0) {}
    _Deque_iterator(const iterator &other)
        : _M_cur(other._M_cur), _M_first(other._M_first), _M_last(other._M_last), _M_node(other._M_node)
    {
    }

    Reference operator*() const { return *_M_cur; }
    _Deque_iterator &operator++()
    {
        ++_M_cur;
        if (_M_cur == _M_last) {
            _M_set_node(_M_node + 1);
            _M_cur = _M_first;
        }
        return *this;
    }
    void _M_set_node(_Map_pointer node)
    {
        _M_node = node;
        _M_first = *node;
        _M_last = _M_first + difference_type(_S_buffer_size());
    }

    T *_M_cur;
    T *_M_first;
    T *_M_last;
    _Map_pointer _M_node;
};

template<class T, class Reference, class Pointer>
inline typename _Deque_iterator<T, Reference, Pointer>::difference_type
operator-(const _Deque_iterator<T, Reference, Pointer> &left, const _Deque_iterator<T, Reference, Pointer> &right)
{
    return typename _Deque_iterator<T, Reference, Pointer>::difference_type(
               _Deque_iterator<T, Reference, Pointer>::_S_buffer_size())
        * (left._M_node - right._M_node - 1)
        + (left._M_cur - left._M_first) + (right._M_last - right._M_cur);
}

struct random_access_iterator_tag {
};

template<class Iterator> struct __niter_base {
    static Iterator __b(Iterator iterator) { return iterator; }
};
template<class Iterator> struct __miter_base {
    static Iterator __b(Iterator iterator) { return iterator; }
};

template<bool IsMove, bool IsSimple, class Category> struct __copy_move;
template<> struct __copy_move<false, false, random_access_iterator_tag> {
    template<class Input, class Output> static Output __copy_m(Input first, Input last, Output result)
    {
        for (typename Input::difference_type n = last - first; n > 0; --n) {
            *result = *first;
            ++first;
            ++result;
        }
        return result;
    }
};

template<bool IsMove, class Input, class Output>
inline Output __copy_move_a(Input first, Input last, Output result)
{
    return __copy_move<IsMove, false, random_access_iterator_tag>::__copy_m(first, last, result);
}
template<bool IsMove, class Input, class Output>
inline Output __copy_move_a2(Input first, Input last, Output result)
{
    return Output(__copy_move_a<IsMove>(__niter_base<Input>::__b(first), __niter_base<Input>::__b(last),
                                        __niter_base<Output>::__b(result)));
}
template<class Input, class Output> inline Output copy(Input first, Input last, Output result)
{
    return __copy_move_a2<false>(__miter_base<Input>::__b(first), __miter_base<Input>::__b(last), result);
}

template<bool IsPod> struct __uninitialized_copy;
template<> struct __uninitialized_copy<true> {
    template<class Input, class Output> static Output uninitialized_copy(Input first, Input last, Output result)
    {
        return std::copy(first, last, result);
    }
};
template<class Input, class Output> inline Output uninitialized_copy(Input first, Input last, Output result)
{
    return __uninitialized_copy<true>::uninitialized_copy(first, last, result);
}
template<class Input, class Output, class T>
inline Output __uninitialized_copy_a(Input first, Input last, Output result, allocator<T> &)
{
    return std::uninitialized_copy(first, last, result);
}

template<class T, class Allocator> class _Deque_base {
public:
    typedef _Deque_iterator<T, T &, T *> iterator;
    typedef _Deque_iterator<T, const T &, const T *> const_iterator;

    _Deque_base() : _M_impl() { _M_initialize_map(0); }
    _Deque_base(const Allocator &allocator, size_t count) : _M_impl(allocator) { _M_initialize_map(count); }
    ~_Deque_base()
    {
        if (_M_impl._M_map) {
            _M_destroy_nodes(_M_impl._M_start._M_node, _M_impl._M_finish._M_node + 1);
            _M_deallocate_map(_M_impl._M_map, _M_impl._M_map_size);
        }
    }

protected:
    struct _Deque_impl : public Allocator {
        _Deque_impl() : Allocator(), _M_map(0), _M_map_size(0), _M_start(), _M_finish() {}
        _Deque_impl(const Allocator &allocator)
            : Allocator(allocator), _M_map(0), _M_map_size(0), _M_start(), _M_finish()
        {
        }

        T **_M_map;
        size_t _M_map_size;
        iterator _M_start;
        iterator _M_finish;
    };

    Allocator &_M_get_Tp_allocator() { return *static_cast<Allocator *>(&_M_impl); }
    const Allocator &_M_get_Tp_allocator() const { return *static_cast<const Allocator *>(&_M_impl); }
    allocator<T *> _M_get_map_allocator() const { return allocator<T *>(); }
    void _M_deallocate_node(T *node) { _M_impl.Allocator::deallocate(node, __deque_buf_size(sizeof(T))); }
    void _M_deallocate_map(T **map, size_t count) { _M_get_map_allocator().deallocate(map, count); }
    void _M_initialize_map(size_t count);
    void _M_destroy_nodes(T **first, T **last)
    {
        for (T **node = first; node < last; ++node)
            _M_deallocate_node(*node);
    }

    _Deque_impl _M_impl;
};

template<class T, class Allocator = allocator<T> > class deque : protected _Deque_base<T, Allocator> {
    typedef _Deque_base<T, Allocator> _Base;

public:
    typedef typename _Base::iterator iterator;
    typedef typename _Base::const_iterator const_iterator;

    deque() : _Base() {}
    deque(const deque &other) : _Base(other._M_get_Tp_allocator(), other.size())
    {
        __uninitialized_copy_a(other.begin(), other.end(), this->_M_impl._M_start, this->_M_get_Tp_allocator());
    }
    ~deque() { _M_destroy_data(begin(), end(), this->_M_get_Tp_allocator()); }

    iterator begin() { return this->_M_impl._M_start; }
    const_iterator begin() const { return this->_M_impl._M_start; }
    iterator end() { return this->_M_impl._M_finish; }
    const_iterator end() const { return this->_M_impl._M_finish; }
    size_t size() const { return this->_M_impl._M_finish - this->_M_impl._M_start; }

private:
    void _M_destroy_data(iterator, iterator, const allocator<T> &) {}
};

template<class T, class Sequence = deque<T> > class queue {
public:
    explicit queue(const Sequence &sequence = Sequence()) : c(sequence) {}

private:
    Sequence c;
};

}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

class SSegmentExt;

template int std::operator-(const std::_Deque_iterator<SSegmentExt *, SSegmentExt *&, SSegmentExt **> &, const std::_Deque_iterator<SSegmentExt *, SSegmentExt *&, SSegmentExt **> &);
template struct std::_Deque_iterator<SSegmentExt *, SSegmentExt *&, SSegmentExt **>;

namespace glitch {

class IReferenceCounted {
public:
    virtual ~IReferenceCounted();

private:
    mutable int references;
};

void intrusive_ptr_release(const IReferenceCounted *object);

namespace memory {
enum E_MEMORY_HINT { EMH_DEFAULT };
}

}

void *GlitchAlloc(unsigned int size, glitch::memory::E_MEMORY_HINT hint);

namespace boost {

template<class T> class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
    intrusive_ptr(const intrusive_ptr &other);
    ~intrusive_ptr()
    {
        if (px)
            intrusive_ptr_release(px);
    }
    intrusive_ptr &operator=(const intrusive_ptr &other);

    T *operator->() const
    {
        if (!(px != 0))
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__,
                      "px != 0");
        return px;
    }
    T *get() const { return px; }
    typedef T *intrusive_ptr::*unspecified_bool_type;
    operator unspecified_bool_type() const { return px == 0 ? 0 : &intrusive_ptr::px; }

private:
    T *px;
};

}

namespace glitch {

namespace core {

template<class T> class vector3d {
public:
    vector3d() : X(0), Y(0), Z(0) {}

    T X;
    T Y;
    T Z;
};

template<class T> class vector2d {
public:
    vector2d(T x, T y) : X(x), Y(y) {}

    T X;
    T Y;
};

template<class T> class rect {
public:
    rect(T x, T y, T x2, T y2) : UpperLeftCorner(x, y), LowerRightCorner(x2, y2) {}

    vector2d<T> UpperLeftCorner;
    vector2d<T> LowerRightCorner;
};

}

namespace video {

class IBuffer : public IReferenceCounted {
};

class IVideoDriver {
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
    virtual boost::intrusive_ptr<IBuffer> createBuffer(int type, int usage, unsigned int size, void *data,
                                                       bool ownsData);
};

}

namespace collada {

class CColladaFactory {
public:
    virtual ~CColladaFactory() {}
};

}

namespace scene {

class SceneNodeBase {
public:
    virtual void slot_00();
};

class ISceneNode : public SceneNodeBase, public virtual IReferenceCounted {
};

class CSceneManager {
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
    virtual boost::intrusive_ptr<ISceneNode> addEmptySceneNode(const char *name, ISceneNode *parent);

    boost::intrusive_ptr<ISceneNode> root;
};

class SProactiveMemoryAllocator;

template<class Segment, class Policy, class Allocator> class CStreamedBatchMesh : public IReferenceCounted {
public:
    virtual void slot_08();
    virtual void slot_0c();
    virtual void slot_10();
    virtual void slot_14();
    virtual void slot_18();
    virtual void slot_1c();
    virtual void slot_20();
    virtual void startStreaming();
};

class ILodChangeCallback {
public:
    virtual ~ILodChangeCallback() {}
    virtual void operator()(unsigned int, unsigned int, unsigned int) = 0;
};

class IOnBatchEventCallback {
public:
    virtual ~IOnBatchEventCallback() {}
    virtual void slot_08() = 0;
};

}

}

class CCustomResFactory : public glitch::collada::CColladaFactory {
public:
    virtual ~CCustomResFactory();
};

class WorldPart;

class OnBatchEventCallback : public glitch::scene::IOnBatchEventCallback {
public:
    OnBatchEventCallback(int type, WorldPart *part) : type(type), part(part) {}
    virtual ~OnBatchEventCallback();
    virtual void slot_08();

private:
    int type;
    WorldPart *part;
};

class SSegmentExt;
class SSegmentExtPtr;
class ExtraDataHandlingPolicy;

typedef glitch::scene::CStreamedBatchMesh<SSegmentExtPtr, ExtraDataHandlingPolicy,
                                          glitch::scene::SProactiveMemoryAllocator>
    StreamedMesh;

class IOwned {
public:
    virtual ~IOwned();
};

// Deletes its object, as boost::scoped_ptr does.
template<class T> class OwnedPointer {
public:
    OwnedPointer() : object(0) {}
    ~OwnedPointer() { delete object; }

private:
    T *object;
};

class Stream {
public:
    virtual ~Stream() {}
};

class BufferStream : public Stream {
};

class ResStream : public BufferStream {
public:
    ResStream(const char *file, int mode);
    virtual ~ResStream();

private:
    unsigned char unknown_04[1052];
};

class DataStream : public Stream {
public:
    enum endian { ENDIAN_0 = 0 };

    DataStream(Stream &stream, endian order);
    int ReadInt();
    void ReadString(GameString &text);

private:
    int unknown_04[3];
};

namespace Structs {

struct WorldDescriptor {
    void read(DataStream &stream) // name inferred
    {
        stream.ReadInt();
        flags = stream.ReadInt();
        stream.ReadString(name);
        stream.ReadString(unknown_08);
        stream.ReadString(unknown_0c);
        unknown_10 = stream.ReadInt();
        stream.ReadString(physicsFile);
    }

    int flags;
    GameString name;
    GameString unknown_08;
    GameString unknown_0c;
    int unknown_10;
    GameString physicsFile;
};

}

class WorldPart : public glitch::scene::ILodChangeCallback, public Structs::WorldDescriptor {
public:
    WorldPart() : unknown_40(0, this), unknown_4c(1, this), unknown_138(false) {}
    virtual ~WorldPart();
    virtual void operator()(unsigned int, unsigned int, unsigned int);

    void LoadGraphicalMap();

    OwnedPointer<IOwned> unknown_1c;
    boost::intrusive_ptr<StreamedMesh> mesh;
    boost::intrusive_ptr<glitch::scene::ISceneNode> node;
    OwnedPointer<IOwned> unknown_28;
    OwnedPointer<IOwned> unknown_2c;
    CCustomResFactory resourceFactory;
    std::vector<void *, GameAllocator<void *> > nodes;
    OnBatchEventCallback unknown_40;
    OnBatchEventCallback unknown_4c;
    GameString unknown_58;
    std::set<SSegmentExt *, std::less<SSegmentExt *>, std::allocator<SSegmentExt *> > unknown_5c;
    std::queue<SSegmentExt *> unknown_74;
    std::queue<SSegmentExt *> unknown_9c;
    std::deque<SSegmentExt *> unknown_c4;
    std::deque<SSegmentExt *> unknown_ec;
    glitch::core::vector3d<float> unknown_114;
    glitch::core::vector3d<float> unknown_120;
    int unknown_12c[3];
    bool unknown_138;
};

class PhysicAttributes {
public:
    static void LoadArrays(const char *file);
    static void InitWorld();
};

class GameObjectManager {
public:
    void initGrid(const glitch::core::rect<float> &area, int columns, int rows);

    static GameObjectManager sGom;
};

class CStreamTextureManager {
public:
    static CStreamTextureManager *Get();

    unsigned char unknown_00[8];
    bool loading;
};

struct PhonePerf {
    unsigned char unknown_00[88];
    unsigned int vertexBufferKilobytes;
};

class Device {
public:
    unsigned char unknown_00[24];
    glitch::scene::CSceneManager *sceneManager;
};

extern PhonePerf *gPhonePerf;
extern boost::intrusive_ptr<glitch::video::IBuffer> gVertexBuffer;

Device *GetDevice();
glitch::video::IVideoDriver *GetVideoDriver();

class World {
public:
    virtual ~World();

    void Load(const char *file);
    void Unload();
    void AddFromDescriptor(const Structs::WorldDescriptor &descriptor, bool spawnPoints);

private:
    unsigned char unknown_04[20];
    unsigned int partCount;
    WorldPart *parts;
    WorldPart *currentPart;
    unsigned char unknown_24[152];
    boost::intrusive_ptr<glitch::scene::ISceneNode> objectRoot;
};

void World::Load(const char *file)
{
    Unload();
    objectRoot = GetDevice()->sceneManager->addEmptySceneNode("empty", GetDevice()->sceneManager->root.get());
    if (!gVertexBuffer) {
        const unsigned int size = gPhonePerf->vertexBufferKilobytes * 1024;
        void *data = GlitchAlloc(size, glitch::memory::EMH_DEFAULT);
        gVertexBuffer = GetVideoDriver()->createBuffer(0, 4, size, data, true);
    }

    ResStream resource(file, 1);
    DataStream stream(resource, DataStream::ENDIAN_0);
    partCount = stream.ReadInt();
    parts = new (SOURCE_FILE, 1188, 2) WorldPart[partCount];
    for (int i = 0; static_cast<unsigned int>(i) < partCount; ++i)
        parts[i].read(stream);

    CStreamTextureManager::Get()->loading = true;
    bool loadPhysics = true;
    for (int i = 0; static_cast<unsigned int>(i) < partCount; ++i) {
        WorldPart &part = parts[i];
        part.LoadGraphicalMap();
        if (loadPhysics && !part.physicsFile.empty()) {
            loadPhysics = false;
            PhysicAttributes::LoadArrays(part.physicsFile.c_str());
        }
    }
    currentPart = parts;
    parts[0].mesh->startStreaming();
    parts[1].mesh->startStreaming();

    const glitch::core::rect<float> area(-150206.078125f, -156975.71875f, 150206.078125f, 150963.078125f);
    GameObjectManager::sGom.initGrid(area, 100, 100);
    PhysicAttributes::InitWorld();
    for (int i = 0; static_cast<unsigned int>(i) < partCount; ++i) {
        if (!parts[i].name.empty())
            AddFromDescriptor(parts[i], true);
    }
}
