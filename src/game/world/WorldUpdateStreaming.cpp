// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-ipa-cp --param hot-bb-frequency-fraction=2000 --param inline-unit-growth=0 --param large-unit-insns=755 --param max-jump-thread-duplication-stmts=2
//
// World::UpdateStreaming() alone, because its views of the scene classes differ from those of World.cpp.
// Partial layouts; members named unknown_ have no confirmed use and most other member names are inferred.
//
// The flags after -fsigned-char are fitted and stand in for the original file, which was larger. Only the matching bytes support them:
// - large-unit-insns and inline-unit-growth end the inlining where retail ends it: the last call of __deque_buf_size() stays a call.
//   755 and 756 match.
// - hot-bb-frequency-fraction=2000 lets GCC expand getActiveCamera(), which runs 0.06 times per call here. The normal limit is 0.1.
// - max-jump-thread-duplication-stmts=2 keeps the result of the position test in a register, as in retail.
// - Without -fno-ipa-cp the function has 2,748 bytes.
typedef __SIZE_TYPE__ size_t;

extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);
void CustomFree(void *memory, int hint);

template<class T> class GameAllocator {
public:
    void deallocate(T *pointer, size_t) { CustomFree(pointer, 0); }
};

namespace std {

template<class T> class allocator {
};

size_t __deque_buf_size(size_t size);

template<class T, class Reference, class Pointer> struct _Deque_iterator {
    static size_t _S_buffer_size() { return __deque_buf_size(sizeof(T)); }

    void _M_set_node(T **node)
    {
        _M_node = node;
        _M_first = *node;
        _M_last = _M_first + int(_S_buffer_size());
    }

    T *_M_cur;
    T *_M_first;
    T *_M_last;
    T **_M_node;
};

// Stand-in: `used` stands for the other users of this function in the original file. Retail has its shared copy at 0x389748.
__attribute__((used)) inline size_t __deque_buf_size(size_t size) { return size < 512 ? size_t(512 / size) : size_t(1); }

template<class T, class Allocator = allocator<T> > class deque {
public:
    bool empty() const { return _M_impl._M_finish._M_cur == _M_impl._M_start._M_cur; }
    T &front() { return *_M_impl._M_start._M_cur; }
    void push_back(const T &value);
    void pop_front()
    {
        if (_M_impl._M_start._M_cur != _M_impl._M_start._M_last - 1)
            ++_M_impl._M_start._M_cur;
        else
            _M_pop_front_aux();
    }

private:
    struct _Deque_impl : public Allocator {
        T **_M_map;
        size_t _M_map_size;
        _Deque_iterator<T, T &, T *> _M_start;
        _Deque_iterator<T, T &, T *> _M_finish;
    };

    void _M_deallocate_node(T *node) { _M_impl.Allocator::deallocate(node, __deque_buf_size(sizeof(T))); }
    void _M_pop_front_aux()
    {
        _M_deallocate_node(_M_impl._M_start._M_first);
        _M_impl._M_start._M_set_node(_M_impl._M_start._M_node + 1);
        _M_impl._M_start._M_cur = _M_impl._M_start._M_first;
    }

    _Deque_impl _M_impl;
};

}

namespace glf {

class Mutex {
public:
    void Lock();
    void Unlock();

private:
    unsigned char unknown_00[48];
};

class Thread {
public:
    static void Sleep(unsigned int milliseconds);
};

}

namespace glitch {

void atomicAdd(int *value, int change);
class IReferenceCountedBase {
public:
    void grab() const { atomicAdd(&references, 1); }

    mutable int references;
};

class IReferenceCounted : public IReferenceCountedBase {
public:
    virtual ~IReferenceCounted();
};

void intrusive_ptr_add_ref(const IReferenceCountedBase *object);
void intrusive_ptr_release(const IReferenceCounted *object);

namespace memory {
enum E_MEMORY_HINT { EMH_DEFAULT };
}

}

void *GlitchAlloc(unsigned int size, glitch::memory::E_MEMORY_HINT hint);

namespace boost {

template<class T> class intrusive_ptr {
public:
    intrusive_ptr(T *pointer) : px(pointer)
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    template<class U> intrusive_ptr(const intrusive_ptr<U> &other) : px(other.get())
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    // Stand-in: `used` stands for the other callers in the original file, which delay the expansion.
    __attribute__((used)) intrusive_ptr(const intrusive_ptr &other) : px(other.px)
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    ~intrusive_ptr()
    {
        if (px)
            intrusive_ptr_release(px);
    }

    T *operator->() const
    {
        if (!(px != 0))
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__,
                      "px != 0");
        return px;
    }
    T *get() const { return px; }
    typedef T *intrusive_ptr::*unspecified_bool_type;
    operator unspecified_bool_type() const { return px == 0 ? 0 : &intrusive_ptr::px; }

private:
    T *px;
};

}

namespace glitch {

namespace core {

template<class T> class vector3d {
public:
    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d &other) : X(other.X), Y(other.Y), Z(other.Z) {}

    vector3d operator-(const vector3d &other) const { return vector3d(X - other.X, Y - other.Y, Z - other.Z); }
    vector3d operator*(T factor) const;
    vector3d &operator+=(const vector3d &other)
    {
        X += other.X;
        Y += other.Y;
        Z += other.Z;
        return *this;
    }
    vector3d &normalize();
    T getLength() const;
    T dotProduct(const vector3d &other) const { return X * other.X + Y * other.Y + Z * other.Z; }

    T X;
    T Y;
    T Z;
};

}

namespace video {

class IBuffer : public IReferenceCounted {
public:
    virtual void slot_08();
    virtual void reset(unsigned int size, void *data, bool ownsData);
    virtual void update(int unknown, int unknown2);

    bool needsUpdate() const // name inferred
    {
        if (flags & 0x10)
            return (flags & 6) != 0;
        return true;
    }

    // Creates the buffer in the driver; name inferred.
    void bind()
    {
        if (needsUpdate() && state != 4)
            update(6, 0);
    }

    void *data;
    unsigned char unknown_0c[13];
    unsigned char state;
    unsigned char flags;
};

}

namespace scene {

class SceneNodeBase {
public:
    virtual void slot_000();
};

class ISceneNode : public SceneNodeBase, public virtual IReferenceCounted {
public:
    virtual void slot_004();
    virtual void slot_008();
    virtual void slot_00c();
    virtual void slot_010();
    virtual void slot_014();
    virtual void slot_018();
    virtual void slot_01c();
    virtual void slot_020();
    virtual void slot_024();
    virtual void slot_028();
    virtual void slot_02c();
    virtual void slot_030();
    virtual void slot_034();
    virtual void slot_038();
    virtual void slot_03c();
    virtual void slot_040();
    virtual void slot_044();
    virtual void slot_048();
    virtual void slot_04c();
    virtual void slot_050();
    virtual void slot_054();
    virtual void slot_058();
    virtual void slot_05c();
    virtual void slot_060();
    virtual void slot_064();
    virtual void slot_068();
    virtual void slot_06c();
    virtual void addChild(boost::intrusive_ptr<ISceneNode> child);
    virtual void slot_074();
    virtual void slot_078();
    virtual void remove();
    virtual void slot_080();
    core::vector3d<float> getAbsolutePosition() const;

    unsigned char unknown_04[212];
    ISceneNode *parent;
};

class ICameraSceneNode : public ISceneNode {
public:
    virtual void slot_08c();
    virtual void slot_090();
    virtual void slot_094();
    virtual void slot_098();
    virtual void slot_09c();
    virtual void slot_0a0();
    virtual void slot_0a4();
    virtual void slot_0a8();
    virtual void slot_0ac();
    virtual void slot_0b0();
    virtual void slot_0b4();
    virtual void slot_0b8();
    virtual void slot_0bc();
    virtual void slot_0c0();
    virtual void slot_0c4();
    virtual void slot_0c8();
    virtual void slot_0cc();
    virtual void slot_0d0();
    virtual void slot_0d4();
    virtual void slot_0d8();
    virtual void slot_0dc();
    virtual void slot_0e0();
    virtual void slot_0e4();
    virtual void slot_0e8();
    virtual void slot_0ec();
    virtual void slot_0f0();
    virtual void slot_0f4();
    virtual void slot_0f8();
    virtual void slot_0fc();
    virtual void slot_100();
    virtual const core::vector3d<float> &getTarget() const;
};

inline void intrusive_ptr_add_ref(const ICameraSceneNode *camera)
{
    static_cast<const IReferenceCountedBase *>(camera)->grab();
}

class CSceneManager {
public:

    void *unknown_00;
    boost::intrusive_ptr<ISceneNode> root;
    unsigned char unknown_08[208];
    boost::intrusive_ptr<ICameraSceneNode> activeCamera;
};

class SProactiveMemoryAllocator;

template<class Segment, class Policy, class Allocator> class CStreamedBatchMesh : public IReferenceCounted {
public:
    virtual void slot_008();
    virtual void slot_00c();
    virtual void slot_010();
    virtual void slot_014();
    virtual void slot_018();
    virtual void slot_01c();
    virtual void slot_020();
    virtual void slot_024();
    virtual void slot_028();
    virtual void slot_02c();
    virtual void slot_030();
    virtual void slot_034();
    virtual void slot_038();
    virtual void slot_03c();
    virtual void slot_040();
    virtual void slot_044();
    virtual void slot_048();
    virtual void slot_04c();
    virtual void slot_050();
    virtual void slot_054();
    virtual void slot_058();
    virtual void slot_05c();
    virtual void slot_060();
    virtual void slot_064();
    virtual void slot_068();
    virtual void slot_06c();
    virtual void slot_070();
    virtual void slot_074();
    virtual void slot_078();
    virtual void slot_07c();
    virtual void slot_080();
    virtual void slot_084();
    virtual void slot_088();
    virtual void slot_08c();
    virtual void slot_090();
    virtual void slot_094();
    virtual void clear(bool unknown);

    void reinitVertexBuffer(const boost::intrusive_ptr<video::IBuffer> &buffer);
    void reinitVertexBuffer();

    unsigned char unknown_08[597];
    bool geometryLoaded;
};

template<class Mesh> class CStreamedBatchSceneNode : public ISceneNode {
};

}

}

using glitch::core::vector3d;

void yieldToLoader(); // unnamed in retail; purpose inferred

class SSegmentExtPtr;
class ExtraDataHandlingPolicy;
class SSegmentExt;

typedef glitch::scene::CStreamedBatchMesh<SSegmentExtPtr, ExtraDataHandlingPolicy,
                                          glitch::scene::SProactiveMemoryAllocator>
    StreamedMesh;

class WorldPart {
public:
    void Remove();
    void UpdateStreaming(vector3d<float> &position, float radiusAdd, float radiusSafe, float distance);

    void add(SSegmentExt &segment) { unknown_c4.push_back(&segment); }    // both names inferred
    void remove(SSegmentExt &segment) { unknown_ec.push_back(&segment); }
    bool isLoaded() const
    {
        const bool loaded = mesh->geometryLoaded;
        yieldToLoader();
        return loaded;
    }

    unsigned char unknown_00[32];
    boost::intrusive_ptr<StreamedMesh> mesh;
    boost::intrusive_ptr<glitch::scene::CStreamedBatchSceneNode<StreamedMesh> > node;
    unsigned char unknown_28[156];
    std::deque<SSegmentExt *> unknown_c4;
    std::deque<SSegmentExt *> unknown_ec;
    unsigned char unknown_114[36];
    bool unknown_138;
};

class BatchSegment {
public:
    unsigned char unknown_00[12];
    WorldPart *part;
};

class SSegmentExt {
public:
    unsigned char unknown_00[16];
    BatchSegment *batch;
};

struct PhonePerf {
    unsigned char unknown_00[88];
    unsigned int vertexBufferKilobytes;
    unsigned char unknown_5c[112];
    int cameraLead;
    float velocityLead;
    int unknown_d4;
    float minimumRadiusScale;
    int minimumSpeed;
    int maximumSpeed;
};

class ITimer {
public:
    virtual void slot_000();
    virtual void slot_004();
    virtual void slot_008();
    virtual void update(bool unknown);
};

class Device {
public:
    virtual void slot_000();
    virtual void slot_004();
    virtual void slot_008();
    virtual void slot_00c();
    virtual void slot_010();
    virtual void slot_014();
    virtual void slot_018();
    virtual void slot_01c();
    virtual void slot_020();
    virtual void slot_024();
    virtual void slot_028();
    virtual void slot_02c();
    virtual void slot_030();
    virtual void slot_034();
    virtual ITimer *getTimer();

    unsigned char unknown_04[20];
    glitch::scene::CSceneManager *sceneManager;
};

class Application {
public:
    static Application *s_application;

    unsigned char unknown_00000[0x17abc];
    Device *device;
};

class Vehicle;

namespace glitch {
namespace core {
template <typename T> class aabbox3d;
class quaternion;
}

namespace collada {
class CColladaFactory;
}

namespace video {
class IVideoDriver;
}
}

namespace Structs {
struct GameObjectBasic;
}

class AIController;
class Character;
class LevelObject;
class Rtti;
class Weapon;
class b2Body;
typedef void (*SceneNodeCleanup)(int, glitch::scene::ISceneNode *, int, void **);

// The names and the parameters of the virtual functions are those of the retail virtual table; their return types are
// inferred.
class Player {
public:
    virtual const Rtti *GetRtti() const;
    virtual glitch::scene::ISceneNode *grabSceneNode(int, void ***, bool);
    virtual void dropSceneNode();
    virtual SceneNodeCleanup setupSceneNode(int, glitch::scene::ISceneNode *, int, void **);
    virtual void enable();
    virtual void disable();
    virtual ~Player();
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
    virtual vector3d<float> GetPosition() const;
    virtual const glitch::core::quaternion &GetRotation() const;
    virtual vector3d<float> GetRight() const;
    virtual vector3d<float> GetFront() const;
    virtual void SetPosition(const vector3d<float> &);
    virtual void SetRotation(const vector3d<float> &);
    virtual void SetRotation(const glitch::core::quaternion &);
    virtual void moveTo(LevelObject *);
    virtual b2Body *getBody() const;
    virtual int getMaxHealth() const;
    virtual int getHealth() const;
    virtual bool isDead() const;
    virtual bool isAlive() const;
    virtual float getSpeed() const;
    virtual vector3d<float> getLinearVelocity() const;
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
    virtual void Load(const Structs::GameObjectBasic &, glitch::collada::CColladaFactory *);
    virtual void accelerate(float);
    virtual void brake(float) const;
    virtual void turn(bool, float);
    virtual void motionPitch(float);
    virtual bool hasFinishedEnteringVehicle() const;
    virtual void die(bool, bool);
    virtual void setWeapon(int);
    virtual LevelObject *getAttacker() const;
    virtual void updatePhysic(int);
    virtual void updateSceneNode(int);
    virtual void updateVisibility();
    virtual void render();
    virtual void updateState();
    virtual void setVehicle(Vehicle *);
    virtual Vehicle *getVehicle() const;
    virtual bool isCovered() const;
    virtual void pollForCover();
    virtual void takeCover(bool);
    virtual void leaveCover(bool);
    virtual void debug() const;
    virtual void leaveCombat();
    virtual void fall();
    virtual void land();
    virtual Weapon *getWeapon() const;
    virtual void debug();
    virtual int damageArmor(int);
    virtual int damageAbsorbtion(int);
    virtual void notifyAttacked(LevelObject *);
    virtual void addHealth(int, bool);
    virtual AIController *getAIController() const;
    virtual bool hasGun() const;
    virtual bool isInSnipingHUD() const;

    static const unsigned long long STATE_IN_VEHICLE = 0x100ULL;

    bool hasState(unsigned long long bits) const { return (state & bits) == bits; }
    bool isInVehicle() const { return vehicle && hasState(STATE_IN_VEHICLE); }

    static Player *s_player;

    unsigned char unknown_004[2176];
    Vehicle *vehicle;
    unsigned char unknown_888[48];
    unsigned long long state;
};

class ScriptManager {
public:
    static ScriptManager *getInstance();
    void WaitForStreaming(bool wait);
};

class CStreamTextureManager {
public:
    static CStreamTextureManager *Get();
    void Update();
};

// Stand-ins: these explicit instances stand for the other functions of the original file that use them.
template void std::_Deque_iterator<SSegmentExt *, SSegmentExt *&, SSegmentExt **>::_M_set_node(SSegmentExt ***);
template class boost::intrusive_ptr<glitch::video::IBuffer>;
template class boost::intrusive_ptr<glitch::scene::ISceneNode>;
// Stand-in as well, but retail does not export this one. It changes the estimate for the assertion of the inactive node.
template glitch::scene::CStreamedBatchSceneNode<StreamedMesh> *boost::intrusive_ptr<
    glitch::scene::CStreamedBatchSceneNode<StreamedMesh> >::operator->() const;
template vector3d<float> vector3d<float>::operator-(const vector3d<float> &) const;

extern PhonePerf *gPhonePerf;
extern boost::intrusive_ptr<glitch::video::IBuffer> gVertexBuffer;
extern bool gReprocess;
extern float gLowestLODRangeFactor;

Device *GetDevice();

class World {
public:
    virtual ~World();
    void UpdateStreaming(vector3d<float> &position, float radiusAdd, float radiusSafe);

private:
    unsigned char unknown_04[20];
    unsigned int partCount;
    WorldPart *parts;
    WorldPart *currentPart;
    unsigned char unknown_24[12];
    glf::Mutex mutex;
    std::deque<SSegmentExt *, GameAllocator<SSegmentExt *> > pending;
    std::deque<SSegmentExt *, GameAllocator<SSegmentExt *> > processing;
    void *unknown_b0[3];
    void *objectRoot;
    bool inFirstPart;
    bool vertexBufferLost;
};

class aabbox3d {
public:
    aabbox3d(float x, float y, float z, float X, float Y, float Z) : MinEdge(x, y, z), MaxEdge(X, Y, Z) {}
    bool isPointInside(const vector3d<float> &p) const
    {
        return p.X >= MinEdge.X && p.X <= MaxEdge.X && p.Y >= MinEdge.Y && p.Y <= MaxEdge.Y && p.Z >= MinEdge.Z && p.Z <= MaxEdge.Z;
    }
    vector3d<float> MinEdge;
    vector3d<float> MaxEdge;
};

// Name and form inferred. Retail tests the camera once, and its first use has no assertion, so a plain pointer is used there.
// Stand-in: `used` stands for other callers in the original file. GCC then expands it late, and the call counts in the estimates.
__attribute__((used)) static inline glitch::scene::ICameraSceneNode *getActiveCamera()
{
    if (Application::s_application->device->sceneManager->activeCamera)
        return Application::s_application->device->sceneManager->activeCamera.get();
    return 0;
}

// Name inferred, form fitted: the two returns bring the block behind the test in line, as in retail. Stand-in: `used` stands for other
// callers in the original file. GCC then expands it late, and its call counts in the estimate for the vehicle.
__attribute__((used)) static inline bool hasVelocityLead()
{
    if (gPhonePerf->velocityLead > 0.0f)
        return true;
    return false;
}

void World::UpdateStreaming(vector3d<float> &position, float radiusAdd, float radiusSafe)
{
    if (vertexBufferLost) {
        ScriptManager::getInstance()->WaitForStreaming(true);
        if (!gVertexBuffer->data) {
            const unsigned int size = gPhonePerf->vertexBufferKilobytes * 1024;
            void *data = GlitchAlloc(size, glitch::memory::EMH_DEFAULT);
            gVertexBuffer->reset(size, data, true);
            gVertexBuffer->bind();
        }
        WorldPart *both[2];
        int count = 0;
        // This is the one branch hint of this function. It is a stand-in: retail's second loop is cold after GCC has
        // unrolled the first. The natural form is unknown.
        for (WorldPart *part = parts; __builtin_expect(part != parts + 2, 0); ++part)
            both[count++] = part;
        for (int i = 0; i < count; ++i)
            both[i]->mesh->reinitVertexBuffer(gVertexBuffer);
        vertexBufferLost = false;
        gReprocess = true;
    }

    vector3d<float> center = position;
    if (Player::s_player->isInSnipingHUD()) {
        const boost::intrusive_ptr<glitch::scene::ICameraSceneNode> camera =
            Application::s_application->device->sceneManager->activeCamera;
        const vector3d<float> &target = camera->getTarget();
        const float dX = target.X - position.X;
        const float dY = target.Y - position.Y;
        const float dZ = target.Z - position.Z;
        vector3d<float> direction;
        direction.X = dX;
        direction.Y = dY;
        direction.Z = dZ;
        direction.normalize();
        const float lead = gPhonePerf->cameraLead;
        center.X += lead * direction.X;
        center.Y += lead * direction.Y;
        center.Z += lead * direction.Z;
    }

    mutex.Lock();
    while (!pending.empty()) {
        SSegmentExt *segment = pending.front();
        pending.pop_front();
        segment->batch->part->add(*segment);
    }
    while (!processing.empty()) {
        SSegmentExt *segment = processing.front();
        processing.pop_front();
        segment->batch->part->remove(*segment);
    }
    mutex.Unlock();

    bool changed;
    WorldPart *active;
    WorldPart *inactive;
    WorldPart *first = &parts[0];
    WorldPart *second = &parts[1];
    aabbox3d box(-100206.078125f, -106975.71875f, -100000.0f, 100206.078125f, 100963.078125f, 100000.0f);
    const bool outside = !box.isPointInside(center);
    WorldPart *const previous = currentPart;
    if (!outside) {
        active = first;
        inactive = second;
        changed = active != previous;
        currentPart = active;
        inFirstPart = true;
    } else if (outside) { // fitted: GCC removes this test, but it halves the weight of the arm
        active = second;
        inactive = first;
        changed = active != previous;
        currentPart = active;
        inFirstPart = false;
    }
    inactive->Remove();
    if (inactive->node.get() && changed) {
        while (!inactive->isLoaded()) {
            Application::s_application->device->getTimer()->update(false);
            glf::Thread::Sleep(0);
        }
        inactive->node->remove();
        inactive->mesh->clear(false);
    }

    if (active->node) {
        const vector3d<float> velocity = Player::s_player->getLinearVelocity();
        vector3d<float> direction(velocity);
        direction.normalize();
        vector3d<float> streamed(center);
        float radius = radiusAdd;
        // Nested tests: with isInVehicle() the arm gets 50 percent, and && in one test moves the slots on the stack.
        Player *const player = Player::s_player;
        if (player->isInVehicle()) {
            if (hasVelocityLead())
                streamed += velocity * gPhonePerf->velocityLead;
            const float minimumSpeed = gPhonePerf->minimumSpeed;
            const float maximumSpeed = gPhonePerf->maximumSpeed;
            const float minimumScale = gPhonePerf->minimumRadiusScale;
            const float speed = velocity.getLength();
            float scale = 1.0f;
            // The test of the player is fitted: GCC removes it, because the pointer has been used above, but it lowers the weight of the
            // block. Other functions test the player in the same way, such as GameObject::Release().
            if (minimumSpeed < speed) {
                if (player) {
                    glitch::scene::CSceneManager *sceneManager = Application::s_application->device->sceneManager;
                    if (glitch::scene::ICameraSceneNode *camera = getActiveCamera()) {
                        const vector3d<float> eye = camera->getAbsolutePosition();
                        const vector3d<float> target = sceneManager->activeCamera->getTarget();
                        vector3d<float> view = target - eye;
                        view.normalize();
                        if (direction.dotProduct(view) > -0.75f) {
                            if (speed > maximumSpeed)
                                scale = minimumScale;
                            else
                                scale = 1.0f
                                    - (speed - minimumSpeed) * ((1.0f - minimumScale) / (float(maximumSpeed) - float(minimumSpeed)));
                        }
                    }
                }
            }
            radius = scale * radiusAdd;
            streamed += direction * (1.0f - scale) * radiusAdd;
        }
        if (!active->node->parent)
            GetDevice()->sceneManager->root->addChild(active->node);
        if (changed) {
            active->unknown_138 = true;
            active->mesh->reinitVertexBuffer();
        }
        active->UpdateStreaming(streamed, radius, radiusSafe,
                                (gLowestLODRangeFactor < 1.0f ? gLowestLODRangeFactor : 1.0f) * radius);
    }
    gReprocess = false;
    CStreamTextureManager::Get()->Update();
}
