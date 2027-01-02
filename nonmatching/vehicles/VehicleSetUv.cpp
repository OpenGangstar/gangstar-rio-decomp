// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Does not match yet: 1,808 bytes, retail 1,776. Only the order of the blocks differs in substance, together with an
// index masked with "and #255" in retail and with uxtb here. Six attempts made, so the limit is reached.
//
// Two facts were wrong before and are right now: the mesh is released by a call of
// glitch::intrusive_ptr_release(const IReferenceCounted *), and commitMapped is at +0x1c in the virtual table.
//
// From the block frequencies: retail places out of line, in this order, the release of the mapped buffer, the last
// unmap of each buffer, the call of lrand48 and the calls of commitMapped. The compiler sorts by falling frequency, and
// keeps the release in line as long as its probability is above one third. A release that is expanded directly from
// a function with an early return, and an unmap with if and else, give 182 for the release and 170 for the unmap, which
// is the order in retail; the block of lrand48 has 261, because a call is predicted at 29%. It would have to be below
// the unmap. Helpers for the index give 351, pointer tests expanded early leave it at 261. Masks written as & 0xff on
// int or unsigned int all become uxtb. releaseObject is an inferred helper.
// Round 10, idea of late inlining: used on unmap, getStream, getStreams and the release overloads, an instance of
// SMapBuffer and an unsigned char index, alone and in pairs (45 variants), all give 1,808 bytes.
//
// Round 25, six attempts (44, 16, 39, 10, 45 and 32 variants): 1,776 bytes as in retail, 42 words differ. The notes above describe the
// previous draft; the order of the blocks had one cause, the place of the work. Retail's cold blocks show that the part behind the search for the
// node is rare, so the work stands inside the loop over the names and returns there. The index counts from 0 and gets its 2
// in the call of getStream(), which gives "and #255". The explicit instances of operator-> are stand-ins for the other users in
// retail's Vehicle.cpp: GCC expands them late, and their assertions become likelier. An early or late helper for the index and
// other forms of unmap() and of the releases change nothing useful.
// Left are two places. The first assertion for buffer->streams (+0x414) is placed later here: it has 125, and the block for
// the second name 154. And the assertions of the two unmap() calls are exchanged (+0x5ac). Not tried yet: buffer->streams-> for both
// the vertex count and the stream count, as in the sibling project, in place of the pointer. Two assertions would join there.
//
// Round 26, six attempts (13, 2, 7, 10, 9 and 32 variants): still 42 words in the same two places. buffer->streams-> for both counts is used
// now, as in the sibling project. It gives the same bytes, and the explicit instance of operator-> for CVertexStreams is not needed any more.
// The two assertions do not join: GCC removes the second test, because the first read already proves that the pointer is not null.
// None of these changes the frequencies of the two places: getters for the streams or for the counts (early or late), the other order of the
// counts, mapBuffer() and unmapBuffer() of the stream (early or late), a late destructor of the mapping, and other forms of the vertex loop.
// "continue" for a missing node makes the whole work rare (1,812 bytes). Of all 32 sets of instances of operator-> the one for
// ISceneNode alone is the smallest with 42 words.
// According to blockheap.py retail needs both of these: the first assertion for buffer->streams at 155 or more in place of 125 (a plain
// pointer test without the prediction for an early return would give 185), and the assertion of the first unmap() one step above
// that of the second one (both 64). Retail's assertion texts
// name the types of operator->: the mesh buffer is a glitch::scene::CMeshBuffer, which is corrected here (was IMeshBuffer).

#define VEHICLE_CALLS_NODE_RELEASE
#include "../../src/game/vehicles/Vehicle.h"

namespace glitch {
__attribute__((used)) inline void releaseObject(const IReferenceCounted *object)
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

template glitch::scene::ISceneNode *boost::intrusive_ptr<glitch::scene::ISceneNode >::operator->() const;
void Vehicle::SetUv(bool random)
{
    const char *const names[] = {"car_body-mesh-morpher-skin", "car_body-mesh-morpher", "car_body-mesh"};
for (int i = 0; i < 3; ++i) {
ISceneNode *const node = sceneNode->getSceneNodeFromUID(names[i]).get();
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
return;
}
}
}
