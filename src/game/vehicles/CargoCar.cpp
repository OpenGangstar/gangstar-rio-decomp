// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "TrainCar.h"
#include "../world/GameObjectType.h"

namespace Structs {
struct CargoCar : TrainCar {
};
}

class CargoCar : public TrainCar {
public:
    CargoCar(bool unknown);
    virtual const glf::Rtti *GetRtti() const;
    virtual void init();

    static CargoCar *New(bool unknown);
    static CargoCar *NewAndLoad(DataStream &stream, bool unknown);
    static CargoCar *NewAndLoad(const Structs::CargoCar &data, bool unknown);
    void Load(const Structs::CargoCar &data);

    static const glf::Rtti sRtti;
    static GameObjectType::Enum sType;
};

const glf::Rtti *CargoCar::GetRtti() const
{
    return &sRtti;
}

CargoCar *CargoCar::New(bool unknown)
{
    return new ("../../sources/Game/World/GameObjectManager.h", 227, 1) CargoCar(unknown);
}

CargoCar *CargoCar::NewAndLoad(DataStream &stream, bool unknown)
{
    Structs::CargoCar data;
    data.Read(stream);
    return NewAndLoad(data, unknown);
}

CargoCar *CargoCar::NewAndLoad(const Structs::CargoCar &data, bool unknown)
{
    CargoCar *car = New(unknown);
    car->Load(data);
    car->WarmUp();
    return car;
}

CargoCar::CargoCar(bool unknown) : TrainCar(unknown)
{
}

void CargoCar::Load(const Structs::CargoCar &data)
{
    TrainCar::Load(data);
}

void CargoCar::init()
{
    TrainCar::init();
}

GameObjectType::Enum CargoCar::sType = GameObjectType::CARGO_CAR;
