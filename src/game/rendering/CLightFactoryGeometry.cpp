// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Adapted from gangstar-mv-decomp, src/game/rendering/CGameFactory.cpp. Kept apart from
// CLightFactory.cpp because it needs the vertex stream declarations. The slot order of the
// factory classes is not modelled. Members without a retail name are inferred.

extern "C" {
void __assert2(const char *file, int line, const char *function, const char *expression);
char *strstr(const char *text, const char *pattern);
}

void *CustomAlloc(unsigned int size, const char *file, int line, int type);

// The parts of boost's intrusive_ptr that this file uses. Its checked operator->
// reports the original header path.
namespace boost {

template <class T> class intrusive_ptr {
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
    intrusive_ptr &operator=(const intrusive_ptr &other);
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

}

namespace glitch {

class IReferenceCounted {
public:
    virtual ~IReferenceCounted();

    mutable int referenceCount;
};

inline void intrusive_ptr_add_ref(const IReferenceCounted *object)
{
    __sync_add_and_fetch(&object->referenceCount, 1);
}
void intrusive_ptr_release(const IReferenceCounted *object);

namespace core {

template <class T> class vector2d {
public:
    vector2d(T x, T y) : X(x), Y(y) {}
    vector2d(const vector2d &other) : X(other.X), Y(other.Y) {}
    vector2d &operator=(const vector2d &other)
    {
        X = other.X;
        Y = other.Y;
        return *this;
    }

    T X;
    T Y;
};

typedef vector2d<float> vector2df;

}

namespace video {

enum E_BUFFER_MAP_ACCESS { EBMA_READ = 3, EBMA_WRITE = 4 };

class IBuffer : public IReferenceCounted {
public:
    virtual void unknown_slot_08();
    virtual void reset(unsigned int size, void *data, bool own);

    void *map(E_BUFFER_MAP_ACCESS access, unsigned int offset = 0, unsigned int size = 0xffffffff);
    void unmap() const;
};

class SMapBufferWrite {
public:
    SMapBufferWrite(const boost::intrusive_ptr<IBuffer> &buffer, E_BUFFER_MAP_ACCESS access);
    ~SMapBufferWrite();
    void *get() const { return data; }

private:
    boost::intrusive_ptr<IBuffer> buffer;
    void *data;
};

namespace detail {

struct SVertexAttributeTypeInspection {
    static const unsigned char ValueTypeSize[];
};

}

struct SVertexStream {
    template <class T> const T &getElement(const void *data, unsigned int index) const
    {
        return *reinterpret_cast<const T *>(static_cast<const char *>(data) + index * stride);
    }

    boost::intrusive_ptr<IBuffer> buffer;
    unsigned int offset;
    unsigned short unknown_08;
    unsigned short valueType;
    unsigned short componentCount;
    unsigned short stride;
};

// Maps the data of one vertex stream. unmap() can end the mapping before the end of the scope.
template <E_BUFFER_MAP_ACCESS Access> class SMapVertexStream {
public:
    explicit SMapVertexStream(const SVertexStream *stream)
        : stream(stream), data(static_cast<unsigned char *>(stream->buffer->map(Access)) + stream->offset)
    {
    }
    ~SMapVertexStream() { unmap(); }
    void unmap()
    {
        if (data) {
            stream->buffer->unmap();
            data = 0;
        }
    }
    const void *get() const { return data; }

private:
    const SVertexStream *stream;
    unsigned char *data;
};

struct SVertexStreamData {
    SVertexStreamData(const boost::intrusive_ptr<IBuffer> &buffer, unsigned int offset, unsigned int valueType,
                      unsigned short componentCount, unsigned short stride)
        : buffer(buffer), offset(offset), valueType(valueType), componentCount(componentCount), stride(stride)
    {
    }

    boost::intrusive_ptr<IBuffer> buffer;
    unsigned int offset;
    unsigned int valueType;
    unsigned short componentCount;
    unsigned short stride;
};

class CVertexStreams {
public:
    void updateHomogeneityInternal(bool force);
    void setStream(unsigned int index, const SVertexStreamData &data)
    {
        SVertexStream &stream = getStreams()[index];
        stream.buffer = data.buffer;
        stream.offset = data.offset;
        stream.valueType = data.valueType;
        stream.componentCount = data.componentCount;
        stream.stride = data.stride;
        updateHomogeneityInternal(false);
    }
    // The streams are stored behind the object.
    SVertexStream *getStreams() { return reinterpret_cast<SVertexStream *>(this + 1); }

    int referenceCount;
    unsigned int unknown_04;
    unsigned int vertexCount;
    unsigned char streamCount;
    unsigned char unknown_0d[7];
};

class IVideoDriver {
public:
    virtual void unknown_slot_00(); virtual void unknown_slot_04(); virtual void unknown_slot_08();
    virtual void unknown_slot_0c(); virtual void unknown_slot_10(); virtual void unknown_slot_14();
    virtual void unknown_slot_18(); virtual void unknown_slot_1c(); virtual void unknown_slot_20();
    virtual void unknown_slot_24(); virtual void unknown_slot_28(); virtual void unknown_slot_2c();
    virtual void unknown_slot_30(); virtual void unknown_slot_34(); virtual void unknown_slot_38();
    virtual void unknown_slot_3c(); virtual void unknown_slot_40(); virtual void unknown_slot_44();
    virtual void unknown_slot_48(); virtual void unknown_slot_4c(); virtual void unknown_slot_50();
    virtual void unknown_slot_54();
    virtual boost::intrusive_ptr<IBuffer> createBuffer(int type, int usage, unsigned int size, void *data, bool own);
};

}

namespace scene {

class CMeshBuffer : public IReferenceCounted {
public:
    const boost::intrusive_ptr<video::CVertexStreams> &getVertexStreams() const { return vertexStreams; }

private:
    boost::intrusive_ptr<video::CVertexStreams> vertexStreams;
};

}

namespace collada {

class CColladaDatabase;

struct SGeometry {
    int unknown_00;
    const char *name;
};

class CMesh : public IReferenceCounted {
public:
    virtual void unknown_slot_08();
    virtual void unknown_slot_0c();
    virtual void unknown_slot_10();
    virtual boost::intrusive_ptr<scene::CMeshBuffer> getMeshBuffer(unsigned int index) const;
};

class CColladaFactory {
public:
    virtual ~CColladaFactory();
    virtual boost::intrusive_ptr<CMesh> createGeometry(const CColladaDatabase &database, video::IVideoDriver *driver,
                                                       SGeometry *geometry);
};

}
}

// Instantiated elsewhere: this gives the block order of retail for the assertions.
namespace boost {
extern template glitch::video::IBuffer *intrusive_ptr<glitch::video::IBuffer>::operator->() const;
extern template glitch::video::CVertexStreams *intrusive_ptr<glitch::video::CVertexStreams>::operator->() const;
extern template glitch::scene::CMeshBuffer *intrusive_ptr<glitch::scene::CMeshBuffer>::operator->() const;
}

glitch::video::IVideoDriver *GetVideoDriver();

class CLightFactory : public glitch::collada::CColladaFactory {
public:
    virtual ~CLightFactory();
    virtual boost::intrusive_ptr<glitch::collada::CMesh> createGeometry(const glitch::collada::CColladaDatabase &database,
                                                                        glitch::video::IVideoDriver *driver,
                                                                        glitch::collada::SGeometry *geometry);
};

// Geometry whose name contains "car_body" gets its own copy of vertex stream 1 of mesh buffer 0:
// the first two floats of each vertex, packed in a new driver buffer.
boost::intrusive_ptr<glitch::collada::CMesh> CLightFactory::createGeometry(
    const glitch::collada::CColladaDatabase &database, glitch::video::IVideoDriver *driver,
    glitch::collada::SGeometry *geometry)
{
    using namespace glitch::video;
    boost::intrusive_ptr<glitch::collada::CMesh> mesh =
        glitch::collada::CColladaFactory::createGeometry(database, driver, geometry);
    if (strstr(geometry->name, "car_body")) {
        boost::intrusive_ptr<glitch::scene::CMeshBuffer> meshBuffer = mesh->getMeshBuffer(0);
        const glitch::scene::CMeshBuffer *const buffer = meshBuffer.operator->();
        const boost::intrusive_ptr<CVertexStreams> &streams = buffer->getVertexStreams();
        if (streams->streamCount > 1) {
            SVertexStream *stream = &streams.get()->getStreams()[1];
            const int vertexCount = streams.get()->vertexCount;
            const unsigned short valueType = stream->valueType;
            const unsigned int typeSize = detail::SVertexAttributeTypeInspection::ValueTypeSize[valueType];
            const unsigned short componentCount = stream->componentCount;
            const unsigned int size = vertexCount * componentCount * typeSize;
            const unsigned int stride = componentCount * typeSize;
            SMapVertexStream<EBMA_READ> source(stream);
            boost::intrusive_ptr<IBuffer> copy = GetVideoDriver()->createBuffer(0, 0, 0, 0, true);
            copy->reset(size, CustomAlloc(size, "e:\\HRP\\GangstarRio\\project_vs2008/../sources/Utils/CGameFactory.cpp", 293, 2),
                        true);
            SMapBufferWrite mapping(copy, EBMA_WRITE);
            glitch::core::vector2df *destination = static_cast<glitch::core::vector2df *>(mapping.get());
            for (int vertex = 0; vertex < vertexCount; ++vertex)
                destination[vertex] = stream->getElement<glitch::core::vector2df>(source.get(), vertex);
            source.unmap();
            const SVertexStreamData data(copy, 0, valueType, componentCount, stride);
            buffer->getVertexStreams()->setStream(1, data);
        }
    }
    return mesh;
}
