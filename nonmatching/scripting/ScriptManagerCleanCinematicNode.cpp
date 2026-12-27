// FLAGS: -O3 -fno-early-inlining -fno-strict-aliasing -fsigned-char
// Releases the scene of a cinematic.
#define GAME_VECTOR_FILL
#include "../../src/game/core/LibraryContainers.h"

extern "C" void __assert2(const char *file, int line, const char *function, const char *expression) __attribute__((noreturn));

namespace boost {

template<class T> class intrusive_ptr {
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

    T *get() const { return px; }
    T *operator->() const
    {
        if (!px)
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__, "px != 0");
        return px;
    }
    typedef T *intrusive_ptr::*unspecified_bool_type;
    operator unspecified_bool_type() const { return px == 0 ? 0 : &intrusive_ptr::px; }
    void swap(intrusive_ptr &other)
    {
        T *pointer = px;
        px = other.px;
        other.px = pointer;
    }

private:
    T *px;
};

}

namespace glitch {

class ReferenceCounter {
public:
    void grab() const { __sync_add_and_fetch(&references, 1); }

protected:
    mutable int references;
};

class IReferenceCounted : public ReferenceCounter {
public:
    virtual ~IReferenceCounted();
    virtual void onDelete(); // name inferred

    void drop() const
    {
        if (__sync_sub_and_fetch(&references, 1) == 0) {
            const_cast<IReferenceCounted *>(this)->onDelete();
            delete this;
        }
    }
};

inline void intrusive_ptr_add_ref(const ReferenceCounter *object) { object->grab(); }
inline void intrusive_ptr_release(const IReferenceCounted *object) { object->drop(); }

namespace scene {

class ISceneNode : public virtual IReferenceCounted {
public:
    virtual ~ISceneNode();
    virtual void slot_08();
    virtual void slot_0c();
    virtual void slot_10();
    virtual void slot_14();
    virtual void slot_18();
    virtual void slot_1c();
    virtual void slot_20();
    virtual void slot_24();
    virtual void slot_28();
    virtual void slot_2c();
    virtual void slot_30();
    virtual void slot_34();
    virtual void slot_38();
    virtual void slot_3c();
    virtual void slot_40();
    virtual void slot_44();
    virtual void slot_48();
    virtual void slot_4c();
    virtual void slot_50();
    virtual void slot_54();
    virtual void slot_58();
    virtual void slot_5c();
    virtual void slot_60();
    virtual void slot_64();
    virtual void slot_68();
    virtual void slot_6c();
    virtual void slot_70();
    virtual void slot_74();
    virtual void slot_78();
    virtual void remove(); // name inferred


    unsigned char unknown_04[212];
    ISceneNode *parent; // name inferred
    unsigned char unknown_dc[28];
    unsigned int flags;
};

class ITimelineController;

}
}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

class CineMeshPart {
public:
    virtual ~CineMeshPart();
    virtual void slot_08();
    virtual void slot_0c();
};

class CineMeshOwner {
public:
    virtual ~CineMeshOwner();
    virtual void slot_08();
    virtual void slot_0c();
    virtual void slot_10();
    virtual void slot_14();
    virtual void slot_18();
    virtual void slot_1c();
    virtual void slot_20();
    virtual void slot_24();
    virtual void slot_28();
    virtual void slot_2c();
    virtual void slot_30();
    virtual void slot_34();
    virtual void slot_38();
    virtual void slot_3c();
    virtual void slot_40();
    virtual void slot_44();
    virtual void slot_48();
    virtual void slot_4c();
    virtual void slot_50();
    virtual void slot_54(bool);
};

struct CineMeshActor {
    unsigned char unknown_00[36];
    CineMeshOwner *unknown_24;
    unsigned char unknown_28[12];
    CineMeshPart *unknown_34;
};

class CineMeshReceiver {
public:
    virtual ~CineMeshReceiver();
    virtual void slot_08(CineMeshActor *, int);
};

struct CineMesh {
    boost::intrusive_ptr<glitch::scene::ISceneNode> source;
    glitch::scene::ISceneNode *unknown_04;
    glitch::scene::ISceneNode *target;
    unsigned char unknown_0c[4];
    CineMeshActor *unknown_10;
    CineMeshReceiver *unknown_14;
    bool unknown_18;
    bool isMainCharacter;
};

extern glitch::scene::ISceneNode *gCineScenePositionMarker;

class DayTime {
public:
    static DayTime *Get()
    {
        static DayTime s_dayTime;
        return &s_dayTime;
    }

    DayTime();
    ~DayTime();
    void RemoveCineLights();
    void ClearCinematicLightZone();

private:
    unsigned char unknown_00[4]; // the full size is unknown
};

class SpawnMgr {
public:
    static SpawnMgr *Get();
    void Pause(bool pause);
};

extern std::vector<CineMesh, GameAllocator<CineMesh> > gCineMeshes;
class ScriptManager {
    void cleanCinematicNode();

    unsigned char unknown_000[1344];
    boost::intrusive_ptr<glitch::scene::ISceneNode> cinematicNode;
    boost::intrusive_ptr<glitch::scene::ISceneNode> cinematicRoot; // name inferred
    glitch::scene::ITimelineController *cinematicController;
    unsigned char unknown_54c[36];
    GameString cinematicSound;
};

// Not matching: 1004 bytes against 956. The temporary element and iterator on the retail stack show that the
// list is emptied with resize(0). Retail calls intrusive_ptr_release out of line for the last release.
void ScriptManager::cleanCinematicNode()
{
    DayTime::Get()->RemoveCineLights();
    for (int i = 0; (unsigned int)i < gCineMeshes.size(); ++i) {
        CineMesh &mesh = gCineMeshes[i];
        if (mesh.source) {
            mesh.source->remove();
            mesh.source = 0;
        }
        if (mesh.unknown_10) {
            mesh.unknown_10->unknown_34->slot_0c();
            mesh.unknown_10->unknown_24->slot_54(mesh.unknown_18);
            mesh.unknown_14->slot_08(mesh.unknown_10, 0);
        }
    }
    gCineMeshes.resize(0);
    if (cinematicNode) {
        if (gCineScenePositionMarker)
            gCineScenePositionMarker->remove();
        cinematicNode->remove();
        cinematicRoot = 0;
        cinematicController = 0;
        cinematicNode = 0;
    }
    cinematicSound = "";
}
