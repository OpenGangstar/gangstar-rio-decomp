// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Stores the extra data of a batch segment. Members without a known name are called unknown.
namespace boost {
template <class T> class intrusive_ptr {
public:
    T *get() const { return pointer; }

private:
    T *pointer;
};
}

namespace glitch {
namespace io {
class IWriteFile;
}

namespace scene {
class ISegmentedMesh;
struct SProactiveMemoryAllocator;
template <class Extra, class Policy, class Allocator> class CStreamedBatchMesh;

template <class Extra> struct SBatchMeshSegmentInternal {
    Extra extra;
};

template <class Extra> struct SStreamBatchSegmentInternal {
    Extra extra;
};
}
}

struct SSegmentExt {
    unsigned char unknown_00[20];
    unsigned int segment;
};

struct SSegmentExtPtr {
    SSegmentExt *pointer;
};

extern int gNumSegExt;

class WriteStream {
public:
    explicit WriteStream(bool swapBytes) : swapBytes(swapBytes) {}
    virtual int write(const void *data, unsigned int size) = 0;

protected:
    bool swapBytes;
};

class WriteFileStream : public WriteStream {
public:
    WriteFileStream(glitch::io::IWriteFile *file, bool swapBytes) : WriteStream(swapBytes), written(0), file(file) {}
    virtual int write(const void *data, unsigned int size);

    int written;

private:
    glitch::io::IWriteFile *file;
};

class ReadStream {
public:
    virtual int read(void *data, unsigned int size) = 0;
};

class ReadBufferStream : public ReadStream {
public:
    ReadBufferStream(const void *mesh, bool swapBytes, const void *buffer)
        : mesh(mesh), swapBytes(swapBytes), position(0), buffer(buffer)
    {
    }
    virtual int read(void *data, unsigned int size);

    const void *mesh; // the policy passes its mesh here
    bool swapBytes;
    int position;
    const void *buffer;
};

class ExtraDataHandlingThing {
public:
    static void saveExtraData(const SSegmentExt *segment, WriteFileStream &stream);
    static void loadExtraData(SSegmentExtPtr &segment, ReadStream &stream, unsigned int index);
    static void AddSegmentExt(SSegmentExt &segment);
    static void RemoveSegmentExt(SSegmentExt &segment);
};

class ExtraDataHandlingPolicy {
public:
    typedef glitch::scene::CStreamedBatchMesh<SSegmentExtPtr, ExtraDataHandlingPolicy,
                                              glitch::scene::SProactiveMemoryAllocator>
        Mesh;

    static int saveExtraData(const glitch::scene::SBatchMeshSegmentInternal<SSegmentExtPtr> &segment,
                             unsigned int index, glitch::scene::ISegmentedMesh *mesh,
                             const boost::intrusive_ptr<glitch::io::IWriteFile> &file, bool swapBytes);
    int loadExtraData(glitch::scene::SStreamBatchSegmentInternal<SSegmentExtPtr> &segment, unsigned int index,
                      Mesh *mesh, const void *data, bool swapBytes);
    void unloadExtraData(glitch::scene::SStreamBatchSegmentInternal<SSegmentExtPtr> &segment, unsigned int index,
                         Mesh *mesh);
};

int ExtraDataHandlingPolicy::saveExtraData(const glitch::scene::SBatchMeshSegmentInternal<SSegmentExtPtr> &segment,
                                           unsigned int, glitch::scene::ISegmentedMesh *,
                                           const boost::intrusive_ptr<glitch::io::IWriteFile> &file, bool swapBytes)
{
    WriteFileStream stream(file.get(), swapBytes);
    ExtraDataHandlingThing::saveExtraData(segment.extra.pointer, stream);
    return stream.written;
}

int ExtraDataHandlingPolicy::loadExtraData(glitch::scene::SStreamBatchSegmentInternal<SSegmentExtPtr> &segment,
                                           unsigned int index, Mesh *mesh, const void *data, bool swapBytes)
{
    ReadBufferStream stream(mesh, swapBytes, data);
    ExtraDataHandlingThing::loadExtraData(segment.extra, stream, index);
    SSegmentExt *const extra = segment.extra.pointer;
    if (extra) {
        extra->segment = index;
        ++gNumSegExt;
        ExtraDataHandlingThing::AddSegmentExt(*extra);
    }
    return stream.position;
}

void ExtraDataHandlingPolicy::unloadExtraData(glitch::scene::SStreamBatchSegmentInternal<SSegmentExtPtr> &segment,
                                              unsigned int, Mesh *)
{
    SSegmentExt *const extra = segment.extra.pointer;
    if (extra) {
        --gNumSegExt;
        ExtraDataHandlingThing::RemoveSegmentExt(*extra);
    }
    segment.extra.pointer = 0;
}
