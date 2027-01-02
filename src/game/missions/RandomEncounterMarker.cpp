// FLAGS: -O3 -fno-strict-aliasing -fsigned-char

#include "../characters/Transformation.h"
#include "../world/GameObjectType.h"

// A place where a random encounter can start; it adds nothing to Transformation.
class RandomEncounterMarker : public Transformation {
public:
    RandomEncounterMarker(bool unknown) : Transformation(unknown) {}
    virtual const glf::Rtti *GetRtti() const { return &sRtti; }
    virtual ~RandomEncounterMarker() {}

    static RandomEncounterMarker *New(bool unknown);
    static LevelObject *NewAndLoad(DataStream &stream, bool unknown);
    static LevelObject *NewAndLoad(const Structs::Marker &data, bool unknown);

    static const glf::Rtti sRtti;
    static GameObjectType::Enum sType;
};

inline CLightFactory *CLightFactory::getInstance()
{
    static CLightFactory sLightFactory(false);
    return &sLightFactory;
}

RandomEncounterMarker *RandomEncounterMarker::New(bool unknown)
{
    // The file name and line are those retail passes to the allocator.
    return new ("../../sources/Game/World/GameObjectManager.h", 227, 1) RandomEncounterMarker(unknown);
}

LevelObject *RandomEncounterMarker::NewAndLoad(DataStream &stream, bool unknown)
{
    Structs::Marker data;
    data.Read(stream);
    return NewAndLoad(data, unknown);
}

LevelObject *RandomEncounterMarker::NewAndLoad(const Structs::Marker &data, bool unknown)
{
    RandomEncounterMarker *marker = New(unknown);
    marker->Load(data, CLightFactory::getInstance());
    marker->WarmUp();
    return marker;
}

GameObjectType::Enum RandomEncounterMarker::sType = GameObjectType::RANDOM_ENCOUNTER_MARKER;
