// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Adapted from the Miami Vindication reconstruction of the same class. Partial layouts;
// members named unknown_ and most other member names are inferred.
#include "LevelObject.h"
#include "GameObjectType.h"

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
    virtual const glf::Rtti *GetRtti() const { return &sRtti; }
    __attribute__((used)) virtual ~Path() {}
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
    static GameObjectType::Enum sType;
};

int Path::getSize() const { return waypoints.size(); }

Path *Path::New(bool unknown)
{
    return new ("../../sources/Game/World/GameObjectManager.h", 227, 1) Path(unknown);
}

LevelObject *Path::NewAndLoad(DataStream &stream, bool unknown)
{
    Structs::Path data;
    data.Read(stream);
    return NewAndLoad(data, unknown);
}

LevelObject *Path::NewAndLoad(const Structs::Path &data, bool unknown)
{
    Path *path = New(unknown);
    path->Load(data, CLightFactory::getInstance());
    path->WarmUp();
    return path;
}

Path::Path(bool unknown) : Transformation(unknown), unknown_94(0.0f, 0.0f, 0.0f, 1.0f) {}

void Path::Release()
{
    waypoints.clear();
    LevelObject::Release();
}

void Path::Load(const Structs::Path &data, glitch::collada::CColladaFactory *)
{
    LevelObject::Load(data, 0);
    for (unsigned int i = 0; i < data.values.size() / 3; ++i)
        addWaypoint(Vector3(data.values[i * 3], data.values[i * 3 + 1], data.values[i * 3 + 2]));
    const_cast<Structs::Path &>(data).values.clear();
}

bool Path::getWaypoint(int index, Vector3 &position) const
{
    if (static_cast<unsigned int>(index) >= waypoints.size())
        return false;
    position = waypoints[index];
    return true;
}

void Path::debug(glitch::video::IVideoDriver *, int highlight)
{
    for (int i = 0; static_cast<unsigned int>(i) < waypoints.size(); ++i) {
        const glitch::video::SColor color =
            i == highlight ? glitch::video::SColor(255, 0, 0, 255) : glitch::video::SColor(255, 255, 255, 255);
        Vector3 position(waypoints[i]);
        position.Z += 50.0f;
        GS3DStuff::drawCircle(position, 100.0f, 360, color);
        if (i == 0)
            GS3DStuff::drawCircle(position, 10.0f, 360, color);
    }
}

Line3 Path::getClosestSegment(const Vector3 &point, Vector3 &closest)
{
    Line3 best(waypoints[0], waypoints[1]);
    closest = waypoints[0];
    float bestDistance = 3.40282347e+38f;
    for (unsigned int i = 0; i < waypoints.size() - 1; ++i) {
        const Line3 segment(waypoints[i], waypoints[i + 1]);
        const Vector3 candidate = CollisionHelpers::getClosestPoint(segment, point);
        const float distance = (candidate - point).getLengthSQ();
        if (bestDistance > distance) {
            closest = candidate;
            bestDistance = distance;
            best = segment;
        }
    }
    return best;
}

GameObjectType::Enum Path::sType = GameObjectType::PATH;
