// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// World::Reset() empties the two streamed segments of the world. The parts of Boost's
// unordered map and object pool that it expands follow the Boost of that time.
//
// Retail emits hash_table_data_unique_keys::iterator_base::increment(), object_pool::destroy()
// and similar helpers for other functions of the file and inlines them here late. The "used"
// attributes stand for those other uses.

extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);

void GlitchFree(void *memory);
void yieldToLoader(); // unnamed in retail (0x3873f4); it calls the kernel's memory barrier helper

namespace __gnu_cxx {

template<class Iterator> class __normal_iterator {
public:
    explicit __normal_iterator(const Iterator &i) : _M_current(i) {}

    Iterator operator->() const { return _M_current; }
    __normal_iterator &operator++()
    {
        ++_M_current;
        return *this;
    }
    const Iterator &base() const { return _M_current; }

private:
    Iterator _M_current;
};

template<class Iterator>
inline bool operator!=(const __normal_iterator<Iterator> &left, const __normal_iterator<Iterator> &right)
{
    return left.base() != right.base();
}

}

namespace std {

template<class T> struct equal_to;

template<class First, class Second> struct pair {
    First first;
    Second second;
};

template<class T> struct _Vector_base {
    ~_Vector_base() { _M_deallocate(_M_start); }
    void _M_deallocate(T *memory)
    {
        if (memory)
            GlitchFree(memory);
    }

    T *_M_start;
    T *_M_finish;
    T *_M_end_of_storage;
};

template<class T> class vector : _Vector_base<T> {
public:
    typedef __gnu_cxx::__normal_iterator<T *> iterator;

    __attribute__((used)) ~vector() {}

    iterator begin() { return iterator(this->_M_start); }
    iterator end() { return iterator(this->_M_finish); }
};

}

struct SSegmentExtPtr;
struct ExtraDataHandlingPolicy;
struct GroupExtraDataHandlingPolicy;
struct LodExtraDataHandlingPolicy;

namespace glitch {

namespace memory {

enum E_MEMORY_HINT { MEMORY_HINT_NONE };

}

namespace core {

template<class T, memory::E_MEMORY_HINT Hint> class SAllocator {
public:
    typedef T value_type;
    typedef T *pointer;

    template<class Other> struct rebind {
        typedef SAllocator<Other, Hint> other;
    };
};

}

}

namespace boost {

template<class T> struct hash;

template<class T> class intrusive_ptr {
public:
    T *operator->() const
    {
        if (!px)
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__,
                      "px != 0");
        return px;
    }
    T *get() const { return px; }

private:
    T *px;
};

namespace unordered_detail {

template<class Alloc> struct allocator_pointer {
    typedef typename Alloc::pointer type;
};

template<class Alloc, class T> struct rebind_wrap {
    typedef typename Alloc::template rebind<T>::other type;
};

template<class Alloc> class hash_table_data_unique_keys {
public:
    typedef typename Alloc::value_type value_type;

    struct bucket {
        bucket *next_;
    };

    struct value_base {
        value_type value_;
    };

    struct node : value_base, bucket {
    };

    typedef typename allocator_pointer<typename rebind_wrap<Alloc, bucket>::type>::type link_ptr;

    static node &get_node(typename allocator_pointer<typename rebind_wrap<Alloc, bucket>::type>::type p)
    {
        if (!p)
            __assert2("../../lib/glitch/include/boost/unordered/detail/hash_table_impl.hpp", 321,
                      __PRETTY_FUNCTION__, "p");
        return *static_cast<node *>(p);
    }

    class iterator_base {
    public:
        explicit iterator_base(link_ptr bucket) : bucket_(bucket), node_(bucket->next_) {}

        bool operator!=(const iterator_base &other) const { return node_ != other.node_; }
        link_ptr operator*() const { return node_; }
        __attribute__((used)) void increment()
        {
            if (!bucket_)
                __assert2("../../lib/glitch/include/boost/unordered/detail/hash_table_impl.hpp", 367,
                          __PRETTY_FUNCTION__, "bucket_");
            node_ = node_->next_;
            while (!node_) {
                ++bucket_;
                node_ = bucket_->next_;
            }
        }

    private:
        link_ptr bucket_;
        link_ptr node_;
    };

    iterator_base begin() const { return size_ ? iterator_base(cached_begin_bucket_) : end(); }
    iterator_base end() const { return iterator_base(buckets_ + bucket_count_); }
    void clear()
    {
        link_ptr begin = cached_begin_bucket_;
        link_ptr end = buckets_ + bucket_count_;

        size_ = 0;
        cached_begin_bucket_ = end;
        while (begin != end) {
            clear_bucket(begin);
            ++begin;
        }
    }

private:
    void clear_bucket(link_ptr bucket)
    {
        link_ptr current = bucket->next_;
        bucket->next_ = link_ptr();
        while (current) {
            const link_ptr removed = current;
            current = current->next_;
            GlitchFree(static_cast<node *>(removed));
        }
    }

    unsigned char unknown_00[20];
    link_ptr buckets_;
    unsigned int bucket_count_;
    link_ptr cached_begin_bucket_;
    unsigned int size_;
};

}

template<class Key, class Value, class Hash, class Equal, class Allocator> class unordered_map {
    typedef unordered_detail::hash_table_data_unique_keys<Allocator> data;

public:
    class iterator {
    public:
        explicit iterator(const typename data::iterator_base &base) : base_(base) {}

        std::pair<const Key, Value> *operator->() const { return &data::get_node(*base_).value_; }
        iterator &operator++()
        {
            base_.increment();
            return *this;
        }
        bool operator!=(const iterator &other) const { return base_ != other.base_; }

    private:
        typename data::iterator_base base_;
    };

    iterator begin() { return iterator(table_.begin()); }
    iterator end() { return iterator(table_.end()); }
    void clear() { table_.clear(); }

private:
    data table_;
};

template<class T> class object_pool {
public:
    __attribute__((used)) void destroy(T *chunk)
    {
        chunk->~T();
        ordered_free(chunk);
    }

private:
    static void *&nextof(void *pointer) { return *static_cast<void **>(pointer); }
    static bool greater(void *left, void *right) { return left > right; }
    void *find_prev(void *pointer)
    {
        if (first == 0 || greater(first, pointer))
            return 0;
        void *iterator = first;
        while (true) {
            if (nextof(iterator) == 0 || greater(nextof(iterator), pointer))
                return iterator;
            iterator = nextof(iterator);
        }
    }
    void ordered_free(void *chunk)
    {
        void *const location = find_prev(chunk);
        if (location == 0) {
            nextof(chunk) = first;
            first = chunk;
        } else {
            nextof(chunk) = nextof(location);
            nextof(location) = chunk;
        }
    }

    void *first;
};

}

namespace glitch {

namespace video {

class IBuffer {
public:
    virtual void slot_00();
    virtual void slot_04();
    virtual void slot_08();
    virtual void reset(int size, const void *data, bool discard); // names inferred
};

class IVideoDriver {
public:
    virtual void slot_00();
    virtual void slot_04();
    virtual void slot_08();
    virtual void flush(int count); // names inferred
};

}

class IDevice {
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
    virtual video::IVideoDriver *getVideoDriver(); // name inferred
};

namespace scene {

struct SProactiveMemoryAllocator;

struct SSegmentStreamingInfo {
    unsigned int index; // name inferred
    unsigned char unknown_04[48];
};

template<class T> struct SLod {
    T *extension;
    std::vector<SSegmentStreamingInfo> segments;
};

template<class T, class U> struct SGroupInternal {
    unsigned char unknown_00[32];
    unsigned int lodCount;
    SLod<T> lods[10];
};

template<class T, class Policy, class Allocator> class CStreamedBatchMesh {
public:
    void clearFlush(bool flush);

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
    virtual void slot_68();
    virtual void slot_6c();
    virtual void slot_70();
    virtual void slot_74();
    virtual void slot_78();
    virtual void slot_7c();
    virtual void slot_80();
    virtual void slot_84();
    virtual void removeSegment(unsigned int segment, bool flush);

    unsigned char unknown_04[601];
    bool geometryLoaded; // name inferred
};

}

}

typedef glitch::scene::CStreamedBatchMesh<SSegmentExtPtr, ExtraDataHandlingPolicy,
                                          glitch::scene::SProactiveMemoryAllocator> StreamedBatchMesh;

struct LodExtraDataHandlingPolicy {
    static void unloadExtraData(glitch::scene::SLod<SSegmentExtPtr> &lod, StreamedBatchMesh *mesh);
};

struct GroupExtraDataHandlingPolicy {
    static void unloadExtraData(glitch::scene::SGroupInternal<SSegmentExtPtr, SSegmentExtPtr> &group,
                                StreamedBatchMesh *mesh);
};

namespace glf {

class Thread {
public:
    static void Sleep(unsigned int milliseconds);
};

}

glitch::IDevice *GetDevice();

namespace glitch {

namespace scene {

template<class Mesh, class Segment, class Group, class GroupPolicy, class LodPolicy> class CLODStreaming {
public:
    struct SLODState {
        unsigned char unknown_00[12];
        SGroupInternal<Segment, Group> group;
    };

    // Retail also has a function clear() that passes false for flush.
    void clear(bool flush)
    {
        for (typename StateMap::iterator i = states.begin(); i != states.end(); ++i) {
            unload(*i->second, flush);
            pool.destroy(i->second);
        }
        states.clear();
    }

private:
    typedef boost::unordered_map<unsigned int, SLODState *, boost::hash<unsigned int>, std::equal_to<unsigned int>,
                                 core::SAllocator<std::pair<const unsigned int, SLODState *>,
                                                  memory::MEMORY_HINT_NONE> > StateMap;

    void unload(SLODState &state, bool flush) // name inferred
    {
        SGroupInternal<Segment, Group> &group = state.group;

        for (unsigned int i = 0; i < state.group.lodCount - 1; ++i) {
            for (std::vector<SSegmentStreamingInfo>::iterator segment = state.group.lods[i].segments.begin();
                 segment != state.group.lods[i].segments.end(); ++segment)
                mesh->removeSegment(segment->index, flush);
        }
        for (unsigned int i = 0; i < state.group.lodCount; ++i)
            LodPolicy::unloadExtraData(state.group.lods[i], mesh);
        GroupPolicy::unloadExtraData(group, mesh);
    }

    unsigned char unknown_00[44];
    StateMap states;
    unsigned char unknown_50[12];
    Mesh *mesh;
    unsigned char unknown_60[136];
    boost::object_pool<SLODState> pool;
};

}

}

typedef glitch::scene::CLODStreaming<StreamedBatchMesh, SSegmentExtPtr, SSegmentExtPtr, GroupExtraDataHandlingPolicy,
                                     LodExtraDataHandlingPolicy> SegmentLODStreaming;

// Its virtual function at slot 0x18 is called when the segment is emptied; names inferred.
class SegmentListener {
public:
    virtual void slot_00();
    virtual void slot_04();
    virtual void slot_08();
    virtual void slot_0c();
    virtual void slot_10();
    virtual void slot_14();
    virtual void clear();
};

class SSegmentExt {
public:
    unsigned char unknown_00[32];
    boost::intrusive_ptr<StreamedBatchMesh> mesh;
    unsigned int unknown_24;
    SegmentListener *listener;
    SegmentLODStreaming *streaming;
    unsigned char unknown_30[268];

    __attribute__((used)) bool isGeometryLoaded() const
    {
        const bool loaded = mesh->geometryLoaded;
        yieldToLoader();
        return loaded;
    }
    void waitForGeometry() const;
};

inline void SSegmentExt::waitForGeometry() const
{
    while (!isGeometryLoaded()) {
        GetDevice()->getVideoDriver()->flush(1);
        glf::Thread::Sleep(5);
    }
}

extern boost::intrusive_ptr<glitch::video::IBuffer> gVertexBuffer;

class World {
public:
    void Reset();

private:
    unsigned char unknown_00[28];
    SSegmentExt *segments;
    unsigned char unknown_20[160];
    bool unknown_c0;
    bool unknown_c1;
};

void World::Reset()
{
    SSegmentExt *const streamed[] = { &segments[0], &segments[1] };

    for (int i = 0; i < 2; ++i) {
        SSegmentExt *segment = streamed[i];
        segment->waitForGeometry();
        if (segment->streaming)
            segment->streaming->clear(true);
        if (segment->listener)
            segment->listener->clear();
        if (segment->mesh.get())
            segment->mesh.get()->clearFlush(false);
    }
    gVertexBuffer->reset(0, 0, true);
    unknown_c1 = true;
}
