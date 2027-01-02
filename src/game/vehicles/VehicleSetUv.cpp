// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#define VEHICLE_CALLS_NODE_RELEASE
#include "Vehicle.h"

namespace glitch {
// The name is inferred. Retail expands the release of these three types and calls it for the others.
inline void releaseObject(const IReferenceCounted *object)
{
    if (object->release()) {
        object->onRelease();
        delete object;
    }
}

namespace scene {
inline void intrusive_ptr_release(const ISceneNode *node)
{
    releaseObject(node);
}
}
}

namespace glitch {
namespace video {
enum E_BUFFER_MAP_ACCESS { EBMA_READ = 3, EBMA_WRITE = 4 };

class IBuffer : public IReferenceCounted {
public:
    virtual void slot_08();
    virtual void slot_0c();
    virtual void slot_10();
    virtual void slot_14();
    virtual void commitMapped();  // name from the sibling projects

    void *map(E_BUFFER_MAP_ACCESS access, unsigned int offset = 0, unsigned int size = 0xffffffff);
    void unmap()
    {
        const unsigned int count = mapState & 0x1f;
        if (count > 1) {
            mapState = (mapState & ~0x1f) | (count - 1);
            return;
        }
        if (flags & 0x40)
            commitMapped();
        else if (static_cast<unsigned int>(mapState) >> 5 > 2 && usage != 4) {
            const unsigned char bit = (flags & 0x10) ? 0 : 4;
            if (data)
                flags = bit | flags | 2;
            else
                flags = bit | flags;
        }
        mapState = 0;
    }

private:
    void *data;
    unsigned char unknown_0c[13];
    unsigned char usage;
    unsigned char flags;
    unsigned char mapState;  // the low five bits count the maps, the high three hold the access
};

// Maps a buffer for the lifetime of the object.
template <E_BUFFER_MAP_ACCESS Access> class SMapBuffer {
public:
    explicit SMapBuffer(const boost::intrusive_ptr<IBuffer> &source) : buffer(source), data(source->map(Access)) {}
    ~SMapBuffer()
    {
        if (data)
            buffer->unmap();
    }
    void *get() const { return data; }

private:
    boost::intrusive_ptr<IBuffer> buffer;
    void *data;
};

struct SVertexStream {
    template <class T> const T &getElement(const void *elements, unsigned int index) const
    {
        return *reinterpret_cast<const T *>(static_cast<const char *>(elements) + index * stride);
    }

    boost::intrusive_ptr<IBuffer> buffer;
    unsigned int offset;
    unsigned short attribute;
    unsigned short valueType;
    unsigned short componentCount;
    unsigned short stride;
};

class CVertexStreams {
public:
    SVertexStream *getStreams() { return reinterpret_cast<SVertexStream *>(this + 1); }
    SVertexStream *getStream(unsigned char index) { return getStreams() + index; }

    int references;
    unsigned int unknown_04;
    unsigned int vertexCount;
    unsigned char streamCount;
    unsigned char unknown_0d[7];
};

inline void intrusive_ptr_release(const IBuffer *object)
{
    releaseObject(object);
}
void intrusive_ptr_add_ref(const CVertexStreams *streams);
void intrusive_ptr_release(const CVertexStreams *streams);
}

namespace scene {
class CMeshBuffer : public IReferenceCounted {
public:
    boost::intrusive_ptr<video::CVertexStreams> streams;
};

inline void intrusive_ptr_release(const CMeshBuffer *object)
{
    releaseObject(object);
}

class IMesh : public IReferenceCounted {
public:
    virtual void slot_0c();
    virtual int getMeshBufferCount() const;
    virtual boost::intrusive_ptr<CMeshBuffer> getMeshBuffer(int index) const;
};
}
}

// Stand-in for the other users of this pointer type in retail's Vehicle.cpp. GCC expands its members late then, which decides
// the order of the assertions.
template class boost::intrusive_ptr<glitch::scene::ISceneNode>;

// Copies the texture coordinates of vertex stream 2, or of a random stream from there on, to stream 1 of the car body.
void Vehicle::SetUv(bool random)
{
    const char *const names[] = {"car_body-mesh-morpher-skin", "car_body-mesh-morpher", "car_body-mesh"};
    for (int name = 0; name < 3; ++name) {
        ISceneNode *const node = sceneNode->getSceneNodeFromUID(names[name]).get();
        if (node) {
            boost::intrusive_ptr<glitch::scene::IMesh> mesh = node->getMesh();
            for (int i = mesh->getMeshBufferCount(); --i >= 0;) {
                boost::intrusive_ptr<glitch::scene::CMeshBuffer> held = mesh->getMeshBuffer(i);
                glitch::scene::CMeshBuffer *const buffer = held.operator->();
                const unsigned int vertexCount = buffer->streams->vertexCount;
                const unsigned char streamCount = buffer->streams->streamCount;
                if (streamCount > 1) {
                    int index = 0;
                    if (random)
                        index = static_cast<unsigned int>(lrand48()) % (streamCount - 1);
                    glitch::video::SVertexStream *stream = buffer->streams->getStream(index + 2);
                    unsigned char *source =
                        static_cast<unsigned char *>(stream->buffer->map(glitch::video::EBMA_READ)) + stream->offset;
                    {
                        glitch::video::SMapBuffer<glitch::video::EBMA_WRITE> mapping(buffer->streams->getStream(1)->buffer);
                        b2Vec2 *coordinates = static_cast<b2Vec2 *>(mapping.get());
                        for (int vertex = 0; vertex < vertexCount; ++vertex) {
                            b2Vec2 &target = coordinates[vertex];
                            const b2Vec2 &value = stream->getElement<b2Vec2>(source, vertex);
                            target.x = value.x;
                            target.y = value.y;
                        }
                    }
                    if (source)
                        stream->buffer->unmap();
                }
            }
            return;
        }
    }
}
