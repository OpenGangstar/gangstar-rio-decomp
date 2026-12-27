// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
template <typename T>
class GameAllocator {
};

// The parts of the libstdc++ vector that this file uses.
namespace __gnu_cxx {

template <typename Pointer, typename Container>
class __normal_iterator {
public:
    explicit __normal_iterator(const Pointer &pointer) : current(pointer) {}
    __normal_iterator operator+(int count) const { return __normal_iterator(current + count); }

private:
    Pointer current;
};

}

namespace std {

template <typename T, typename Alloc>
class vector {
public:
    typedef __gnu_cxx::__normal_iterator<T *, vector> iterator;

    iterator begin() { return iterator(first); }
    iterator end() { return iterator(last); }
    unsigned int size() const { return last - first; }
    T &operator[](unsigned int index) { return first[index]; }
    void push_back(const T &value);
    iterator erase(iterator from, iterator to);

private:
    T *first;
    T *last;
    T *storage_end;
};

}

namespace glitch {

namespace core {

template <typename T>
class vector3d {
public:
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    // The separate tests put the comparisons of Y and Z in retail's order of blocks.
    bool operator!=(const vector3d &other) const
    {
        if (X != other.X)
            return true;
        if (Y != other.Y)
            return true;
        return Z != other.Z;
    }
    T getLengthSQ() const { return X * X + Y * Y + Z * Z; }
    T getDistanceFromSQ(const vector3d &other) const
    {
        return vector3d(X - other.X, Y - other.Y, Z - other.Z).getLengthSQ();
    }

    T X, Y, Z;
};

}

namespace video {

struct SColor {
    unsigned int color;
};

}

}

typedef glitch::core::vector3d<float> Vector3;
typedef std::vector<Vector3, GameAllocator<Vector3> > PointList;
typedef std::vector<glitch::video::SColor, GameAllocator<glitch::video::SColor> > ColorList;
typedef std::vector<unsigned short, GameAllocator<unsigned short> > IndexList;

// Retail has this member out of line too. With the instance only the more frequent of the two calls below is expanded.
template float Vector3::getDistanceFromSQ(const Vector3 &) const;

class PhysicAttributes;
class Map;

// Only the first members; GPS.cpp has the whole class.
class GPS {
private:
    void _filterPath(const Vector3 &position, PointList &path);
    void _createGeometry(const PointList &path, PointList &positions, ColorList &colors, IndexList &indices);
    void _updatePath(const Vector3 &position, bool &changed);
    void _getClosestPointFrom(const Vector3 &position, const PointList &path, Vector3 &closest, unsigned int &index);

    PhysicAttributes *physics;
    Map *map;
    Vector3 destination;
    Vector3 unknown_14;
    Vector3 last_position;
    Vector3 path_position;
    bool unknown_38;
    bool enabled;
    bool visible;
    bool force_visible;
    float width;
    int unknown_40;
    int unknown_44;
    glitch::video::SColor color;
    PointList path;
    PointList positions;
    ColorList colors;
    IndexList indices;
};

void GPS::_updatePath(const Vector3 &position, bool &changed)
{
    changed = false;
    if (path.size() <= 1)
        return;
    Vector3 closest;
    unsigned int index;
    _getClosestPointFrom(position, path, closest, index);
    if (closest != path[path.size() - 1] && closest.getDistanceFromSQ(position) < 1500.0f * 1500.0f) {
        if (index < path.size() - 1) {
            path.erase(path.begin() + index + 1, path.end());
            changed = true;
        }
        if (changed && closest.getDistanceFromSQ(path[path.size() - 1]) > 500.0f * 500.0f)
            path.push_back(closest);
        _filterPath(destination, path);
        _createGeometry(path, positions, colors, indices);
    }
}
