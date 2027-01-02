// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "TrainCar.h"
#include "../world/GameObjectType.h"

namespace Structs {
struct PassengerCar : TrainCar {
};
}

class PassengerCar : public TrainCar {
public:
    PassengerCar(bool unknown);
    virtual const glf::Rtti *GetRtti() const;
    virtual void init();

    static PassengerCar *New(bool unknown);
    static PassengerCar *NewAndLoad(DataStream &stream, bool unknown);
    static PassengerCar *NewAndLoad(const Structs::PassengerCar &data, bool unknown);
    void Load(const Structs::PassengerCar &data);

    static const glf::Rtti sRtti;
    static GameObjectType::Enum sType;
};

const glf::Rtti *PassengerCar::GetRtti() const
{
    return &sRtti;
}

PassengerCar *PassengerCar::New(bool unknown)
{
    return new ("../../sources/Game/World/GameObjectManager.h", 227, 1) PassengerCar(unknown);
}

PassengerCar *PassengerCar::NewAndLoad(DataStream &stream, bool unknown)
{
    Structs::PassengerCar data;
    data.Read(stream);
    return NewAndLoad(data, unknown);
}

PassengerCar *PassengerCar::NewAndLoad(const Structs::PassengerCar &data, bool unknown)
{
    PassengerCar *car = New(unknown);
    car->Load(data);
    car->WarmUp();
    return car;
}

PassengerCar::PassengerCar(bool unknown) : TrainCar(unknown)
{
}

void PassengerCar::Load(const Structs::PassengerCar &data)
{
    TrainCar::Load(data);
}

void PassengerCar::init()
{
    TrainCar::init();
}

GameObjectType::Enum PassengerCar::sType = GameObjectType::PASSENGER_CAR;
