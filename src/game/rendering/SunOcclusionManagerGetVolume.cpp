// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
extern "C" double sqrt(double value);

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

template <typename T>
inline const T &max(const T &left, const T &right)
{
    if (left < right)
        return right;
    return left;
}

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

private:
    T *start;
    T *finish;
    T *end_of_storage;
};

}

namespace glitch {
namespace core {

template <typename T>
struct vector3d {
    T X, Y, Z;
};

template <typename T>
struct aabbox3d {
    bool isPointInside(const vector3d<T> &point) const
    {
        return point.X >= MinEdge.X && point.X <= MaxEdge.X && point.Y >= MinEdge.Y && point.Y <= MaxEdge.Y
            && point.Z >= MinEdge.Z && point.Z <= MaxEdge.Z;
    }

    vector3d<T> MinEdge;
    vector3d<T> MaxEdge;
};

}
}

class SunOcclusionVolume {
public:
    bool contains(const glitch::core::vector3d<float> &position) const { return box.isPointInside(position); }
    float getSquaredDistance(const glitch::core::vector3d<float> &position) const
    {
        float x = std::max(0.0f, std::max(box.MinEdge.X - position.X, position.X - box.MaxEdge.X));
        float y = std::max(0.0f, std::max(box.MinEdge.Y - position.Y, position.Y - box.MaxEdge.Y));
        float z = std::max(0.0f, std::max(box.MinEdge.Z - position.Z, position.Z - box.MaxEdge.Z));
        return x * x + y * y + z * z;
    }

private:
    unsigned char *points;
    glitch::core::aabbox3d<float> box;
};

class SunOcclusionManager {
public:
    const SunOcclusionVolume *GetVolume(const glitch::core::vector3d<float> &position, float &distance,
                                        const SunOcclusionVolume *previous) const;

private:
    // The members before the volumes are not used here.
    unsigned char unknown_00[0x1c];
    std::vector<SunOcclusionVolume *> volumes;
};

// The volume that contains the position, or the nearest one. The search starts with the previous result.
const SunOcclusionVolume *SunOcclusionManager::GetVolume(const glitch::core::vector3d<float> &position, float &distance,
                                                         const SunOcclusionVolume *previous) const
{
    const SunOcclusionVolume *nearest = 0;
    float nearest_distance = 1e10f;
    if (previous && previous->contains(position)) {
        nearest = previous;
        nearest_distance = 0.0f;
    } else {
        for (std::vector<SunOcclusionVolume *>::const_iterator volume = volumes.begin(); volume != volumes.end(); ++volume) {
            const SunOcclusionVolume *candidate = *volume;
            if (candidate->contains(position)) {
                nearest = candidate;
                nearest_distance = 0.0f;
                break;
            }
            float squared = candidate->getSquaredDistance(position);
            if (!nearest || squared < nearest_distance) {
                nearest = candidate;
                nearest_distance = squared;
            }
        }
    }
    distance = sqrt(nearest_distance);
    return nearest;
}
