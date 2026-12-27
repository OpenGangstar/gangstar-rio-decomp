class SSegmentExtPtr;
class ExtraDataHandlingPolicy;

namespace glitch { namespace scene {
struct SProactiveMemoryAllocator;
template <class Segment, class Policy, class Allocator> class CStreamedBatchMesh;
} }

typedef glitch::scene::CStreamedBatchMesh<SSegmentExtPtr, ExtraDataHandlingPolicy,
                                          glitch::scene::SProactiveMemoryAllocator> SegmentBatchMesh;

class SegmentHandle {
public:
    SegmentBatchMesh *mesh;
};

class AutoLockSegment {
public:
    AutoLockSegment(SegmentBatchMesh *mesh);
    AutoLockSegment(SegmentHandle &handle);
    ~AutoLockSegment();

private:
    SegmentBatchMesh *mesh;
};

AutoLockSegment::AutoLockSegment(SegmentBatchMesh *mesh)
    : mesh(mesh)
{
}

AutoLockSegment::AutoLockSegment(SegmentHandle &handle)
    : mesh(handle.mesh)
{
}

AutoLockSegment::~AutoLockSegment()
{
}
