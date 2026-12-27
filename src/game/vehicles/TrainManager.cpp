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

// Partial interface; only the slots that are called have names.
class LevelObject {
public:
    virtual void unknown_000();
    virtual void unknown_004();
    virtual void unknown_008();
    virtual void unknown_00c();
    virtual void enable();
    virtual void unknown_014();
    virtual void unknown_018();
    virtual void unknown_01c();
    virtual void unknown_020();
    virtual void unknown_024();
    virtual void unknown_028();
    virtual void unknown_02c();
    virtual void unknown_030();
    virtual void unknown_034();
    virtual void unknown_038();
    virtual void unknown_03c();
    virtual void unknown_040();
    virtual void unknown_044();
    virtual void unknown_048();
    virtual void unknown_04c();
    virtual void unknown_050();
    virtual void unknown_054();
    virtual void unknown_058();
    virtual void unknown_05c();
    virtual void unknown_060();
    virtual void unknown_064();
    virtual void unknown_068();
    virtual void unknown_06c();
    virtual void unknown_070();
    virtual void unknown_074();
    virtual void unknown_078();
    virtual void unknown_07c();
    virtual void unknown_080();
    virtual void unknown_084();
    virtual void unknown_088();
    virtual void unknown_08c();
    virtual void unknown_090();
    virtual void unknown_094();
    virtual void unknown_098();
    virtual void unknown_09c();
    virtual void unknown_0a0();
    virtual void unknown_0a4();
    virtual void unknown_0a8();
    virtual void unknown_0ac();
    virtual void unknown_0b0();
    virtual void unknown_0b4();
    virtual void unknown_0b8();
    virtual void unknown_0bc();
    virtual void unknown_0c0();
    virtual void Stop();
    virtual void unknown_0c8();
    virtual void unknown_0cc();
    virtual void unknown_0d0();
    virtual void unknown_0d4();
    virtual void unknown_0d8();
    virtual void unknown_0dc();
    virtual void unknown_0e0();
    virtual void unknown_0e4();
    virtual void unknown_0e8();
    virtual void unknown_0ec();
    virtual void unknown_0f0();
    virtual void unknown_0f4();
    virtual void unknown_0f8();
    virtual void unknown_0fc();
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
    virtual void unknown_140();
    virtual void unknown_144();
    virtual void unknown_148();
    virtual void unknown_14c();
    virtual void unknown_150();
    virtual void unknown_154();
    virtual void unknown_158();
    virtual void unknown_15c();
    virtual void updatePostPhysics(); // Name inferred.

    unsigned char unknown_004_data[356];
    bool unknown_168;
};

class EngineCar : public LevelObject {
public:
    void SetPath(Path *path);
    void SetSpeed(float speed);
    void AppendExplosiveCar(bool unknown);
    void AppendEngineCar(bool unknown);
    void resetPosition();
    void updateVisibility();
    void MoveTrain(float elapsed);
    void disableAll();
};

class TrainCar : public LevelObject {
public:
    void setMasterTrainCar(EngineCar *master);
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
