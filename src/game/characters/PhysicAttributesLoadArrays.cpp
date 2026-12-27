// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
// Loads the height map of a world part and sets the costs of the path finder.
#include "../core/LibraryContainers.h"

extern "C" {
char *strstr(const char *text, const char *part);
char *strncat(char *target, const char *source, size_t count);
char *strcat(char *target, const char *source);
}

namespace glitch {
class IReferenceCounted;
void intrusive_ptr_add_ref(const IReferenceCounted *object);
void intrusive_ptr_release(const IReferenceCounted *object);

class IReferenceCounted {
public:
    virtual ~IReferenceCounted();
};

namespace io {
class IReadFile : public IReferenceCounted {};
} // namespace io
} // namespace glitch

namespace boost {
template <class T> class intrusive_ptr {
public:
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

private:
    T *px;
};
} // namespace boost

typedef boost::intrusive_ptr<glitch::io::IReadFile> ReadFilePtr;

namespace glitch {
namespace io {
class IFileSystem {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual ReadFilePtr createAndOpenFile(const char *name);
};
} // namespace io

class IDevice {
public:
    unsigned char unknown_00[44];
    io::IFileSystem *fileSystem;
};
} // namespace glitch

class Application {
public:
    static Application *GetInstance() { return s_application; }

    unsigned char unknown_00[96956];
    glitch::IDevice *device; // 0x17abc

private:
    static Application *s_application;
};

class MemoryMappedFile {
public:
    void flushAll();
};

class GameDataFilesMgr {
public:
    enum mmfID { MMF_PHYSICS };

    MemoryMappedFile *getFile(mmfID id);
};

namespace glf {
template <class T> class Singleton {
public:
    static T *GetInstance();
};
} // namespace glf

class MemBlockScope {
public:
    MemBlockScope(const char *name, MemoryMappedFile &file);
    ~MemBlockScope();
};

// Flags of one triangle. A new record has only the first bit set.
struct NeighborsFlag {
    NeighborsFlag() { value = 1; }

    union {
        unsigned short value;
        struct {
            unsigned short unknown_0 : 1;
            unsigned short unknown_1 : 1;
            unsigned short unknown_2 : 1;
            unsigned short unknown_3 : 2;
            unsigned short hasCollision : 1;
            unsigned short lastUsed : 10;
        };
    };
};

struct HeightmapSegment {
    unsigned char unknown_00[36];
};

class PhysicMgr {
public:
    void load2(ReadFilePtr &file);

    unsigned char unknown_00[12];
    std::vector<HeightmapSegment> segments;
    unsigned char unknown_18[20];
    std::vector<NeighborsFlag> neighborsFlags; // 0x2c
};

extern PhysicMgr gPhysicMgr;

// Retail calls a local copy of vector::size() for this one vector, at 0x41ec80. The name is inferred.
static __attribute__((noinline)) size_t getNeighborsFlagCount()
{
    return gPhysicMgr.neighborsFlags.inlineSize();
}

static inline void fillNewFlags(NeighborsFlag *flags, size_t count, const NeighborsFlag &value)
{
    while (count-- > 0)
        new (static_cast<void *>(flags++)) NeighborsFlag(value);
}

namespace std {
template <>
inline size_t vector<NeighborsFlag>::size() const
{
    return getNeighborsFlagCount();
}

template <>
inline size_t vector<NeighborsFlag>::_M_check_len(size_t count, const char *message) const
{
    if (max_size() - size() < count)
        __throw_length_error(message);
    const size_t current = size();
    const size_t length = current + (count >= current ? count : current);
    return (length < size() || length > max_size()) ? max_size() : length;
}

// The library function. Retail counts differently in the first loop that fills new records, so that loop is separate.
template <>
inline void vector<NeighborsFlag>::_M_fill_insert(iterator position, size_t count, const NeighborsFlag &value)
{
    if (count != 0) {
        if (size_t(this->_M_impl._M_end_of_storage - this->_M_impl._M_finish) >= count) {
            NeighborsFlag copy = value;
            const size_t after = end() - position;
            NeighborsFlag *oldFinish(this->_M_impl._M_finish);
            if (after > count) {
                std::__uninitialized_copy_a(this->_M_impl._M_finish - count, this->_M_impl._M_finish,
                                            this->_M_impl._M_finish, this->_M_get_Tp_allocator());
                this->_M_impl._M_finish += count;
                std::copy_backward(position.base(), oldFinish - count, oldFinish);
                std::fill(position.base(), position.base() + count, copy);
            } else {
                fillNewFlags(this->_M_impl._M_finish, count - after, copy);
                this->_M_impl._M_finish += count - after;
                std::__uninitialized_copy_a(position.base(), oldFinish, this->_M_impl._M_finish,
                                            this->_M_get_Tp_allocator());
                this->_M_impl._M_finish += after;
                std::fill(position.base(), oldFinish, copy);
            }
        } else {
            const size_t length = _M_check_len(count, "vector::_M_fill_insert");
            const size_t before = position - begin();
            NeighborsFlag *newStart(this->_M_allocate(length));
            NeighborsFlag *newFinish(newStart);
            std::__uninitialized_fill_n_a(newStart + before, count, value, this->_M_get_Tp_allocator());
            newFinish = 0;
            newFinish = std::__uninitialized_copy_a(this->_M_impl._M_start, position.base(), newStart,
                                                    this->_M_get_Tp_allocator());
            newFinish += count;
            newFinish = std::__uninitialized_copy_a(position.base(), this->_M_impl._M_finish, newFinish,
                                                    this->_M_get_Tp_allocator());
            std::_Destroy(this->_M_impl._M_start, this->_M_impl._M_finish, this->_M_get_Tp_allocator());
            this->_M_deallocate(this->_M_impl._M_start, this->_M_impl._M_end_of_storage - this->_M_impl._M_start);
            this->_M_impl._M_start = newStart;
            this->_M_impl._M_finish = newFinish;
            this->_M_impl._M_end_of_storage = newStart + length;
        }
    }
}

// vector::resize(), in which retail inlined the first call of size() only.
template <>
inline void vector<NeighborsFlag>::resize(size_t count, NeighborsFlag value)
{
    if (count < inlineSize())
        _M_erase_at_end(this->_M_impl._M_start + count);
    else
        insert(end(), count - size(), value);
}
} // namespace std

extern bool gUseDesignData;
extern MemoryMappedFile *gPhysicMappedFile;

class PhysicAttributes {
public:
    enum { MATERIAL_COUNT = 9 };

    static void LoadArrays(const char *path);
};

// The cost of each material, for four kinds of path.
extern float s_nodeCost[4][PhysicAttributes::MATERIAL_COUNT];

void PhysicAttributes::LoadArrays(const char *path)
{
    if (gPhysicMgr.segments.size() != 0)
        return;
    char designPath[256];
    if (gUseDesignData) {
        const char *extension = strstr(path, ".bin");
        if (extension) {
            designPath[0] = '\0';
            strncat(designPath, path, extension - path);
            strcat(designPath, "_design.bin");
            path = designPath;
        }
    }
    {
        ReadFilePtr file = Application::GetInstance()->device->fileSystem->createAndOpenFile(path);
        gPhysicMappedFile = glf::Singleton<GameDataFilesMgr>::GetInstance()->getFile(GameDataFilesMgr::MMF_PHYSICS);
        if (!gPhysicMappedFile)
            return;
        gPhysicMgr.neighborsFlags.resize(200000);
        MemBlockScope scope("PhysicMgr::load", *gPhysicMappedFile);
        gPhysicMgr.load2(file);
        gPhysicMappedFile->flushAll();
    }
    s_nodeCost[0][0] = 1.0f;
    s_nodeCost[0][1] = 0.3f;
    s_nodeCost[0][2] = 0.3f;
    s_nodeCost[0][3] = 500.0f;
    s_nodeCost[0][4] = 1.0f;
    s_nodeCost[0][5] = 1.0f;
    s_nodeCost[0][6] = 500.0f;
    s_nodeCost[0][7] = 500.0f;
    s_nodeCost[0][8] = 500.0f;
    s_nodeCost[1][0] = 1.0f;
    s_nodeCost[1][1] = 500.0f;
    s_nodeCost[1][2] = 500.0f;
    s_nodeCost[1][3] = 500.0f;
    s_nodeCost[1][4] = 1.0f;
    s_nodeCost[1][5] = 1.0f;
    s_nodeCost[1][6] = 500.0f;
    s_nodeCost[1][7] = 500.0f;
    s_nodeCost[1][8] = 500.0f;
    s_nodeCost[2][1] = 1.0f;
    s_nodeCost[2][0] = 1.0f;
    s_nodeCost[2][2] = 1.0f;
    s_nodeCost[2][3] = 1.0f;
    s_nodeCost[2][4] = 1.0f;
    s_nodeCost[2][5] = 1.0f;
    s_nodeCost[2][6] = 1.0f;
    s_nodeCost[2][7] = 1.0f;
    s_nodeCost[2][8] = 1.0f;
    s_nodeCost[3][1] = 1.0f;
    s_nodeCost[3][0] = 1.0f;
    s_nodeCost[3][2] = 1.0f;
    s_nodeCost[3][3] = 1.0f;
    s_nodeCost[3][4] = 1.0f;
    s_nodeCost[3][5] = 1.0f;
    s_nodeCost[3][6] = 500.0f;
    s_nodeCost[3][7] = 1.0f;
    s_nodeCost[3][8] = 500.0f;
}
