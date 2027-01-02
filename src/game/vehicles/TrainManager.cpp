// FLAGS: -O3 -fno-strict-aliasing -fsigned-char

#include "../core/Structs.h"

extern bool g_showPath;
extern bool g_useTrain;

namespace glitch {
namespace core {
template <class T>
class vector3d {
public:
    vector3d() : X(0), Y(0), Z(0) {}

    T X;
    T Y;
    T Z;
};
}
namespace video {
struct SColor {
    SColor(unsigned int red, unsigned int green, unsigned int blue, unsigned int alpha)
    {
        r = red;
        g = green;
        b = blue;
        a = alpha;
    }

    union {
        struct {
            unsigned char r;
            unsigned char g;
            unsigned char b;
            unsigned char a;
        };
        unsigned int value;
    };
};
}
}

typedef glitch::core::vector3d<float> vector3df;

class GS3DStuff {
public:
    static void draw3DLineBuffered(const vector3df &start, const vector3df &end, glitch::video::SColor color);
};

class Path {
public:
    void getWaypoint(int index, vector3df &position) const;
    int getWaypointCount() const { return waypoints.size(); } // Name inferred.

private:
    unsigned char unknown_00[164];
    std::vector<vector3df> waypoints; // Element type inferred from its size of 12 bytes.
};

namespace glitch {
namespace core {
template <typename T> class aabbox3d;
template <typename T> class line3d;
class quaternion;
}

namespace collada {
class CColladaFactory;
}

namespace scene {
class ISceneNode;
}

namespace video {
class IVideoDriver;
}
}

namespace Structs {
struct GameObject;
}

class Character;
class Rtti;
class b2Body;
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

    unsigned char unknown_004_data[356];
    bool unknown_168;
};

class EngineCar;

// The base GameObject of retail is left out here; its slots stand in TrainCar.
class TrainCar : public LevelObject {
public:
    enum Event { EVENT_UNKNOWN }; // Declared by GameObject.

    virtual void CreateBody();
    virtual void Load(const Structs::GameObject &, glitch::collada::CColladaFactory *);
    virtual void setMaxHealth(int);
    virtual void setHealth(int);
    virtual void addHealth(int, bool);
    virtual float isDestroyed() const;
    virtual float isPersistent() const;
    virtual int getThreatFactor() const;
    virtual LevelObject *getAttacker() const;
    virtual void OnEvent(Event, void *);
    virtual bool use(Character *);
    virtual void clearGOFlags();
    virtual void show();
    virtual void hide();
    virtual void repair(bool);
    virtual void setDestroyedState(bool);
    virtual void tagForKill(bool, bool);
    virtual bool isTaggedForKill();
    virtual bool isTargetable();
    virtual void createBody();
    virtual b2Body *getBody();
    virtual void updatePostPhysics(const glitch::core::line3d<float> &, const glitch::core::vector3d<float> &);
    virtual void _handleDestruction(int);
    void setMasterTrainCar(EngineCar *master);
};

class EngineCar : public TrainCar {
public:
    void SetPath(Path *path);
    void SetSpeed(float speed);
    void AppendExplosiveCar(bool unknown);
    void AppendEngineCar(bool unknown);
    void resetPosition();
    void updateVisibility();
    void MoveTrain(float elapsed);
    void disableAll();
    virtual void updatePostPhysics();
};

class GameObjectManager {
public:
    LevelObject *CreateGameObjectFromMetatype(int metatype);

    static GameObjectManager sGom;
};

namespace vox {
class EmitterHandle {
public:
    EmitterHandle(const EmitterHandle &other);
    virtual ~EmitterHandle();

private:
    unsigned char unknown_04[36];
};
}

class TrainManager {
public:
    TrainManager();
    ~TrainManager();
    static TrainManager *getInstance();
    void switchTrain();
    void createAllTrains();
    void destroyAllTrains();
    void updatePrePhysics(float elapsed);
    void updatePostPhysics();
    void registerTrain(EngineCar *train);
    void unregisterTrain(EngineCar *train);
    void updateTrainSounds();

private:
    // All member names are inferred.
    std::vector<Path *> paths;
    std::vector<EngineCar *> trains;
    std::vector<vox::EmitterHandle> sounds;
    bool unknown_24;
    int currentTrain; // -1 when there is no train.
};

TrainManager::TrainManager() : unknown_24(false), currentTrain(-1)
{
}

TrainManager *TrainManager::getInstance()
{
    static TrainManager s_trainManager;
    return &s_trainManager;
}

void TrainManager::switchTrain()
{
    trains[currentTrain]->Stop();
    const int count = trains.size();
    if (count > 0) {
        ++currentTrain;
        if (currentTrain >= count)
            currentTrain = 0;
    } else {
        currentTrain = -1;
    }
    trains[currentTrain]->unknown_168 = false;
}

void TrainManager::createAllTrains()
{
    destroyAllTrains();
    for (int i = 0; i < paths.size(); ++i) {
        EngineCar *train = static_cast<EngineCar *>(GameObjectManager::sGom.CreateGameObjectFromMetatype(214));
        reinterpret_cast<TrainCar *>(train)->setMasterTrainCar(train);
        train->SetPath(paths[i]);
        train->SetSpeed(20.0f);
        train->enable();
        train->AppendExplosiveCar(false);
        train->AppendExplosiveCar(false);
        train->AppendEngineCar(true);
        train->resetPosition();
        currentTrain = 0;
    }
}

void TrainManager::destroyAllTrains()
{
    for (std::vector<EngineCar *>::iterator it = trains.begin(); it != trains.end(); ++it)
        (*it)->disableAll();
    trains.clear();
    currentTrain = -1;
}

void TrainManager::updatePrePhysics(float elapsed)
{
    if (g_showPath) {
        for (size_t i = 0; i < paths.size(); ++i) {
            if (paths[i]) {
                for (int j = 0; j < paths[i]->getWaypointCount() - 1; ++j) {
                    vector3df start;
                    vector3df end;
                    paths[i]->getWaypoint(j, start);
                    paths[i]->getWaypoint(j + 1, end);
                    GS3DStuff::draw3DLineBuffered(start, end, glitch::video::SColor(0, 0, 255, 255));
                }
            }
        }
    }
    for (std::vector<EngineCar *>::iterator it = trains.begin(); it != trains.end(); ++it)
        (*it)->updateVisibility();
    if (g_useTrain && currentTrain >= 0)
        trains[currentTrain]->MoveTrain(elapsed);
}

void TrainManager::updatePostPhysics()
{
    if (g_useTrain)
        for (size_t i = 0; i < trains.size(); ++i)
            trains[i]->updatePostPhysics();
    updateTrainSounds();
}

void TrainManager::unregisterTrain(EngineCar *train)
{
    std::vector<EngineCar *>::iterator it = trains.begin();
    for (; it != trains.end(); ++it)
        if (*it == train)
            trains.erase(it);
    if (currentTrain == int(it.base() - trains.begin().base()))
        --currentTrain;
}
