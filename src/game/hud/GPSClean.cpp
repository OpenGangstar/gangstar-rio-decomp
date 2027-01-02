// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-early-inlining
// -fno-early-inlining is fitted and stands for other callers or larger helpers in retail's file, which are not known:
// without it GPS::clean() has 224 bytes in place of 240.

// GPS::clean needs -fno-early-inlining, which repeats the mini-map check after the
// construction of the HUD manager. The other functions of the class are in GPS.cpp.

template <typename T>
class GameAllocator {
};

// The parts of the libstdc++ vector that this file uses.
namespace std {

template <typename T, typename Alloc>
class vector {
public:
    void clear() { last = first; }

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
    vector3d &operator=(const vector3d &other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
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

class Map;
class PhysicAttributes;

class MiniMap {
public:
    void deregisterForMapTracking(int id);
};

class CHudManager {
public:
    static CHudManager *getInstance()
    {
        static CHudManager s_hudManager;
        return &s_hudManager;
    }

    CHudManager();
    ~CHudManager();
    void deregisterForMapTracking(int id)
    {
        if (mini_map != 0)
            mini_map->deregisterForMapTracking(id);
    }

    unsigned char unknown_00[200];
    MiniMap *mini_map;
};

// Partial layout of the route display.
class GPS {
public:
    void clean();

private:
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
    std::vector<Vector3, GameAllocator<Vector3> > path;
    std::vector<Vector3, GameAllocator<Vector3> > positions;
    std::vector<glitch::video::SColor, GameAllocator<glitch::video::SColor> > colors;
    std::vector<unsigned short, GameAllocator<unsigned short> > indices;
};

// Forgets the route and takes its marker (42) off the mini-map.
void GPS::clean()
{
    destination = Vector3();
    unknown_38 = false;
    enabled = false;
    unknown_40 = 0;
    unknown_44 = 0;
    path.clear();
    positions.clear();
    colors.clear();
    indices.clear();
    CHudManager::getInstance()->deregisterForMapTracking(42);
}
