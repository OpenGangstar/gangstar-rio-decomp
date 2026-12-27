// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Builds the vertex streams of the sky and city meshes.

extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);
extern "C" void *memcpy(void *destination, const void *source, unsigned int size);

void *CustomAlloc(unsigned int size, const char *file, int line, int type);

namespace glitch {

class IReferenceCounted;

void intrusive_ptr_release(const IReferenceCounted *object);
void atomicAdd(volatile int *value, int change); // unnamed in retail

class IReferenceCounted {
public:
    virtual ~IReferenceCounted();
    virtual void onDelete();

    mutable int references;
};

inline void intrusive_ptr_add_ref(const IReferenceCounted *object)
{
    atomicAdd(&object->references, 1);
}

}

namespace boost {

template<class T> class intrusive_ptr {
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
    intrusive_ptr &operator=(const intrusive_ptr &other)
    {
        intrusive_ptr(other).swap(*this);
        return *this;
    }

    T *get() const { return px; }
    T *operator->() const;

private:
    void swap(intrusive_ptr &other)
    {
        T *object = px;
        px = other.px;
        other.px = object;
    }

    T *px;
};

template<class T> inline T *intrusive_ptr<T>::operator->() const
{
    if (!px)
        __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__, "px != 0");
    return px;
}

}

namespace glitch {

namespace video {

enum E_BUFFER_MAP_ACCESS { EBMA_WRITE = 4 };

class IBuffer : public IReferenceCounted {
public:
    virtual void reset(unsigned int size, void *data, bool ownsData); // name inferred
    void refresh();                                                   // unnamed in retail
};

struct SMapBufferWrite {
    SMapBufferWrite(const boost::intrusive_ptr<IBuffer> &buffer, E_BUFFER_MAP_ACCESS access);
    ~SMapBufferWrite();

    void *unknown_00;
    void *data;
};

// Where one attribute of a vertex is stored.
struct SVertexStreamData {
    SVertexStreamData(const boost::intrusive_ptr<IBuffer> &buffer, unsigned int offset, unsigned short valueType,
                      unsigned short componentCount, unsigned short stride)
        : buffer(buffer), offset(offset), valueType(valueType), componentCount(componentCount), stride(stride)
    {
    }

    boost::intrusive_ptr<IBuffer> buffer;
    unsigned int offset;
    unsigned short valueType;
    unsigned short componentCount;
    unsigned short stride;
};

struct SVertexStream {
    boost::intrusive_ptr<IBuffer> buffer;
    unsigned int offset;
    unsigned short attribute;
    unsigned short valueType;
    unsigned short componentCount;
    unsigned short stride;
};

// A vertex stream object together with the streams behind it.
struct SVertexStreamArray {
    unsigned char header[20];
    SVertexStream streams[1];
};

class CVertexStreams : public IReferenceCounted {
public:
    static boost::intrusive_ptr<CVertexStreams> allocate(unsigned int attributes);

    unsigned int getStreamCount() const { return streamCount; }
    SVertexStream *getStreams() { return reinterpret_cast<SVertexStream *>(this + 1); }
    const SVertexStreamArray *getLayout() const { return reinterpret_cast<const SVertexStreamArray *>(this); }

    void setStream(unsigned int index, const SVertexStreamData &data) { setStream(getStreams() + index, data); }
    void setStream(SVertexStream *stream, const SVertexStreamData &data)
    {
        stream->buffer = data.buffer;
        stream->offset = data.offset;
        stream->valueType = data.valueType;
        stream->componentCount = data.componentCount;
        stream->stride = data.stride;
        updateHomogeneityInternal(false);
    }

    unsigned int vertexCount;

private:
    void updateHomogeneityInternal(bool unknown_1);

    unsigned char unknown_0c;
    unsigned char streamCount;
    unsigned char unknown_0e[2];
    SVertexStream *streamsEnd;
    // The streams follow the object.
};

}

}

// The order of the members follows from the offsets of the streams.
struct vertex {
    float position[3];
    float normal[3];
    unsigned char color[4];
    float textureCoordinates[2];
};

// The library instantiates this member in the same file; that fixes the order of the assertions.
template glitch::video::IBuffer *boost::intrusive_ptr<glitch::video::IBuffer>::operator->() const;

// Points each stream at its field of the vertex and fills the buffer with a copy of the vertices. The second parameter
// is not used.
boost::intrusive_ptr<glitch::video::CVertexStreams> createVertexStreams(
    unsigned int attributes, unsigned int, unsigned int vertexCount, vertex *vertices,
    boost::intrusive_ptr<glitch::video::IBuffer> &buffer)
{
    using namespace glitch::video;
    boost::intrusive_ptr<CVertexStreams> streams = CVertexStreams::allocate(attributes);
    const SVertexStream *stream = streams->getStreams();
    for (unsigned int i = 0; i < streams->getStreamCount(); ++i, ++stream) {
        switch (stream->attribute) {
        case 0:
            streams->setStream(i, SVertexStreamData(buffer, 0, 6, 3, sizeof(vertex)));
            break;
        case 1:
            streams->setStream(i, SVertexStreamData(buffer, 28, 6, 2, sizeof(vertex)));
            break;
        case 17:
            streams->setStream(i, SVertexStreamData(buffer, 12, 6, 3, sizeof(vertex)));
            break;
        case 18:
            streams->setStream(i, SVertexStreamData(buffer, 24, 1, 4, sizeof(vertex)));
            break;
        }
    }
    streams->vertexCount = vertexCount;
    const unsigned int size = vertexCount * sizeof(vertex);
    void *data = CustomAlloc(size, "e:\\HRP\\GangstarRio\\project_vs2008/../sources/Game/GLitchExtensions/"
                                   "CustomSkyBoxSceneNode.cpp", 158, 2);
    buffer->reset(size, data, true);
    {
        SMapBufferWrite mapping(buffer, EBMA_WRITE);
        memcpy(mapping.data, vertices, size);
    }
    buffer->refresh();
    return streams;
}
