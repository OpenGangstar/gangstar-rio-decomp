// FLAGS: -O3 -fno-strict-aliasing
// Retail passes vectors by hidden reference and copies them member by member
// here, so this vector3d declares its copy functions.
namespace glitch {
namespace core {
template <class T> struct vector3d {
    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d &other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d &operator=(const vector3d &other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }

    T X, Y, Z;
};

template <class T> struct aabbox3d {
    vector3d<T> MinEdge;
    vector3d<T> MaxEdge;
};
}

namespace video {
class SColor {
public:
    SColor(int first, int second, int third, int fourth) : first(first), second(second), third(third), fourth(fourth) {}

    // The order of the channels is not known.
    unsigned char first;
    unsigned char second;
    unsigned char third;
    unsigned char fourth;
};
}
}

typedef glitch::core::vector3d<float> vector3df;
typedef glitch::core::aabbox3d<float> aabbox3df;

namespace std {
template <class T> class vector {
public:
    unsigned int size() const { return static_cast<unsigned int>(last - first); }
    const T &operator[](unsigned int index) const { return *(first + index); }

private:
    T *first;
    T *last;
    T *limit;
};
}

namespace glitch {
namespace scene {
class ISceneNode;
}
}

class Rtti;
typedef void (*SceneNodeCleanup)(int, glitch::scene::ISceneNode *, int, void **);

// The names and the parameters of the virtual functions are those of the retail virtual table; their return types are
// inferred.
class LevelObject {
public:
    virtual const Rtti *GetRtti() const;
    virtual glitch::scene::ISceneNode *grabSceneNode(int, void ***, bool);
    virtual void dropSceneNode();
    virtual SceneNodeCleanup setupSceneNode(int, glitch::scene::ISceneNode *, int, void **);
    virtual void enable();
    virtual void disable();
    virtual ~LevelObject();
    virtual void Release();
    virtual int getProperty(int) const;
    virtual void setProperty(int, int);
    virtual bool isTaggedForKill() const;
    virtual void notify(int, LevelObject *);
    virtual int getTargetingOffset() const;
    virtual void loadSceneNode(bool);
    virtual void WarmUp();
    virtual void OnSpawn();
    virtual void OnDespawn();
    virtual void setSpawnType(int);
    virtual int getSpawnType();
    virtual int getReputationReward() const;
    virtual int getHighlightOffset() const;
    virtual unsigned short GetMeshID() const;
    virtual unsigned short GetMatID() const;
    virtual unsigned short GetTriID() const;
    virtual int GetTriUID() const;
    virtual bool IsVisible() const;
    virtual vector3df GetPosition() const;

    unsigned char unknown_04[104];
    vector3df position;
    unsigned char unknown_78[16];
};

struct SpawnPointInfo {
    int unknown_00;
    vector3df position;
    unsigned char unknown_10[28];
};

class Player : public LevelObject {
public:
    static Player *s_player;
};

class GS3DStuff {
public:
    static void drawCircle(const vector3df &center, float radius, unsigned int segments,
                           const glitch::video::SColor &color);
    static void draw3dAABB(const aabbox3df &box, glitch::video::SColor color);
    static void drawLine(vector3df from, vector3df to, float unknown, glitch::video::SColor color);
};

class SpawnZone : public LevelObject {
public:
    void debug();

private:
    unsigned char unknown_88[16];
    aabbox3df box;
    unsigned char unknown_b0[16];
    std::vector<SpawnPointInfo> points;
    unsigned char unknown_cc[24];
    bool unknown_e4;
};

// Draws the box and the points of the zone, with lines from its center to the player and to the points.
void SpawnZone::debug()
{
    if (!Player::s_player)
        return;
    glitch::video::SColor color(255, 255, 255, 255);
    if (!unknown_e4) {
        color.second = 0;
        color.third = 0;
    }
    vector3df center = position;
    center.Z = Player::s_player->GetPosition().Z + 100.0f;
    GS3DStuff::drawCircle(center, 50.0f, 360, color);
    GS3DStuff::draw3dAABB(box, color);
    GS3DStuff::drawLine(center, Player::s_player->GetPosition(), 0.0f, color);
    vector3df point(0.0f, 0.0f, 0.0f);
    for (int i = 0; i < points.size(); ++i) {
        point = points[i].position;
        point.Z = Player::s_player->GetPosition().Z + 50.0f;
        GS3DStuff::drawCircle(point, 50.0f, 360, color);
        GS3DStuff::drawLine(point, center, 0.0f, color);
    }
}
