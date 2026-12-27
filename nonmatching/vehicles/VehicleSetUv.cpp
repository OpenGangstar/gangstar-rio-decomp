// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Vehicle::SetUv is 1,808 bytes, retail 1,776. The instructions agree up to the block order: retail keeps the
// lrand48 block and the release of the mapped buffer after the loop, and masks the index with and #255
// where this source gives uxtb.

#include "../../src/game/vehicles/Vehicle.h"

extern "C" long lrand48();

namespace glitch {
namespace video {
enum E_BUFFER_MAP_ACCESS { EBMA_READ = 3, EBMA_WRITE = 4 };

class IBuffer : public IReferenceCounted {
public:
    virtual void slot_08();
    virtual void slot_0c();
    virtual void slot_10();
    virtual void slot_14();
    virtual void slot_18();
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
        else if (static_cast<unsigned int>(mapState) >> 5 > 2 && usage != 4)
        {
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

void intrusive_ptr_add_ref(const CVertexStreams *streams);
void intrusive_ptr_release(const CVertexStreams *streams);
}

namespace scene {
class IMeshBuffer : public IReferenceCounted {
public:
    boost::intrusive_ptr<video::CVertexStreams> streams;
};

void intrusive_ptr_release(const IMesh *mesh);

class IMesh : public IReferenceCounted {
public:
    virtual void slot_0c();
    virtual int getMeshBufferCount() const;
    virtual boost::intrusive_ptr<IMeshBuffer> getMeshBuffer(int index) const;
};
}
}

static inline void measure(const glitch::video::CVertexStreams &s, unsigned int &v, unsigned char &c) { v = s.vertexCount; c = s.streamCount; }
void Vehicle::SetUv(bool random)
{
    const char *const names[] = {"car_body-mesh-morpher-skin", "car_body-mesh-morpher", "car_body-mesh"};
    ISceneNode *node = 0;
    for (int i = 0; i < 3; ++i) {
        node = sceneNode->getSceneNodeFromUID(names[i]).get();
        if (node)
            break;
    }
    if (!node)
        return;

    boost::intrusive_ptr<glitch::scene::IMesh> mesh = node->getMesh();
    for (int i = mesh->getMeshBufferCount(); --i >= 0;) {
        boost::intrusive_ptr<glitch::scene::IMeshBuffer> held = mesh->getMeshBuffer(i);
        glitch::scene::IMeshBuffer *const buffer = held.operator->();
        const glitch::video::CVertexStreams *const streams = buffer->streams.operator->();
        const unsigned int vertexCount = streams->vertexCount;
        const unsigned char streamCount = streams->streamCount;
        if (streamCount > 1) {
            int index = 2;
            if (random)
                index = static_cast<unsigned int>(lrand48()) % (streamCount - 1) + 2;
            glitch::video::SVertexStream *stream = buffer->streams->getStream(index);
            unsigned char *source =
                static_cast<unsigned char *>(stream->buffer->map(glitch::video::EBMA_READ)) + stream->offset;
            {
                glitch::video::SMapBuffer<glitch::video::EBMA_WRITE> mapping(buffer->streams->getStream(1)->buffer);
                b2Vec2 *coordinates = static_cast<b2Vec2 *>(mapping.get());
                for (int vertex = 0; vertex < vertexCount; ++vertex)
                {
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
}
