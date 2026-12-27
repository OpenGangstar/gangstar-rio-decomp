// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Partial layouts; member names are inferred.
#include <stddef.h>

namespace boost {
template <typename T>
class intrusive_ptr {
public:
    T *get() const { return px; }

private:
    T *px;
};
}

namespace glitch {
namespace io {
class IReadFile;
class IWriteFile;
}
namespace scene {
struct SProactiveMemoryAllocator;

template <typename Extra, typename Policy>
class CBatchMesh;
template <typename Extra, typename Policy, typename Allocator>
class CStreamedBatchMesh;

template <typename SegmentExtra, typename GroupExtra>
struct SGroupInternal {
    GroupExtra extra;
    unsigned char unknown_04[24];
    int id;
};
}
}

class ReadStream {
public:
    ReadStream(void *owner, bool unknown) : owner(owner), unknown_08(unknown), position(0) {}
    virtual void read(void *data, unsigned int size) = 0;

    void *owner;
    bool unknown_08;
    int position;
};

class ReadFileStream : public ReadStream {
public:
    ReadFileStream(void *owner, bool unknown, glitch::io::IReadFile *file) : ReadStream(owner, unknown), file(file) {}
    virtual void read(void *data, unsigned int size);

    glitch::io::IReadFile *file;
};

class WriteStream {
public:
    explicit WriteStream(bool unknown) : unknown_04(unknown), position(0) {}
    virtual void write(const void *data, unsigned int size) = 0;

    bool unknown_04;
    int position;
};

class WriteFileStream : public WriteStream {
public:
    WriteFileStream(bool unknown, glitch::io::IWriteFile *file) : WriteStream(unknown), file(file) {}
    virtual void write(const void *data, unsigned int size);

    glitch::io::IWriteFile *file;
};

class SSegmentExt {
public:
    unsigned char unknown_00[36];
    int groupId;
};

class SSegmentExtPtr {
public:
    SSegmentExt *segment;
};

class ExtraDataHandlingThing {
public:
    static void saveExtraData(const SSegmentExt *segment, WriteFileStream &stream);
    static void loadExtraData(SSegmentExtPtr &segment, ReadStream &stream, unsigned int index);
    static void AddSegmentExt(SSegmentExt &segment);
    static void RemoveSegmentExt(SSegmentExt &segment);
};

extern int gLastGroupId;
extern int gNumGroupSegExt;

class ExtraDataHandlingPolicy;

class GroupExtraDataHandlingPolicy {
    typedef glitch::scene::SGroupInternal<SSegmentExtPtr, SSegmentExtPtr> Group;
    typedef glitch::scene::CBatchMesh<SSegmentExtPtr, ExtraDataHandlingPolicy> BatchMesh;
    typedef glitch::scene::CStreamedBatchMesh<SSegmentExtPtr, ExtraDataHandlingPolicy,
                                              glitch::scene::SProactiveMemoryAllocator>
        StreamedMesh;

public:
    static int saveExtraData(const Group &group, const BatchMesh *mesh,
                             const boost::intrusive_ptr<glitch::io::IWriteFile> &file, bool unknown);
    static int loadExtraData(Group &group, StreamedMesh *mesh,
                             const boost::intrusive_ptr<glitch::io::IReadFile> &file, bool unknown);
    static void unloadExtraData(Group &group, StreamedMesh *mesh);
};

int GroupExtraDataHandlingPolicy::saveExtraData(const Group &group, const BatchMesh *,
                                                const boost::intrusive_ptr<glitch::io::IWriteFile> &file, bool unknown)
{
    WriteFileStream stream(unknown, file.get());
    ExtraDataHandlingThing::saveExtraData(group.extra.segment, stream);
    return stream.position;
}

int GroupExtraDataHandlingPolicy::loadExtraData(Group &group, StreamedMesh *mesh,
                                                const boost::intrusive_ptr<glitch::io::IReadFile> &file, bool unknown)
{
    ReadFileStream stream(mesh, unknown, file.get());
    ExtraDataHandlingThing::loadExtraData(group.extra, stream, static_cast<unsigned int>(-1));
    SSegmentExt *const segment = group.extra.segment;
    gLastGroupId = group.id;
    if (segment) {
        segment->groupId = gLastGroupId;
        gLastGroupId = segment->groupId = group.id;
        ++gNumGroupSegExt;
        ExtraDataHandlingThing::AddSegmentExt(*segment);
    }
    return stream.position;
}

void GroupExtraDataHandlingPolicy::unloadExtraData(Group &group, StreamedMesh *)
{
    SSegmentExt *const segment = group.extra.segment;
    if (segment) {
        --gNumGroupSegExt;
        ExtraDataHandlingThing::RemoveSegmentExt(*segment);
    }
    group.extra.segment = 0;
}
