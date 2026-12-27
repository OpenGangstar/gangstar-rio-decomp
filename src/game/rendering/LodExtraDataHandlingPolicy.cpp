// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// The two file stream classes are inlined from other files; their layouts
// follow the retail stack frames.
namespace boost {
template <class T> class intrusive_ptr {
public:
    T *get() const { return px; }

private:
    T *px;
};
}

struct SSegmentExt {
    unsigned char unknown_00[16];
    void *mesh;
    void *segment; // Name inferred.
    unsigned char unknown_18[12];
    int groupId;
};

struct SSegmentExtPtr {
    SSegmentExt *extension;
};

namespace glitch {
namespace io {
class IReadFile;
class IWriteFile;
}

namespace scene {
class ISegmentedMesh;
struct SProactiveMemoryAllocator;

// A lod level: the extension and its list of segments.
template <class T> struct SLod {
    T extension;
    void **first;
    void **last;
};

template <class T, class Policy, class Allocator> class CStreamedBatchMesh;
}
}

class ReadStream {
public:
    virtual void read(void *data, unsigned int size);
};

class ReadFileStream : public ReadStream {
public:
    ReadFileStream(void *mesh, glitch::io::IReadFile *file, bool isSwapped)
        : mesh(mesh), isSwapped(isSwapped), size(0), file(file) {}
    virtual void read(void *data, unsigned int size);

    void *mesh;
    bool isSwapped;
    unsigned int size;
    glitch::io::IReadFile *file;
};

class WriteFileStream {
public:
    WriteFileStream(glitch::io::IWriteFile *file, bool isSwapped) : isSwapped(isSwapped), size(0), file(file) {}
    virtual void write(const void *data, unsigned int size);

    bool isSwapped;
    unsigned int size;
    glitch::io::IWriteFile *file;
};

struct ExtraDataHandlingPolicy;

class ExtraDataHandlingThing {
public:
    static void saveExtraData(const SSegmentExt *extension, WriteFileStream &stream);
    static void loadExtraData(SSegmentExtPtr &extension, ReadStream &stream, unsigned int index);
    static void AddSegmentExt(SSegmentExt &extension);
    static void RemoveSegmentExt(SSegmentExt &extension);
};

extern int gLastGroupId;
extern int gNumGroupLodSegExt;

struct LodExtraDataHandlingPolicy {
    typedef glitch::scene::SLod<SSegmentExtPtr> Lod;
    typedef glitch::scene::CStreamedBatchMesh<SSegmentExtPtr, ExtraDataHandlingPolicy,
                                              glitch::scene::SProactiveMemoryAllocator> Mesh;

    static unsigned int saveExtraData(const Lod &lod, unsigned int index, glitch::scene::ISegmentedMesh *mesh,
                                      const boost::intrusive_ptr<glitch::io::IWriteFile> &file, bool isSwapped);
    static unsigned int loadExtraData(Lod &lod, unsigned int index, Mesh *mesh,
                                      const boost::intrusive_ptr<glitch::io::IReadFile> &file, bool isSwapped);
    static void unloadExtraData(Lod &lod, Mesh *mesh);
};

unsigned int LodExtraDataHandlingPolicy::saveExtraData(const Lod &lod, unsigned int, glitch::scene::ISegmentedMesh *,
                                                       const boost::intrusive_ptr<glitch::io::IWriteFile> &file,
                                                       bool isSwapped)
{
    WriteFileStream stream(file.get(), isSwapped);
    ExtraDataHandlingThing::saveExtraData(lod.extension.extension, stream);
    return stream.size;
}

unsigned int LodExtraDataHandlingPolicy::loadExtraData(Lod &lod, unsigned int, Mesh *mesh,
                                                       const boost::intrusive_ptr<glitch::io::IReadFile> &file,
                                                       bool isSwapped)
{
    ReadFileStream stream(mesh, file.get(), isSwapped);
    ExtraDataHandlingThing::loadExtraData(lod.extension, stream, 0xffffffff);
    if (lod.extension.extension) {
        lod.extension.extension->mesh = mesh;
        if (lod.first != lod.last)
            lod.extension.extension->segment = *lod.first;
        lod.extension.extension->groupId = gLastGroupId;
        ++gNumGroupLodSegExt;
        ExtraDataHandlingThing::AddSegmentExt(*lod.extension.extension);
    }
    return stream.size;
}

void LodExtraDataHandlingPolicy::unloadExtraData(Lod &lod, Mesh *)
{
    SSegmentExt *extension = lod.extension.extension;
    if (extension) {
        --gNumGroupLodSegExt;
        ExtraDataHandlingThing::RemoveSegmentExt(*extension);
    }
    lod.extension.extension = 0;
}
