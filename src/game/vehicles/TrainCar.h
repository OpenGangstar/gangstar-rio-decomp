#ifndef GANGSTAR_RIO_VEHICLES_TRAINCAR_H
#define GANGSTAR_RIO_VEHICLES_TRAINCAR_H

#include "../world/GameObject.h"
#include "../world/GameObjectType.h"

namespace glitch {
namespace core {
template <typename T> class line3d;
}
} // namespace glitch

// Partial layout. Members named unknown_ have no confirmed use; the other names follow their use.

class EngineCar;

namespace Structs {
struct TrainCar : GameObject {
};
} // namespace Structs

// One car of a train, pulled along the track by an EngineCar.
class TrainCar : public GameObject {
public:
    TrainCar(bool unknown);
    virtual const glf::Rtti *GetRtti() const { return &sRtti; }
    virtual void enable();
    virtual void disable();
    virtual ~TrainCar() {}
    virtual void Release();
    virtual glitch::core::vector3d<float> GetFront() const;
    virtual void SetPosition(const glitch::core::vector3d<float> &position);
    virtual void SetRotation(const glitch::core::vector3d<float> &direction);
    virtual void Update(int) {}
    virtual void init();
    virtual void clean();
    virtual bool canDelete() const { return false; }
    virtual void show();
    virtual void hide();
    virtual void repair(bool) {}
    virtual void createBody();
    virtual b2Body *getBody() { return body; }
    virtual void updatePostPhysics(const glitch::core::line3d<float> &track, const glitch::core::vector3d<float> &position);
    virtual void _handleDestruction(int) {}

    static TrainCar *New(bool unknown);
    static TrainCar *NewAndLoad(DataStream &stream, bool unknown);
    static TrainCar *NewAndLoad(const Structs::TrainCar &data, bool unknown);
    void Load(const Structs::TrainCar &data);
    void setMasterTrainCar(EngineCar *car);
    EngineCar *getMasterTrainCar();
    void resetMasterTrainCar();
    void setSoundVolume(float volume);
    void removeCollisions();

    static const glf::Rtti sRtti;

protected:
    int unknown_108[4];
    float unknown_118;
    float unknown_11c;
    int unknown_120;
    float unknown_124;
    float unknown_128;
    float unknown_12c;
    int wheelCount;                      // 0x130
    glitch::scene::ISceneNode **wheels;  // 0x134
    unsigned int wheelRadius;            // Half the height of the box of a wheel; meaning inferred.
    int unknown_13c[2];
    bool isReversed; // 0x144
    float soundVolume;
    int unknown_14c;
    float unknown_150;
    EngineCar *masterTrainCar; // 0x154
    static GameObjectType::Enum sType;
};

#endif
