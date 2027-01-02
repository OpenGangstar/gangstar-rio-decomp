// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// The unsigned counts, held in signed variables, decide the operand order of the loop comparisons.
// Partial layouts; members named unknown_ have no confirmed use and most other member names are inferred.
// Virtual functions carry the names and parameters of retail's vtables. Return types are not part of those names: they
// are inferred, and void may also stand for an unknown one.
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
namespace scene {
enum E_CULLING_TYPE { EAC_OFF = 0 };
}
}
namespace glitch {
namespace core {
class quaternion;
template <class T> class CMatrix4;
template <class T> class aabbox3d;
template <class T> class vector3d;
}
namespace io {
class IAttributes;
class SAttributeReadWriteOptions;
}
namespace scene {
class CSceneManager;
class ICullingDataConsumer;
class ISceneNodeAnimator;
class ITriangleSelector;
class SRenderTree;
}
}
namespace std {
template <class T, class Traits, class Allocator> class basic_string;
template <class T> class char_traits;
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
    virtual void reset(unsigned int size, void *data, bool own);
    virtual void bindImpl(unsigned int, unsigned int);
    virtual void unbindImpl(unsigned int, unsigned int);
    virtual void mapImpl(unsigned int) const;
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
    virtual void clone() const;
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
virtual void serializeAttributes(io::IAttributes *, io::SAttributeReadWriteOptions *) const;
virtual void deserializeAttributes(io::IAttributes *, io::SAttributeReadWriteOptions *);
virtual ~SceneNodeBase();
virtual bool onRegisterSceneNode(const void *pass);
virtual void onRegisterSceneNodeCompile(const void *pass);
virtual void onAnimate(float time);
virtual void onAnimate(unsigned int);
virtual void onUpdateTime(float time);
virtual void onUpdateTime(unsigned int);
virtual void render(void *pass);
virtual void renderCompile(void *pass);
virtual void getRenderTree(SRenderTree *tree);
virtual unsigned int getRenderVertexCount(void *pass) const;
virtual const char *getName() const;
virtual void setName(const char *name);
virtual void setName(
    const std::basic_string<char, std::char_traits<char>, core::SAllocator<char, memory::EMH_DEFAULT> > &);
virtual const core::aabbox3d<float> &getBoundingBox() const;
virtual core::aabbox3d<float> getTransformedBoundingBox() const;
virtual void getTransformedBoundingBox(const void *, core::aabbox3d<float> &) const;
virtual const core::CMatrix4<float> &getAbsoluteTransformation() const;
virtual void setVisible(bool visible);
virtual bool isVisible(const void *pass) const;
virtual void getCullingData(ICullingDataConsumer &consumer);
virtual int getID() const;
virtual void setID(int id);
virtual const char *getUID() const;
virtual unsigned int getScopeID() const;
virtual void addChild(const boost::intrusive_ptr<ISceneNode> &child);
virtual bool removeChild(const boost::intrusive_ptr<ISceneNode> &child);
virtual void removeAll();
virtual void remove();
virtual void addAnimator(const boost::intrusive_ptr<ISceneNodeAnimator> &animator);
virtual void removeAnimator(const boost::intrusive_ptr<ISceneNodeAnimator> &animator);
virtual void removeAnimators();
virtual void getMaterial(unsigned int) const;
virtual unsigned int getMaterialCount() const;
virtual void getScale() const;
virtual void setScale(const core::vector3d<float> &scale);
virtual const core::quaternion &getRotation() const;
virtual void setRotation(const core::quaternion &rotation);
virtual const core::vector3d<float> &getPosition() const;
virtual void setPosition(const core::vector3d<float> &position);
virtual void setAutomaticCulling(const void *, E_CULLING_TYPE);
virtual E_CULLING_TYPE getAutomaticCulling(const void *pass) const;
virtual void *getUserProperty() const;
virtual const char *getUserPropertyStr() const;
virtual void setTriangleSelector(const boost::intrusive_ptr<ITriangleSelector> &);
virtual void updateAbsolutePositionInternal();
    virtual E_SCENE_NODE_TYPE getType() const;
virtual void clone() const;
virtual void setCameraOffset(float offset);
virtual float getCameraOffset() const;
virtual void setRenderingLayer(int layer);
virtual int getRenderingLayer() const;
virtual void resetTransform(bool);
virtual void setAsShadowCaster(bool);
virtual void onDelete();
virtual void setSceneManager(CSceneManager *);
virtual void onVisibilityChange(bool);
virtual void onChangedSceneManager();
virtual void setMesh(const boost::intrusive_ptr<IMesh> &);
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
