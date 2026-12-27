// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
struct SSegmentExtPtr;
struct ExtraDataHandlingPolicy;
struct SSegmentExt;

namespace glitch {
namespace scene {

struct SProactiveMemoryAllocator;
struct SSegmentInfo;
class CMeshBuffer;

// Returned through memory, as a reference-counted pointer.
struct MeshBufferPtr {
    ~MeshBufferPtr();

    CMeshBuffer *buffer;
};

// Virtual functions that this file does not call have unverified signatures.
template <typename ExtraData, typename Policy, typename Allocator>
class CStreamedBatchMesh {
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
    virtual void getSegmentInfo(unsigned int segment, SSegmentInfo &info);
    virtual bool isSegmentLoaded(unsigned int segment) const;
    virtual MeshBufferPtr getMeshBuffer(unsigned int segment);
    virtual MeshBufferPtr getConstMeshBuffer(unsigned int segment) const;
    virtual void setSegmentVisible(unsigned int segment, bool visible);
    virtual void unknown_58();
    virtual SSegmentExt **getExtraData(unsigned int segment);
};

}
}

class SegmentHandle {
public:
    typedef glitch::scene::CStreamedBatchMesh<
        SSegmentExtPtr, ExtraDataHandlingPolicy, glitch::scene::SProactiveMemoryAllocator> Mesh;

    SegmentHandle();
    SegmentHandle(Mesh *mesh, unsigned int segment);
    SegmentHandle(const SegmentHandle &other);
    SegmentHandle &operator=(const SegmentHandle &other);
    bool operator==(const SegmentHandle &other) const;
    void Reset();
    bool IsValid() const;
    bool IsLoaded() const;
    SSegmentExt **GetExtraData();
    SSegmentExt *GetSegExt();
    void GetSegmentInfo(glitch::scene::SSegmentInfo &info);
    glitch::scene::MeshBufferPtr GetMeshBuffer();
    glitch::scene::MeshBufferPtr GetMeshBuffer() const;
    void SetVisible(bool visible);
    void mutexUnlock();
    void mutexLock();
    unsigned int hash_value() const;

private:
    static const unsigned int NO_SEGMENT = 0xffffffff;

    Mesh *mesh;
    unsigned int segment;
};

SegmentHandle::SegmentHandle() : mesh(0), segment(NO_SEGMENT)
{
}

SegmentHandle::SegmentHandle(Mesh *mesh_, unsigned int segment_) : mesh(mesh_), segment(segment_)
{
}

SegmentHandle::SegmentHandle(const SegmentHandle &other) : mesh(other.mesh), segment(other.segment)
{
}

SegmentHandle &SegmentHandle::operator=(const SegmentHandle &other)
{
    mesh = other.mesh;
    segment = other.segment;
    return *this;
}

bool SegmentHandle::operator==(const SegmentHandle &other) const
{
    return mesh == other.mesh && segment == other.segment;
}

void SegmentHandle::Reset()
{
    mesh = 0;
    segment = NO_SEGMENT;
}

bool SegmentHandle::IsValid() const
{
    return segment != NO_SEGMENT && mesh != 0;
}

bool SegmentHandle::IsLoaded() const
{
    return mesh->isSegmentLoaded(segment);
}

SSegmentExt **SegmentHandle::GetExtraData()
{
    SSegmentExt **data = mesh->getExtraData(segment);
    SSegmentExt **result = 0;
    if (data && *data)
        result = data;
    return result;
}

SSegmentExt *SegmentHandle::GetSegExt()
{
    return *GetExtraData();
}

void SegmentHandle::GetSegmentInfo(glitch::scene::SSegmentInfo &info)
{
    mesh->getSegmentInfo(segment, info);
}

glitch::scene::MeshBufferPtr SegmentHandle::GetMeshBuffer()
{
    return mesh->getMeshBuffer(segment);
}

glitch::scene::MeshBufferPtr SegmentHandle::GetMeshBuffer() const
{
    return mesh->getConstMeshBuffer(segment);
}

void SegmentHandle::SetVisible(bool visible)
{
    mesh->setSegmentVisible(segment, visible);
}

void SegmentHandle::mutexUnlock()
{
}

void SegmentHandle::mutexLock()
{
}

unsigned int SegmentHandle::hash_value() const
{
    return ((reinterpret_cast<unsigned int>(mesh) & 0x03fffffc) << 12) + (segment & 0x3fff);
}
