// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-early-inlining
//
// The deleting and complete destructors of Vehicle. GetRtti is the first virtual function of the class, so its
// definition makes the compiler emit them. The flag was fitted: without it the compiler schedules the release
// of a material differently.
void CustomFree(void *memory, int pool);
// File-local clone at 0xc83ee0 of the library function; the name is invented.
int exchangeAndAdd(int *value, int amount);

template <class T> class GameAllocator {};

namespace std {
template <class T> struct char_traits;
template <class T, class Traits, class Allocator> class basic_string {
public:
    ~basic_string() { rep()->_M_dispose(); }

private:
    struct _Rep {
        void _M_dispose()
        {
            // The comparison as integers gives the operand order of the retail code.
            if (__builtin_expect(reinterpret_cast<unsigned long>(this) != reinterpret_cast<unsigned long>(&_S_empty_rep()), false)) {
                if (exchangeAndAdd(&references, -1) <= 0)
                    CustomFree(this, 0);
            }
        }

        static _Rep &_S_empty_rep() { return *reinterpret_cast<_Rep *>(&_S_empty_rep_storage); }

        T *text() { return reinterpret_cast<T *>(this + 1); }
        unsigned int length;
        unsigned int capacity;
        int references;
        static unsigned int _S_empty_rep_storage[];
    };

    _Rep *rep() const { return reinterpret_cast<_Rep *>(data) - 1; }

    T *data;
};

template <class T, class Allocator> class _Vector_base {
public:
    ~_Vector_base() { _M_deallocate(first, capacityEnd - first); }
    void _M_deallocate(T *elements, unsigned int)
    {
        if (elements)
            CustomFree(elements, 0);
    }

protected:
    T *first;
    T *last;
    T *capacityEnd;
};

template <class T, class Allocator> class vector : protected _Vector_base<T, Allocator> {
public:
    ~vector() { destroy(this->first, this->last); }

private:
    static void destroy(T *element, T *end)
    {
        for (; element != end; ++element)
            element->~T();
    }
};
}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;
typedef std::vector<int, GameAllocator<int> > IntVector;  // the element types are unknown

namespace glitch {
// File-local clone at 0x386c78; the name is invented.
int atomicSubtract(int *value, int amount);

class IReferenceCounted {
public:
    virtual ~IReferenceCounted();
    virtual void finalize();
    void drop() const
    {
        if (atomicSubtract(&references, 1) == 0) {
            const_cast<IReferenceCounted *>(this)->finalize();
            delete this;
        }
    }

private:
    mutable int references;
};

inline void intrusive_ptr_release(const IReferenceCounted *object) { object->drop(); }

namespace scene {
class ISceneNodeAnimator : virtual public IReferenceCounted {
public:
    virtual ~ISceneNodeAnimator();
};
}

namespace video {
class CMaterial {
public:
    ~CMaterial();
    void removeFromRootSceneNode() const;

    mutable int references;
};

inline void intrusive_ptr_release(const CMaterial *material)
{
    if (material->references == 2)
        material->removeFromRootSceneNode();
    if (atomicSubtract(&material->references, 1) == 0) {
        material->~CMaterial();
        operator delete(const_cast<CMaterial *>(material));
    }
}
}
}

namespace boost {
template <class T> class intrusive_ptr {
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

namespace vox {
class EmitterHandle {
public:
    virtual ~EmitterHandle();

private:
    unsigned char unknown_04[36];
};
}

class CollisionMesh {
public:
    ~CollisionMesh();

private:
    unsigned char unknown_00[60];
};

struct Rtti;
class LevelObject;

class ILevelObject {
public:
    virtual const Rtti *GetRtti() const;
};

class IEventTarget {
public:
    virtual void notify(int event, LevelObject *source);
};

namespace glitch {
namespace core {
template <typename T> class aabbox3d;
class quaternion;
template <typename T> class vector3d;
}

namespace scene {
class ISceneNode;
}

namespace video {
class IVideoDriver;
}
}

namespace Structs {
struct Vehicle;
}

class Box2DUserInfo;
class Character;
class TireSmoke;
class Trail;
class Vehicle;
class b2Body;
struct b2Fixture;
typedef void (*SceneNodeCleanup)(int, glitch::scene::ISceneNode *, int, void **);

// The slots follow the retail virtual table.
class LevelObject : public ILevelObject, public IEventTarget {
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
    virtual float getTargetingOffset() const;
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
    virtual glitch::core::vector3d<float> GetPosition() const;
    virtual const glitch::core::quaternion &GetRotation() const;
    virtual glitch::core::vector3d<float> GetRight() const;
    virtual glitch::core::vector3d<float> GetFront() const;
    virtual void SetPosition(const glitch::core::vector3d<float> &);
    virtual void SetRotation(const glitch::core::vector3d<float> &);
    virtual void SetRotation(const glitch::core::quaternion &);
    virtual void moveTo(LevelObject *);
    virtual b2Body *getBody() const;
    virtual int getMaxHealth() const;
    virtual int getHealth() const;
    virtual bool isDead() const;
    virtual bool isAlive() const;
    virtual float getSpeed() const;
    virtual glitch::core::vector3d<float> getLinearVelocity() const;
    virtual float getHeight() const;
    virtual float getLockScale() const;
    virtual float getLockOffset() const;
    virtual void notifyTargeted(bool, Character *);
    virtual glitch::scene::ISceneNode *getSkinMesh();
    virtual const glitch::core::aabbox3d<float> &getBoundingBox();
    virtual void Update(int);
    virtual void Stop();
    virtual void init();
    virtual void clean();
    virtual int applyDamage(int, int, LevelObject *, int);
    virtual void debug(glitch::video::IVideoDriver *);
    virtual int playSFX(int);
    virtual void hide(bool);
    virtual void show(bool);
    virtual void notifyDespawned(LevelObject *);
    virtual void *getSunOcclusion();
    virtual float updateSunOcclusion();
    virtual unsigned char onSetLod(unsigned char);
    virtual bool hasLod() const;
    virtual bool canDelete() const;
    virtual void addToDebugger();
    virtual void removeFromDebugger();

private:
    unsigned char unknown_08[100];
};

// Only the members that the destructor releases have their types here.
class Vehicle : public LevelObject {
public:
    virtual const Rtti *GetRtti() const;
    virtual glitch::scene::ISceneNode *grabSceneNode(int, void ***, bool);
    virtual void dropSceneNode();
    virtual SceneNodeCleanup setupSceneNode(int, glitch::scene::ISceneNode *, int, void **);
    virtual void enable();
    virtual void disable();
    __attribute__((noinline)) virtual ~Vehicle() {}
    virtual void Release();
    virtual int getProperty(int) const;
    virtual void setProperty(int, int);
    virtual bool isTaggedForKill() const;
    virtual float getTargetingOffset() const;
    virtual void loadSceneNode(bool);
    virtual void WarmUp();
    virtual void OnSpawn();
    virtual void OnDespawn();
    virtual void setSpawnType(int);
    virtual int getSpawnType();
    virtual int getHighlightOffset() const;
    virtual void SetPosition(const glitch::core::vector3d<float> &);
    virtual void SetRotation(const glitch::core::quaternion &);
    virtual b2Body *getBody() const;
    virtual int getMaxHealth() const;
    virtual int getHealth() const;
    virtual bool isDead() const;
    virtual bool isAlive() const;
    virtual float getSpeed() const;
    virtual glitch::core::vector3d<float> getLinearVelocity() const;
    virtual float getHeight() const;
    virtual void notifyTargeted(bool, Character *);
    virtual glitch::scene::ISceneNode *getSkinMesh();
    virtual const glitch::core::aabbox3d<float> &getBoundingBox();
    virtual void Update(int);
    virtual void Stop();
    virtual void init();
    virtual void clean();
    virtual int applyDamage(int, int, LevelObject *, int);
    virtual void debug(glitch::video::IVideoDriver *);
    virtual void hide(bool);
    virtual void notifyDespawned(LevelObject *);
    virtual void *getSunOcclusion();
    virtual unsigned char onSetLod(unsigned char);
    virtual bool hasLod() const;
    virtual void addToDebugger();
    virtual void removeFromDebugger();
    virtual void UpdateCarSounds();
    virtual void menuCleanup();
    virtual void crush(Vehicle *);
    virtual void Load(const Structs::Vehicle &);
    virtual void loadExtraNodeElements();
    virtual void startDriving();
    virtual void stopDriving();
    virtual void playDriveSfx(unsigned int);
    virtual void spinWheels(float);
    virtual void turn(bool, float);
    virtual void motionPitch(float);
    virtual void step();
    virtual void stepPhysic();
    virtual void CreateBody();
    virtual void CreateWheels(Box2DUserInfo *);
    virtual void DestroyWheels();
    virtual void ResetBodyPosition();
    virtual float GetTireGrip() const;
    virtual void setTransparent(bool, float);
    virtual bool hasWheels() const;
    virtual bool shouldOverrideCharacterTurn() const;
    virtual bool shouldOverrideCharacterLean() const;
    virtual float getTurnIntensity() const;
    virtual float turningRight() const;
    virtual float GetBraking();
    virtual void _processAccel(int);
    virtual void _processBrake(int);
    virtual void _processReverse(int);
    virtual void _applyStopCondition();
    virtual void _handleDestruction(int);
    virtual void _setFire(int);
    virtual void _cleanupSounds(bool);
    virtual void loadExplosion() = 0;
    virtual void loadExplosion(char const *);
    virtual bool isStopped() const;
    virtual void explode(bool, bool);
    virtual void postExplosion();
    virtual void UpdatePhysic(float) = 0;
    virtual void UpdateCarTireTrails(int, int);
    virtual void PostLoad(bool);
    virtual Trail **getTrails() const;
    virtual TireSmoke **getTireSmoke() const;
    virtual void setCollisionParams(glitch::core::vector3d<float>, glitch::core::vector3d<float>, int, Vehicle *);
    virtual int mustProcessCollision() const;
    virtual void collision(float);
    virtual const char *getImpactSound(float, int, Vehicle *) const;
    virtual void respondToCollision(const glitch::core::vector3d<float> &, float) = 0;
    virtual float getMaxSpeed() const;
    virtual bool isDoorClear(int, Character const *, b2Fixture **, bool) const;
    virtual bool isAnyDoorClear(Character const *);
    virtual void removeGlow();

    static const Rtti sRtti;

private:
    std::vector<boost::intrusive_ptr<glitch::video::CMaterial>, GameAllocator<boost::intrusive_ptr<glitch::video::CMaterial> > > materials;
    IntVector unknown_078;
    unsigned char unknown_084_[28];
    CollisionMesh collisionMesh;
    unsigned char unknown_0dc_[228];
    vox::EmitterHandle unknown_1c0;
    unsigned char unknown_1e8_[156];
    IntVector unknown_284;
    unsigned char unknown_290_[288];
    GameString unknown_3b0;
    GameString unknown_3b4;
    vox::EmitterHandle unknown_3b8;
    vox::EmitterHandle unknown_3e0;
    vox::EmitterHandle unknown_408;
    vox::EmitterHandle unknown_430;
    unsigned char unknown_458_[12];
    GameString smallImpactSound;
    GameString mediumImpactSound;
    GameString hardImpactSound;
    unsigned char unknown_470_[44];
    IntVector unknown_49c;
    IntVector unknown_4a8;
    IntVector unknown_4b4;
    IntVector unknown_4c0;
    IntVector unknown_4cc;
    IntVector unknown_4d8;
    unsigned char unknown_4e4_[276];
    vox::EmitterHandle turretHandle;
    vox::EmitterHandle unknown_620;
    vox::EmitterHandle unknown_648;
    vox::EmitterHandle unknown_670;
    unsigned char unknown_698_[24];
    boost::intrusive_ptr<glitch::scene::ISceneNodeAnimator> explosionAnimator;
    unsigned char unknown_6b4_[56];
    IntVector unknown_6ec;
    unsigned char unknown_6f8_[160];
    vox::EmitterHandle unknown_798;
};

const Rtti *Vehicle::GetRtti() const { return &sRtti; }
