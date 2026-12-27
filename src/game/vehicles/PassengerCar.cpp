// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "../core/Structs.h"

void operator delete(void *memory);

inline void *operator new(size_t size, const char *file, int line, int hint)
{
    return CustomAlloc(size, file, line, hint);
}

struct Rtti;
class DataStream;

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > String;

namespace Structs {
struct GameObjectBasic {
    GameObjectBasic() {}
    ~GameObjectBasic();

    int unknown_00;
    String name;
    int unknown_08;
    std::vector<int, GameAllocator<int> > unknown_0c;
    int unknown_18[4];
    String unknown_28;
    int unknown_2c;
    String unknown_30;
    String unknown_34;
    int unknown_38[11];
};

struct GameObject : GameObjectBasic {
    void Read(DataStream &stream);

    int unknown_64[24];
};

struct TrainCar : GameObject {
};

struct PassengerCar : TrainCar {
};
}

class CollisionMesh {
public:
    ~CollisionMesh();

private:
    unsigned char unknown_00[4];
};

// The object classes are partial; the slots follow the retail virtual table.
class ILevelObject {
public:
    virtual const Rtti *GetRtti() const;
};

class LevelObject;

class INotifiable { // the name is inferred
public:
    virtual void notify(int event, LevelObject *sender);
};

class LevelObject : public ILevelObject, public INotifiable {
public:
    virtual const Rtti *GetRtti() const;
    virtual void unknownSlot004();
    virtual void unknownSlot008();
    virtual void unknownSlot00c();
    virtual void unknownSlot010();
    virtual void unknownSlot014();
    virtual ~LevelObject();
    virtual void unknownSlot020();
    virtual void unknownSlot024();
    virtual void unknownSlot028();
    virtual void unknownSlot02c();
    virtual void unknownSlot030();
    virtual void unknownSlot034();
    virtual void unknownSlot038();
    virtual void WarmUp();
    virtual void unknownSlot040();
    virtual void unknownSlot044();
    virtual void unknownSlot048();
    virtual void unknownSlot04c();
    virtual void unknownSlot050();
    virtual void unknownSlot054();
    virtual void unknownSlot058();
    virtual void unknownSlot05c();
    virtual void unknownSlot060();
    virtual void unknownSlot064();
    virtual void unknownSlot068();
    virtual void unknownSlot06c();
    virtual void unknownSlot070();
    virtual void unknownSlot074();
    virtual void unknownSlot078();
    virtual void unknownSlot07c();
    virtual void unknownSlot080();
    virtual void unknownSlot084();
    virtual void unknownSlot088();
    virtual void unknownSlot08c();
    virtual void unknownSlot090();
    virtual void unknownSlot094();
    virtual void unknownSlot098();
    virtual void unknownSlot09c();
    virtual void unknownSlot0a0();
    virtual void unknownSlot0a4();
    virtual void unknownSlot0a8();
    virtual void unknownSlot0ac();
    virtual void unknownSlot0b0();
    virtual void unknownSlot0b4();
    virtual void unknownSlot0b8();
    virtual void unknownSlot0bc();
    virtual void unknownSlot0c0();
    virtual void unknownSlot0c4();
    virtual void init();
    virtual void unknownSlot0cc();
    virtual void unknownSlot0d0();
    virtual void unknownSlot0d4();
    virtual void unknownSlot0d8();
    virtual void unknownSlot0dc();
    virtual void unknownSlot0e0();
    virtual void unknownSlot0e4();
    virtual void unknownSlot0e8();
    virtual void unknownSlot0ec();
    virtual void unknownSlot0f0();
    virtual void unknownSlot0f4();
    virtual void unknownSlot0f8();
    virtual void unknownSlot0fc();
    virtual void unknownSlot100();
    virtual void unknownSlot104();
    virtual void unknownSlot108();

private:
    unsigned char unknown_08[108];
};

class GameObject : public LevelObject {
public:
    virtual ~GameObject() {}
    virtual void unknownSlot10c();
    virtual void unknownSlot110();
    virtual void unknownSlot114();
    virtual void unknownSlot118();
    virtual void unknownSlot11c();
    virtual void unknownSlot120();
    virtual void unknownSlot124();
    virtual void unknownSlot128();
    virtual void unknownSlot12c();
    virtual void unknownSlot130();
    virtual void unknownSlot134();
    virtual void unknownSlot138();
    virtual void unknownSlot13c();
    virtual void unknownSlot140();
    virtual void unknownSlot144();
    virtual void unknownSlot148();
    virtual void unknownSlot14c();

private:
    CollisionMesh collisionMesh;
    unsigned char unknown_78[220];
};

class TrainCar : public GameObject {
public:
    TrainCar(bool unknown);
    virtual void init();
    virtual void unknownSlot150();
    virtual void unknownSlot154();
    virtual void unknownSlot158();
    virtual void unknownSlot15c();

    void Load(const Structs::TrainCar &data);

private:
    unsigned char unknown_154[4];
};

class PassengerCar : public TrainCar {
public:
    PassengerCar(bool unknown);
    virtual const Rtti *GetRtti() const;
    virtual void init();

    static PassengerCar *New(bool unknown);
    static PassengerCar *NewAndLoad(DataStream &stream, bool unknown);
    static PassengerCar *NewAndLoad(const Structs::PassengerCar &data, bool unknown);
    void Load(const Structs::PassengerCar &data);

    static const Rtti sRtti;
};

const Rtti *PassengerCar::GetRtti() const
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
