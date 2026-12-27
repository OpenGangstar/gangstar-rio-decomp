// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Partial layouts; the names without a symbol in the binary are inferred from their use.
#include <stddef.h>

extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);
void *CustomAlloc(size_t size, const char *file, int line, int hint);
void operator delete(void *memory);

inline void *operator new[](size_t size, const char *file, int line, int hint)
{
    return CustomAlloc(size, file, line, hint);
}

template <class T>
class GameAllocator;

namespace std {
template <class T, class Allocator>
class vector {
public:
    size_t size() const { return finish - start; }
    T &back() const { return *(finish - 1); }
    T &operator[](size_t index) const { return *(start + index); }

private:
    T *start;
    T *finish;
    T *endOfStorage;
};
}

namespace boost {
template <class T>
class intrusive_ptr {
public:
    intrusive_ptr(const intrusive_ptr &other) : px(other.px)
    {
        if (px != 0)
            intrusive_ptr_add_ref(px);
    }
    ~intrusive_ptr()
    {
        if (px != 0)
            intrusive_ptr_release(px);
    }
    T *operator->() const
    {
        if (!(px != 0))
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__, "px != 0");
        return px;
    }
    T *get() const { return px; }

private:
    T *px;
};
}

namespace gameswf {
struct RenderState;
}

namespace glitch {
namespace core {
template <class T>
class vector2d {
public:
    // Written through the array; with X and Y the compiler picks other loop counters for new vector2di[].
    vector2d() { V[0] = 0; V[1] = 0; }
    vector2d(T x, T y) { X = x; Y = y; }
    vector2d(const vector2d &other) { X = other.X; Y = other.Y; }
    vector2d &operator=(const vector2d &other)
    {
        X = other.X;
        Y = other.Y;
        return *this;
    }
    bool operator!=(const vector2d &other) const { return X != other.X || Y != other.Y; }

    union {
        struct {
            T X, Y;
        };
        T V[2];
    };
};

template <class T>
class vector3d {
public:
    T X, Y, Z;
};

template <class T>
struct dimension2d {
    T Width, Height;
};

template <class T>
class rect {
public:
    vector2d<T> UpperLeftCorner;
    vector2d<T> LowerRightCorner;
};

template <class T>
class CMatrix4;
extern const CMatrix4<float> IdentityMatrix;

namespace detail {
namespace sidedcollection {
struct SValueTraits;
}

// The values that a manager keeps, looked up by their number.
template <class T, class Id, bool Flag, class Properties, class Traits>
class SIDedCollection {
public:
    T get(Id id) const { return id < values.size() ? values[id].value : Invalid; }

private:
    struct SEntry {
        T value;
        void *name;
    };

    static T Invalid;

    unsigned char unknown_00[24];
    std::vector<SEntry, GameAllocator<SEntry> > values;
};
}
}

namespace video {
enum E_TRANSFORMATION_STATE { ETS_0 = 0 };

struct SColor {
    unsigned char r, g, b, a;
};

class ITexture {
public:
    const core::dimension2d<int> &getSize() const { return size; }

private:
    unsigned char unknown_00[24];
    core::dimension2d<int> size;
};

class CMaterialRenderer {
public:
    ~CMaterialRenderer();

    mutable int references;
};

inline void intrusive_ptr_add_ref(const CMaterialRenderer *renderer)
{
    __sync_add_and_fetch(&renderer->references, 1);
}

inline void intrusive_ptr_release(const CMaterialRenderer *renderer)
{
    if (__sync_sub_and_fetch(&renderer->references, 1) == 0)
        delete renderer;
}

class CMaterial {
public:
    static boost::intrusive_ptr<CMaterial> allocate(const boost::intrusive_ptr<CMaterialRenderer> &renderer,
                                                    const char *name, unsigned char unknown);
    unsigned char getTechnique() const;
};

void intrusive_ptr_add_ref(const CMaterial *material);
}
}

namespace boost {
template <>
intrusive_ptr<glitch::video::CMaterial>::~intrusive_ptr();
}

namespace glitch {
namespace video {
namespace detail {
namespace materialrenderermanager {
struct SProperties;
}
}

class CMaterialRendererManager
    : public core::detail::SIDedCollection<boost::intrusive_ptr<CMaterialRenderer>, unsigned short, false,
                                           detail::materialrenderermanager::SProperties,
                                           core::detail::sidedcollection::SValueTraits> {
};

class CVertexAttributeMap;

class IVideoDriver {
public:
    void setMaterial(const boost::intrusive_ptr<CMaterial> &material, unsigned char technique,
                     const boost::intrusive_ptr<CVertexAttributeMap> *attributes);
    CMaterialRendererManager *getMaterialRendererManager() const { return materials; }

    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void unknown_10();
    virtual void unknown_14();
    virtual void unknown_18();
    virtual void unknown_1c();
    virtual void unknown_20();
    virtual void unknown_24();
    virtual void unknown_28();
    virtual void unknown_2c();
    virtual void draw2DLines(const core::vector2d<int> *positions, const unsigned short *indexes, const SColor *colors,
                             unsigned int indexCount, unsigned int lineCount);
    virtual void unknown_34();
    virtual void unknown_38();
    virtual void unknown_3c();
    virtual void unknown_40();
    virtual void unknown_44();
    virtual void unknown_48();
    virtual void setTransform(E_TRANSFORMATION_STATE state, const core::CMatrix4<float> &matrix);

private:
    unsigned char unknownData_04[192];
    CMaterialRendererManager *materials;
};
}
}

typedef glitch::core::vector2d<int> vector2di;
typedef glitch::core::vector2d<float> vector2df;

glitch::video::IVideoDriver *GetVideoDriver();

struct RttiInfo {
    const char *name;
    const RttiInfo *base;
};

class StateBase {
public:
    virtual ~StateBase();
    virtual const RttiInfo *GetRtti() const;

    bool isKindOf(const RttiInfo &wanted) const
    {
        for (const RttiInfo *type = GetRtti(); type; type = type->base) {
            if (type == &wanted)
                return true;
        }
        return false;
    }
};

class GSInGameMenu : public StateBase {
public:
    static RttiInfo sRtti;

    unsigned char unknown_04[68];
    vector2di mapPosition;
    unsigned char unknown_50[24];
    vector2di drawnGpsPosition;
    vector2di gpsPosition;
    unsigned char unknown_78[3];
    bool gpsPositionSet;
    unsigned char unknown_7c[24];
    float mapZoom;
};

class StateMachine {
public:
    static StateMachine *getInstance();

    template <class State>
    State *getStateT() const
    {
        StateBase *state = states.size() ? states.back() : 0;
        State *result = 0;
        if (state && state->isKindOf(State::sRtti))
            result = static_cast<State *>(state);
        return result;
    }

private:
    unsigned char unknown_00[16];
    std::vector<StateBase *, GameAllocator<StateBase *> > states;
};

class GPS {
public:
    bool isGPSEnabled() const;
};

class Map {
public:
    boost::intrusive_ptr<glitch::video::ITexture> texture;
    unsigned char unknown_04[44];
    glitch::core::rect<float> bounds;
};

class GPSManager {
public:
    static GPSManager *getInstance();
    void drawGPS();
    bool isGPSEnabled() const { return missionGPS->isGPSEnabled() || manualGPS->isGPSEnabled(); }
    GPS *missionGPS;
    GPS *manualGPS;
    Map *map;
    int unknown_0c;
    vector2df offset;
    vector2df position;
    vector2df scale;
    float angle;
    bool unknown_2c;
};

class InGameMenuLayout {
public:
    void drawGpsDestination(vector2di position);
};

class MenuMgr {
public:
    static MenuMgr *getInstance();

    unsigned char unknown_00[24];
    InGameMenuLayout *inGameMenuLayout;
};

struct MetatypeInfo {
    unsigned char unknown_00[16];
    int type;
    unsigned char unknown_14[36];
};

class GameObjectManager {
public:
    bool isCar(int metatype) const { return metatypes[metatype].type == 4; }
    bool isMotorcycle(int metatype) const { return metatypes[metatype].type == 5; }

    static GameObjectManager sGom;

private:
    unsigned char unknown_00[16];
    MetatypeInfo *metatypes;
};

class LevelObject {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void unknown_10();
    virtual void unknown_14();
    virtual void unknown_18();
    virtual void unknown_1c();
    virtual void unknown_20();
    virtual void unknown_24();
    virtual void unknown_28();
    virtual void unknown_2c();
    virtual void unknown_30();
    virtual void unknown_34();
    virtual void unknown_38();
    virtual void unknown_3c();
    virtual void unknown_40();
    virtual void unknown_44();
    virtual void unknown_48();
    virtual void unknown_4c();
    virtual void unknown_50();
    virtual void unknown_54();
    virtual void unknown_58();
    virtual void unknown_5c();
    virtual void unknown_60();
    virtual void unknown_64();
    virtual void unknown_68();
    virtual void unknown_6c();
    virtual void unknown_70();
    virtual void unknown_74();
    virtual void unknown_78();
    virtual void unknown_7c();
    virtual void unknown_80();
    virtual void unknown_84();
    virtual void unknown_88();
    virtual void unknown_8c();
    virtual void unknown_90();
    virtual void unknown_94();
    virtual void unknown_98();
    virtual void unknown_9c();
    virtual void unknown_a0();
    virtual void unknown_a4();
    virtual void unknown_a8();
    virtual void unknown_ac();
    virtual void unknown_b0();
    virtual void unknown_b4();
    virtual void unknown_b8();
    virtual void unknown_bc();
    virtual void unknown_c0();
    virtual void unknown_c4();
    virtual void unknown_c8();
    virtual void unknown_cc();
    virtual void unknown_d0();
    virtual void unknown_d4();
    virtual void unknown_d8();
    virtual void unknown_dc();
    virtual void unknown_e0();
    virtual void unknown_e4();
    virtual void unknown_e8();
    virtual void unknown_ec();
    virtual void unknown_f0();
    virtual void unknown_f4();
    virtual void unknown_f8();
    virtual void unknown_fc();
    virtual void unknown_100();
    virtual void unknown_104();
    virtual void unknown_108();
    virtual void unknown_10c();
    virtual void unknown_110();
    virtual void unknown_114();
    virtual void unknown_118();
    virtual void unknown_11c();
    virtual void unknown_120();
    virtual void unknown_124();
    virtual void unknown_128();
    virtual void unknown_12c();
    virtual void unknown_130();
    virtual void unknown_134();
    virtual void unknown_138();
    virtual void unknown_13c();
    virtual LevelObject *getVehicle() const;

    unsigned char unknownData_04[76];
    int metatype;
};

class Player : public LevelObject {
public:
    static Player *s_player;
};

class Application {
public:
    static Application *s_application;
    void GetScreenScaleFactors(float &scaleX, float &scaleY) const;
};

class GS3DStuff {
public:
    static std::vector<glitch::core::vector3d<float>, GameAllocator<glitch::core::vector3d<float> > > BufferedLinePositions;
    static std::vector<glitch::video::SColor, GameAllocator<glitch::video::SColor> > BufferedLineColor;
    static std::vector<unsigned short, GameAllocator<unsigned short> > BufferedLineIndexes;
};

extern bool gDrawDebugOnMap;

// The menu movie counts in twentieths of a pixel.
static const int TWIPS = 20;

// Draws the route, and the queued debug lines, on the map of the in-game menu.
void DrawGPSCallback(gameswf::RenderState &, void *)
{
    if (!StateMachine::getInstance()->getStateT<GSInGameMenu>())
        return;
    GSInGameMenu *menu = StateMachine::getInstance()->getStateT<GSInGameMenu>();
    GPSManager *gps = GPSManager::getInstance();
    if (!gps->manualGPS->isGPSEnabled() && vector2di(menu->drawnGpsPosition) != vector2di(-1, -1)) {
        menu->drawnGpsPosition = vector2di(-1, -1);
        MenuMgr::getInstance()->inGameMenuLayout->drawGpsDestination(vector2di(-1, -1));
    }
    if (gps->isGPSEnabled()) {
        if (menu->gpsPositionSet) {
            menu->drawnGpsPosition.Y = menu->gpsPosition.Y;
            menu->drawnGpsPosition.X = menu->gpsPosition.X;
            if (gps->manualGPS->isGPSEnabled())
                MenuMgr::getInstance()->inGameMenuLayout->drawGpsDestination(menu->gpsPosition);
            menu->gpsPositionSet = false;
        }
        if (gps->isGPSEnabled()) {
            gps->offset = vector2df(0.0f, 0.0f);
            gps->angle = -0.0f;
            gps->position = vector2df(menu->mapPosition.X * 20.0f, menu->mapPosition.Y * 20.0f);
            gps->scale = vector2df(menu->mapZoom * 20.0f, menu->mapZoom * 20.0f);
            gps->unknown_2c = false;
            LevelObject *vehicle = Player::s_player->getVehicle();
            if (vehicle) {
                const int metatype = vehicle->metatype;
                if (GameObjectManager::sGom.isCar(metatype) || GameObjectManager::sGom.isMotorcycle(metatype) ||
                    metatype == 5)
                    gps->drawGPS();
            }
        }
    }
    if (gDrawDebugOnMap) {
        float scaleX = 0.0f;
        float scaleY = 0.0f;
        Application::s_application->GetScreenScaleFactors(scaleX, scaleY);
        Map *map = GPSManager::getInstance()->map;
        const glitch::core::rect<float> bounds = map->bounds;
        const glitch::core::dimension2d<int> size = map->texture->getSize();
        boost::intrusive_ptr<glitch::video::CMaterial> material =
            glitch::video::CMaterial::allocate(GetVideoDriver()->getMaterialRendererManager()->get(0), 0, 0);
        GetVideoDriver()->setMaterial(material, material.get() ? material.get()->getTechnique() : 0xff, 0);
        GetVideoDriver()->setTransform(glitch::video::ETS_0, glitch::core::IdentityMatrix);
        const int count = GS3DStuff::BufferedLinePositions.size();
        if (count > 0) {
            vector2di *points =
                new ("../../project_vs2008/../sources_spec/Game/Menus/NativeMenuMgr.cpp", 2040, 2) vector2di[count];
            for (int i = 0; i < count; ++i) {
                const glitch::core::vector3d<float> &line = GS3DStuff::BufferedLinePositions[i];
                const float scale = menu->mapZoom;
                const float x = size.Width * line.X / (bounds.LowerRightCorner.X - bounds.UpperLeftCorner.X) +
                                size.Width * 0.5f;
                const float y = size.Height * line.Y / (bounds.UpperLeftCorner.Y - bounds.LowerRightCorner.Y) +
                                size.Height * 0.5f;
                points[i] = vector2di(static_cast<int>(menu->mapPosition.X + (x) * scale) * TWIPS,
                                      static_cast<int>(menu->mapPosition.Y + (y) * scale) * TWIPS);
            }
            const int last = (GS3DStuff::BufferedLineIndexes.size() - 1) >> 16;
            for (int i = 0; i <= last; ++i) {
                GetVideoDriver()->draw2DLines(
                    &points[i * 0x10000], &GS3DStuff::BufferedLineIndexes[i * 0x10000],
                    &GS3DStuff::BufferedLineColor[i * 0x10000],
                    i == last ? GS3DStuff::BufferedLineIndexes.size() & 0xffff : 0x10000,
                    i == last ? (GS3DStuff::BufferedLineColor.size() & 0xffff) / 2 : 0x8000);
            }
            delete points;
        }
    }
}
