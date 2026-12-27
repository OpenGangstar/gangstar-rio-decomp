// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);
extern "C" void *memmove(void *destination, const void *source, __SIZE_TYPE__ size);
void *CustomAlloc(unsigned int size, const char *file, int line, int hint);

inline void *operator new(__SIZE_TYPE__ size, const char *file, int line, int hint)
{
    return CustomAlloc(size, file, line, hint);
}

namespace glitch {


struct SReferenceCount {
    void grab() const { __sync_add_and_fetch(&referenceCount, 1); }

    mutable int referenceCount;
};

class IReferenceCounted : public SReferenceCount {
public:
    virtual ~IReferenceCounted();
    virtual void onDelete();
};

inline void intrusive_ptr_add_ref(const IReferenceCounted *object) { object->grab(); }
void intrusive_ptr_release(const IReferenceCounted *object);

namespace core {

template <typename T>
struct vector3d {
    vector3d(const vector3d &other) : X(other.X), Y(other.Y), Z(other.Z) {}

    T X, Y, Z;
};

template <typename T>
struct aabbox3d {
    aabbox3d(const aabbox3d &other) : MinEdge(other.MinEdge), MaxEdge(other.MaxEdge) {}

    vector3d<T> MinEdge;
    vector3d<T> MaxEdge;
};

}

namespace io {

class IReadFile : public IReferenceCounted {
public:
    virtual int read(void *buffer, unsigned int size);
};

}
}

namespace boost {

template <typename T>
class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
    intrusive_ptr(T *pointer) : px(pointer)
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
    intrusive_ptr &operator=(T *pointer)
    {
        intrusive_ptr(pointer).swap(*this);
        return *this;
    }
    T *operator->() const
    {
        if (!(px != 0))
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__, "px != 0");
        return px;
    }
    T *get() const { return px; }
    operator bool() const { return px != 0; }
    void swap(intrusive_ptr &other)
    {
        T *previous = px;
        px = other.px;
        other.px = previous;
    }

private:
    T *px;
};

}

namespace glitch {
namespace io {

class IFileSystem {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual boost::intrusive_ptr<IReadFile> createAndOpenFile(const char *name);
};

}

class IDevice {
public:
    io::IFileSystem *getFileSystem() const { return file_system; }

private:
    unsigned char unknown_00[0x2c];
    io::IFileSystem *file_system;
};

}

glitch::IDevice *GetDevice();

namespace __gnu_cxx {

// The parts of the libstdc++ pointer iterator that this file uses.
template <typename Iterator, typename Container>
class __normal_iterator {
public:
    explicit __normal_iterator(const Iterator &iterator) : current(iterator) {}
    template <typename Other>
    __normal_iterator(const __normal_iterator<Other, Container> &other) : current(other.base()) {}
    __typeof__(*Iterator()) &operator*() const { return *current; }
    __normal_iterator &operator++()
    {
        ++current;
        return *this;
    }
    __normal_iterator operator+(int count) const { return __normal_iterator(current + count); }
    const Iterator &base() const { return current; }

private:
    Iterator current;
};

template <typename Left, typename Right, typename Container>
inline bool operator==(const __normal_iterator<Left, Container> &left, const __normal_iterator<Right, Container> &right)
{
    return left.base() == right.base();
}

template <typename Left, typename Right, typename Container>
inline bool operator!=(const __normal_iterator<Left, Container> &left, const __normal_iterator<Right, Container> &right)
{
    return left.base() != right.base();
}

template <typename Left, typename Right, typename Container>
inline int operator-(const __normal_iterator<Left, Container> &left, const __normal_iterator<Right, Container> &right)
{
    return left.base() - right.base();
}

}

namespace std {

template <typename T>
class allocator;

// The parts of the libstdc++ vector that this file uses.
template <typename T, typename Alloc = allocator<T> >
class vector {
public:
    typedef __gnu_cxx::__normal_iterator<T *, vector> iterator;
    typedef __gnu_cxx::__normal_iterator<const T *, vector> const_iterator;

    vector() : start(0), finish(0), end_of_storage(0) {}
    ~vector()
    {
        if (start)
            ::operator delete(start);
    }
    iterator begin() { return iterator(start); }
    iterator end() { return iterator(finish); }
    const_iterator begin() const { return const_iterator(start); }
    const_iterator end() const { return const_iterator(finish); }
    void push_back(const T &value);
    void clear() { finish = start; }
    void erase(iterator position)
    {
        if (position + 1 != end())
            memmove(position.base(), (position + 1).base(), (end() - (position + 1)) * sizeof(T));
        --finish;
    }

private:
    T *start;
    T *finish;
    T *end_of_storage;
};

}

// The library searches random-access ranges four elements at a time.
template <typename Iterator, typename T>
static inline Iterator findElement(Iterator first, Iterator last, const T &value)
{
    for (int trips = (last - first) >> 2; trips > 0; --trips) {
        if (*first == value)
            return first;
        ++first;
        if (*first == value)
            return first;
        ++first;
        if (*first == value)
            return first;
        ++first;
        if (*first == value)
            return first;
        ++first;
    }

    switch (last - first) {
    case 3:
        if (*first == value)
            return first;
        ++first;
    case 2:
        if (*first == value)
            return first;
        ++first;
    case 1:
        if (*first == value)
            return first;
        ++first;
    default:
        return last;
    }
}

class SunOcclusionVolume {
public:
    SunOcclusionVolume(int id, glitch::core::aabbox3d<float> box, float value, int unknown);
    ~SunOcclusionVolume();
    static SunOcclusionVolume *Load(boost::intrusive_ptr<glitch::io::IReadFile> &file, int version);
    float GetLinearPoint(const glitch::core::vector3d<float> &position, int set, bool unknown) const;
    int getID() const { return id; }

private:
    unsigned char unknown_00[48];
    int id;
    int unknown_34;
};

class SunOcclusionManager {
public:
    static SunOcclusionManager *GetInstance();

    SunOcclusionManager();
    ~SunOcclusionManager();
    SunOcclusionVolume *CreateVolume(int id, glitch::core::aabbox3d<float> box, float value);
    void RemoveVolume(int id);
    void Clear();
    void Load(const char *name);
    void Load();
    void setCurrentSet(int set);
    void updateInterpolationFactor(int elapsed);
    float GetPoint(const glitch::core::vector3d<float> &position, const SunOcclusionVolume *&volume,
                   float &distance, bool refresh, int set, bool unknown);
    const SunOcclusionVolume *GetVolume(const glitch::core::vector3d<float> &position) const;
    const SunOcclusionVolume *GetVolume(const glitch::core::vector3d<float> &position, float &distance,
                                        const SunOcclusionVolume *previous) const;
    SunOcclusionVolume *GetVolume(int id) const;

private:
    float interpolatePoint(const glitch::core::vector3d<float> &position, const SunOcclusionVolume *const &volume,
                           int set, bool unknown) const
    {
        float value = volume->GetLinearPoint(position, set, unknown);
        if (interpolation_time > 0)
            value += (volume->GetLinearPoint(position, previous_set, unknown) - value) * interpolation_factor;
        return value;
    }

    static SunOcclusionManager *s_manager;

    float default_value;         // +0x00
    float maximum_distance;      // +0x04
    int unknown_08;
    int current_set;             // +0x0c
    int previous_set;            // +0x10
    int interpolation_time;      // +0x14, remaining milliseconds
    float interpolation_factor;  // +0x18
    std::vector<SunOcclusionVolume *> volumes;
    int file_version;            // +0x28
    boost::intrusive_ptr<glitch::io::IReadFile> file;
};

#define SUN_OCCLUSION_MANAGER_FILE \
    "e:\\HRP\\GangstarRio\\project_vs2008/../sources/Game/SunOcclusion/SunOcclusionManager.cpp"

SunOcclusionManager::SunOcclusionManager()
    : default_value(1.0f), maximum_distance(500.0f), current_set(0), previous_set(0), interpolation_time(0)
{
}

SunOcclusionManager::~SunOcclusionManager()
{
    Clear();
}

SunOcclusionManager *SunOcclusionManager::GetInstance()
{
    if (!s_manager)
        s_manager = new (SUN_OCCLUSION_MANAGER_FILE, 39, 1) SunOcclusionManager();
    return s_manager;
}

SunOcclusionVolume *SunOcclusionManager::CreateVolume(int id, glitch::core::aabbox3d<float> box, float value)
{
    SunOcclusionVolume *volume = new (SUN_OCCLUSION_MANAGER_FILE, 46, 1) SunOcclusionVolume(id, box, value, unknown_08);
    volumes.push_back(volume);
    return volume;
}

void SunOcclusionManager::RemoveVolume(int id)
{
    SunOcclusionVolume *volume = GetVolume(id);
    if (!volume)
        return;
    delete volume;
    std::vector<SunOcclusionVolume *>::iterator position = findElement(volumes.begin(), volumes.end(), volume);
    if (position != volumes.end())
        volumes.erase(position);
}

void SunOcclusionManager::Clear()
{
    for (std::vector<SunOcclusionVolume *>::iterator volume = volumes.begin(); volume != volumes.end(); ++volume)
        delete *volume;
    volumes.clear();
}

void SunOcclusionManager::Load(const char *name)
{
    Clear();
    file = GetDevice()->getFileSystem()->createAndOpenFile(name);
    Load();
    file = 0;
}

void SunOcclusionManager::Load()
{
    const int MAGIC = 0x4d496f53;

    int magic;
    file->read(&magic, sizeof magic);
    if (magic != MAGIC)
        return;
    file->read(&file_version, sizeof file_version);
    if (file_version <= 0)
        return;
    file->read(&default_value, sizeof default_value);
    int count;
    file->read(&count, sizeof count);
    for (int i = 0; i < count; ++i) {
        SunOcclusionVolume *volume = SunOcclusionVolume::Load(file, file_version);
        if (volume)
            volumes.push_back(volume);
    }
}

void SunOcclusionManager::setCurrentSet(int set)
{
    if (set == current_set)
        return;
    previous_set = current_set;
    current_set = set;
    interpolation_time = 1000;
    interpolation_factor = 1.0f;
}

void SunOcclusionManager::updateInterpolationFactor(int elapsed)
{
    if (interpolation_time > 0) {
        interpolation_time -= elapsed;
        interpolation_factor = interpolation_time / 1000.0f;
    }
}

// The occlusion fades to the default value over the last hundred units.
float SunOcclusionManager::GetPoint(const glitch::core::vector3d<float> &position, const SunOcclusionVolume *&volume,
                                    float &distance, bool refresh, int set, bool unknown)
{
    const float FADE_LENGTH = 100.0f;

    if (set == -1)
        set = current_set;
    if (!volume || refresh)
        volume = GetVolume(position, distance, volume);

    float value = default_value;
    const bool outside = distance >= maximum_distance;
    const bool fading = distance > maximum_distance - FADE_LENGTH && !outside;
    if (volume && !outside) {
        if (!fading) {
            value = interpolatePoint(position, volume, set, unknown);
        } else {
            value = interpolatePoint(position, volume, set, unknown);
            value += ((distance - (maximum_distance - FADE_LENGTH)) / FADE_LENGTH) * (default_value - value);
        }
    }
    return value;
}

const SunOcclusionVolume *SunOcclusionManager::GetVolume(const glitch::core::vector3d<float> &position) const
{
    float distance;
    return GetVolume(position, distance, 0);
}

SunOcclusionVolume *SunOcclusionManager::GetVolume(int id) const
{
    for (std::vector<SunOcclusionVolume *>::const_iterator volume = volumes.begin(); volume != volumes.end(); ++volume) {
        if ((*volume)->getID() == id)
            return *volume;
    }
    return 0;
}
