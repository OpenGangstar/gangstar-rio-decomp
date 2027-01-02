// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-early-inlining
// -fno-early-inlining is fitted and stands for other callers or larger helpers in retail's file, which are not known:
// without it 23 of the 83 words of Path::getPointAtLength() differ.
// The block order of getPointAtLength needs -fno-early-inlining: retail seems to have inlined the
// larger library functions of its headers only in the later inlining pass.
// Adapted from the Miami Vindication reconstruction of the same class. Partial layouts;
// members named unknown_ and most other member names are inferred.
#include "LevelObject.h"

using glitch::core::quaternion;
typedef glitch::core::vector3d<float> Vector3;

class DataStream {
public:
    int ReadInt();
};

namespace glitch {
namespace core {
template <typename T>
class line3d {
public:
    line3d(const vector3d<T> &start, const vector3d<T> &end) : start(start), end(end) {}
    line3d(const line3d<T> &other) : start(other.start), end(other.end) {}
    line3d<T> &operator=(const line3d<T> &other)
    {
        start = other.start;
        end = other.end;
        return *this;
    }

    vector3d<T> start;
    vector3d<T> end;
};
}
namespace video {
class SColor {
public:
    SColor(unsigned char red, unsigned char green, unsigned char blue, unsigned char alpha)
    {
        this->alpha = alpha;
        this->red = red;
        this->green = green;
        this->blue = blue;
    }

private:
    unsigned char red;
    unsigned char green;
    unsigned char blue;
    unsigned char alpha;
};
}
}

typedef glitch::core::line3d<float> Line3;
typedef std::vector<float, GameAllocator<float> > FloatList;

class GS3DStuff {
public:
    static void drawCircle(const Vector3 &center, float radius, unsigned int segments, const glitch::video::SColor &color);
};

namespace CollisionHelpers {
Vector3 getClosestPoint(const Line3 &line, const Vector3 &point);
}

void find_range(const FloatList &table, const float &value, unsigned int first, unsigned int last, unsigned int &lower,
                unsigned int &upper);

// Unnamed in retail: changes the length of a list of integers.
void resizeList(std::vector<int, GameAllocator<int> > &list, unsigned int length);

namespace Structs {
struct Path : GameObjectBasic {
    void Read(DataStream &stream)
    {
        GameObjectBasic::Read(stream);
        resizeList(values, stream.ReadInt());
        for (int i = 0; static_cast<unsigned int>(i) < values.size(); ++i)
            values[i] = stream.ReadInt();
    }

    std::vector<int, GameAllocator<int> > values; // Three coordinates for each waypoint.
};
}

inline CLightFactory *CLightFactory::getInstance()
{
    static CLightFactory sLightFactory(false);
    return &sLightFactory;
}

class Path : public Transformation {
public:
    Path(bool unknown);
    virtual const glf::Rtti *GetRtti() const;
    virtual ~Path();
    virtual void Release();

    static Path *New(bool unknown);
    static LevelObject *NewAndLoad(DataStream &stream, bool unknown);
    static LevelObject *NewAndLoad(const Structs::Path &data, bool unknown);
    void Load(const Structs::Path &data, glitch::collada::CColladaFactory *factory);
    int getSize() const;
    bool getWaypoint(int index, Vector3 &position) const;
    void addWaypoint(Vector3 point);
    void debug(glitch::video::IVideoDriver *driver, int highlight);
    Vector3 getPointAtLength(float length, unsigned int &segment, bool &atEnd);
    Line3 getClosestSegment(const Vector3 &point, Vector3 &closest);

    static const glf::Rtti sRtti;

private:
    Vector3 unknown_88;
    quaternion unknown_94;
    std::vector<Vector3, GameAllocator<Vector3> > waypoints;
    FloatList lengths; // Distance from the start to each waypoint.
};

// A length outside the path gives an end point and reports it.
Vector3 Path::getPointAtLength(float length, unsigned int &segment, bool &atEnd)
{
    atEnd = false;
    unsigned int lower;
    unsigned int upper;
    find_range(lengths, length, 0, lengths.size() - 1, lower, upper);
    segment = lower;
    if (lower == upper && (lower == 0 || lower == lengths.size() - 1))
        atEnd = true;
    if (lower == upper)
        return waypoints[lower];

    const float t = (length - lengths[lower]) / (lengths[upper] - lengths[lower]);
    const Vector3 from = waypoints[lower];
    const Vector3 to = waypoints[upper];
    const Vector3 step = (to - from) * t;
    return Vector3(from.X + step.X, from.Y + step.Y, from.Z + step.Z);
}
