// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-early-inlining
// -fno-early-inlining is fitted and stands for other callers or larger helpers in retail's file, which are not known:
// without it GPSManager::~GPSManager() has 176 bytes in place of 184.
//
// The destructor of GPSManager alone. Retail places the deletion of the
// material after a repeated function end, which the compiler does only when
// destroy() is inlined late.
void CustomFree(void *memory, int type);

int subtractAndFetch(int *value, int amount); // unnamed in retail; name inferred

namespace glitch {

namespace video {

class CMaterial {
public:
    ~CMaterial();
    void removeFromRootSceneNode() const;

    void drop() const
    {
        if (subtractAndFetch(&references, 1) == 0)
            destroy();
    }

    mutable int references;

private:
    void destroy() const { delete this; } // name inferred
};

inline void intrusive_ptr_release(const CMaterial *material)
{
    if (material->references == 2)
        material->removeFromRootSceneNode();
    material->drop();
}

}

}

namespace boost {

template<class T> class intrusive_ptr {
public:
    ~intrusive_ptr()
    {
        if (px)
            intrusive_ptr_release(px);
    }

private:
    T *px;
};

}

// The array of mission destinations; only its release is needed here.
class DestinationList {
public:
    ~DestinationList()
    {
        if (first)
            CustomFree(first, 0);
    }

private:
    void *first;
    void *last;
    void *limit;
};

class Map;

class GPS {
public:
    ~GPS();
};

class GPSManager {
public:
    ~GPSManager();

private:
    GPS *missionGPS;
    GPS *manualGPS;
    Map *map;
    unsigned char unknown_0c[52];
    boost::intrusive_ptr<glitch::video::CMaterial> material;
    DestinationList missionDestinations;
};

GPSManager::~GPSManager()
{
    delete missionGPS;
    missionGPS = 0;
    delete manualGPS;
    manualGPS = 0;
}
