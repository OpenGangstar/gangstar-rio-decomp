// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Destruction and registration of the trains, in which retail inlined the container helpers.

#define GAME_VECTOR_GROWTH
#include "../core/LibraryContainers.h"

class Path;
class EngineCar;

namespace std {

// Retail calls the shared copy here.
template <>
size_t vector<EngineCar *>::size() const;

}

namespace vox {
class EmitterHandle {
public:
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

TrainManager::~TrainManager()
{
}

void TrainManager::registerTrain(EngineCar *train)
{
    trains.push_back(train);
    if (currentTrain == -1)
        currentTrain = 0;
}
