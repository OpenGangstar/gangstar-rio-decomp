// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// The unsigned counts, held in signed variables, decide the operand order of the loop comparisons.
// Partial layouts; members named unknown_ have no confirmed use and most other member names are inferred.
typedef __SIZE_TYPE__ size_t;

extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);
void GlitchFree(void *memory);
void operator delete(void *memory);

namespace boost {

template <typename T>
class intrusive_ptr {
public:
    intrusive_ptr(T *object) : px(object)
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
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
    T *get() const { return px; }
    T *operator->() const;

private:
    T *px;
};

template <typename T>
inline T *intrusive_ptr<T>::operator->() const
{
    if (!px)
        __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__,
                  "px != 0");
    return px;
}

}

namespace glitch {

namespace memory {
enum E_MEMORY_HINT { EMH_DEFAULT };
}

namespace core {
template <typename T, memory::E_MEMORY_HINT Hint>
class SAllocator {
};
}

// Retail reaches the counter in one step from a virtual base, as for a second base class.
class ReferenceCounter {
public:
    void grab() const { __sync_add_and_fetch(&references, 1); }
    bool drop() const { return __sync_sub_and_fetch(&references, 1) == 0; }

private:
    mutable int references;
};

class IReferenceCounted : public ReferenceCounter {
public:
    virtual ~IReferenceCounted();
    virtual void onZeroReferences();
};

template <typename T>
inline void intrusive_ptr_add_ref(const T *object)
{
    object->grab();
}

inline void intrusive_ptr_release(const IReferenceCounted *object)
{
    if (object->drop()) {
        const_cast<IReferenceCounted *>(object)->onZeroReferences();
        delete object;
    }
}

}

namespace std {

// The engine's vector; only what this file needs.
template <typename T, typename Alloc>
class vector {
public:
    vector() : first(0), last(0), limit(0) {}
    ~vector()
    {
        destroy(first, last);
        if (first)
            GlitchFree(first);
    }
    T *begin() { return first; }
    T *end() { return last; }

private:
    static void destroy(T *from, T *to)
    {
        for (; from != to; ++from)
            from->~T();
    }

    T *first;
    T *last;
    T *limit;
};

}

namespace glitch {
namespace video {

struct SColor {
    unsigned int value;
};

enum E_BUFFER_MAP_ACCESS { EBMA_WRITE = 4 };
enum E_VERTEX_ATTRIBUTE { EVA_COLOR = 18 };

class IBuffer : public IReferenceCounted {
public:
    virtual void slot_0c();
    virtual void slot_10();
    virtual void slot_14();
    virtual void slot_18();
    virtual void unmapImpl();

    void *map(E_BUFFER_MAP_ACCESS access, unsigned int offset = 0, unsigned int size = 0xffffffff);
    // Ends one of up to 31 nested mappings; the last one marks the data as changed.
    void unmap()
    {
        if (static_cast<unsigned int>(mapState & 31) <= 1) {
            if (flags & 64) {
                unmapImpl();
            } else if (static_cast<unsigned int>(mapState) >> 5 > 2 && usage != 4) {
                unsigned int changed = flags & 16 ? 0 : 4;
                unsigned int state = data ? flags | 2 : flags;
                flags = changed | state;
            }
            mapState = 0;
        } else {
            mapState = ((mapState & 31) - 1) | (mapState & ~31);
        }
    }

private:
    void *data;
    unsigned char unknown_0c[13];
    unsigned char usage;
    unsigned char flags;
    unsigned char mapState; // Count in bits 0-4, access in bits 5-7.
};

struct SVertexStream {
    boost::intrusive_ptr<IBuffer> buffer;
    unsigned int offset;
    unsigned short attribute;
    unsigned short valueType;
    unsigned short componentCount;
    unsigned short stride;
};

class CVertexStreams {
public:
    ~CVertexStreams();
    unsigned int getVertexCount() const { return vertexCount; }
    SVertexStream *getStreams() { return reinterpret_cast<SVertexStream *>(this + 1); }
    SVertexStream *getStreamsEnd() { return streamsEnd; }
    SVertexStream *getStream(E_VERTEX_ATTRIBUTE attribute, SVertexStream *begin, SVertexStream *end);
    SVertexStream *getStream(E_VERTEX_ATTRIBUTE attribute)
    {
        return getStream(attribute, getStreams(), streamsEnd);
    }

    mutable int references;

private:
    unsigned int unknown_04;
    unsigned int vertexCount;
    unsigned int unknown_0c;
    SVertexStream *streamsEnd;
};

inline void intrusive_ptr_add_ref(const CVertexStreams *streams)
{
    __sync_add_and_fetch(&streams->references, 1);
}

inline void intrusive_ptr_release(const CVertexStreams *streams)
{
    if (__sync_sub_and_fetch(&streams->references, 1) == 0) {
        streams->~CVertexStreams();
        ::operator delete(const_cast<CVertexStreams *>(streams));
    }
}

// Keeps a buffer mapped while it is in scope.
class ScopedBufferMap {
public:
    ScopedBufferMap(const boost::intrusive_ptr<IBuffer> &source, E_BUFFER_MAP_ACCESS access)
        : buffer(source), data(source->map(access))
    {
    }
    ~ScopedBufferMap()
    {
        if (data)
            buffer->unmap();
    }
    char *get() const { return static_cast<char *>(data); }

private:
    boost::intrusive_ptr<IBuffer> buffer;
    void *data;
};

}

namespace scene {

enum E_SCENE_NODE_TYPE {
    ESNT_DAEN = 0x6e656164, // 'daen'
    ESNT_DAER = 0x72656164, // 'daer'
    ESNT_DAEM = 0x6d656164, // 'daem'
    ESNT_DAES = 0x73656164, // 'daes'
    ESNT_DAE_UPPER_M = 0x4d656164 // 'daeM'
};

class CMeshBuffer : public IReferenceCounted {
public:
    const boost::intrusive_ptr<video::CVertexStreams> &getVertexStreams() const { return vertexStreams; }

private:
    boost::intrusive_ptr<video::CVertexStreams> vertexStreams;
};

class IMesh : public IReferenceCounted {
public:
    virtual void slot_0c();
    virtual unsigned int getMeshBufferCount() const;
    virtual boost::intrusive_ptr<CMeshBuffer> getMeshBuffer(unsigned int index) const;
};

class ISceneNode;
typedef std::vector<boost::intrusive_ptr<ISceneNode>,
                    core::SAllocator<boost::intrusive_ptr<ISceneNode>, memory::EMH_DEFAULT> >
    SceneNodeList;

// Name unknown: a first base with virtual functions of its own.
class SceneNodeBase {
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
virtual void unknown_90();
virtual void unknown_94();
virtual void unknown_98();
virtual void unknown_9c();
virtual void unknown_a0();
virtual void unknown_a4();
virtual void unknown_a8();
virtual void unknown_ac();
virtual void unknown_b0();
virtual void unknown_b4();
virtual void unknown_b8();
virtual void unknown_bc();
virtual void unknown_c0();
    virtual E_SCENE_NODE_TYPE getType() const;
virtual void unknown_c8();
virtual void unknown_cc();
virtual void unknown_d0();
virtual void unknown_d4();
virtual void unknown_d8();
virtual void unknown_dc();
virtual void unknown_e0();
virtual void unknown_e4();
virtual void unknown_e8();
virtual void unknown_ec();
virtual void unknown_f0();
virtual void unknown_f4();
    virtual boost::intrusive_ptr<IMesh> getMesh();
};

class ISceneNode : public SceneNodeBase, public virtual IReferenceCounted {
public:
    void getSceneNodesFromType(E_SCENE_NODE_TYPE type, SceneNodeList &nodes);
};

}
}

void OverrideVertexColor(boost::intrusive_ptr<glitch::scene::IMesh> mesh, int index,
                         const glitch::video::SColor &color)
{
    boost::intrusive_ptr<glitch::video::CVertexStreams> streams = mesh->getMeshBuffer(index)->getVertexStreams();
    glitch::video::SVertexStream *stream = streams->getStream(glitch::video::EVA_COLOR);
    if (stream != streams->getStreamsEnd()) {
        glitch::video::ScopedBufferMap map(streams->getStreams()->buffer, glitch::video::EBMA_WRITE);
        char *vertex = map.get() + stream->offset;
        const int count = streams->getVertexCount();
        for (int i = 0; i < count; ++i) {
            *reinterpret_cast<glitch::video::SColor *>(vertex) = color;
            vertex += stream->stride;
        }
    }
}

// Colors every mesh of the node, or of the mesh nodes below a root node.
void OverrideVertexColor(glitch::scene::ISceneNode *node, const glitch::video::SColor &color)
{
    const glitch::scene::E_SCENE_NODE_TYPE type = node->getType();
    if (type == glitch::scene::ESNT_DAER || type == glitch::scene::ESNT_DAEN) {
        glitch::scene::SceneNodeList nodes;
        node->getSceneNodesFromType(glitch::scene::ESNT_DAEM, nodes);
        boost::intrusive_ptr<glitch::scene::ISceneNode> *it = nodes.begin();
        boost::intrusive_ptr<glitch::scene::ISceneNode> *const end = nodes.end();
        while (end != it) {
            boost::intrusive_ptr<glitch::scene::ISceneNode> child = *it++;
            OverrideVertexColor(child.get(), color);
        }
    } else if (type == glitch::scene::ESNT_DAEM || type == glitch::scene::ESNT_DAES ||
               type == glitch::scene::ESNT_DAE_UPPER_M) {
        boost::intrusive_ptr<glitch::scene::IMesh> mesh = node->getMesh();
        const int count = mesh->getMeshBufferCount();
        for (int i = 0; i < count; ++i)
            OverrideVertexColor(mesh, i, color);
    }
}
