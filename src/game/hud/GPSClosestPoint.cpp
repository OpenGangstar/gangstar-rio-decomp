// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
extern "C" float sqrtf(float value);

template <class T>
class GameAllocator {
};

namespace std {

// The parts of the libstdc++ vector that this file uses.
template <class T, class Alloc>
class vector {
public:
    unsigned int size() const { return last - first; }
    bool empty() const { return first == last; }
    const T &operator[](unsigned int index) const { return first[index]; }

private:
    T *first;
    T *last;
    T *storage_end;
};

}

namespace glitch {

namespace core {

template <class T>
class vector3d {
public:
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d &other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d &operator=(const vector3d &other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }
    bool operator==(const vector3d &other) const { return X == other.X && Y == other.Y && Z == other.Z; }
    bool operator!=(const vector3d &other) const { return X != other.X || Y != other.Y || Z != other.Z; }
    vector3d operator-(const vector3d &other) const { return vector3d(X - other.X, Y - other.Y, Z - other.Z); }
    vector3d operator+(const vector3d &other) const { return vector3d(X + other.X, Y + other.Y, Z + other.Z); }
    vector3d operator*(T factor) const { return vector3d(X * factor, Y * factor, Z * factor); }
    vector3d &operator/=(T divisor)
    {
        const T factor = 1 / divisor;
        X *= factor;
        Y *= factor;
        Z *= factor;
        return *this;
    }
    T dot(const vector3d &other) const { return X * other.X + Y * other.Y + Z * other.Z; }
    T getLengthSQ() const { return X * X + Y * Y + Z * Z; }
    T getLength() const { return sqrtf(getLengthSQ()); }

    T X, Y, Z;
};

template <class T>
class line3d {
public:
    line3d(const vector3d<T> &a, const vector3d<T> &b) : start(a), end(b) {}
    vector3d<T> getClosestPoint(vector3d<T> point) const
    {
        const vector3d<T> offset = point - start;
        vector3d<T> direction = end - start;
        const T length = direction.getLength();
        if (length != 0) {
            direction /= length;
            const T distance = direction.dot(offset);
            if (distance < 0)
                return start;
            if (distance > length)
                return end;
            return start + direction * distance;
        }
        return end;
    }

    vector3d<T> start, end;
};

}

}

typedef glitch::core::vector3d<float> Vector3;
typedef std::vector<Vector3, GameAllocator<Vector3> > PointList;

// Many files of the game use these members, so GCC does not inline them before the other optimizations. The instances
// have the same effect here. Retail has them out of line too.
template float Vector3::getLength() const;
template Vector3 Vector3::operator+(const Vector3 &) const;
template Vector3 Vector3::operator*(float) const;
template Vector3 &Vector3::operator/=(float);

class GPS {
private:
    void _getClosestPointFrom(const Vector3 &position, const PointList &path, Vector3 &closest, unsigned int &index);
};

void GPS::_getClosestPointFrom(const Vector3 &position, const PointList &path, Vector3 &closest, unsigned int &index)
{
    if (path.empty()) {
        index = -1;
        closest = Vector3();
        return;
    }
    const unsigned int count = path.size() - 1;
    closest = path[0];
    float best = (position - closest).getLengthSQ();
    index = 0;
    int next = 0;
    while (next < int(count)) {
        const unsigned int i = next++;
        if (path[i] != path[next]) {
            const Vector3 point = glitch::core::line3d<float>(path[i], path[next]).getClosestPoint(position);
            const float distance = (position - point).getLengthSQ();
            if (distance < best) {
                best = distance;
                closest = point;
                index = i;
                if (closest == path[next])
                    index = next;
            }
        }
    }
}
