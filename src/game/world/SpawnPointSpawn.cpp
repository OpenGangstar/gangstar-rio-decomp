// FLAGS: -O3 -fno-strict-aliasing -fsigned-char

#include "SpawnMgr.h"

class DataStream {
public:
    int ReadInt();
};

namespace Structs {
struct SpawnPoint : GameObjectBasic {
    int unknown_64;
    std::vector<int, GameAllocator<int> > unknown_68;
    int spawnType;
    int unknown_78;
};
}

// Unnamed in retail (0x51d354): resizes a list and fills new elements with zero.
void resizeZeroed(std::vector<int, GameAllocator<int> > &list, unsigned int count);

void SpawnPoint::SetRotation(const Vector3 &degrees)
{
    const float toRadians = 0.017453292f;
    float values[4]; // A quaternion without its initial values.
    glitch::core::quaternion &result = reinterpret_cast<glitch::core::quaternion &>(values);
    result.set(degrees.X * toRadians, degrees.Y * toRadians, degrees.Z * toRadians);
    rotation = result;
}

// Creates an object five metres in front of the player.
LevelObject *SpawnPoint::spawn(int metatype)
{
    Player *const player = Player::s_player;
    const Vector3 position = player->GetPosition();
    const Vector3 front = player->GetFront();
    const float x = position.X + front.X * 500.0f;
    const float y = position.Y + front.Y * 500.0f;
    const float z = position.Z + front.Z * 500.0f;
    const glitch::core::quaternion direction = player->GetRotation();
    player->GetTriUID();
    const Vector3 place(x, y, z);
    LevelObject *const object = GameObjectManager::sGom.SpawnGameObject(metatype);
    if (object) {
        view(object)->flags |= 0x100;
        object->setSpawnType(view(object)->metatypeInfo->type);
        object->OnSpawn();
        object->SetRotation(direction);
        object->SetPosition(place);
        PhysicAttributes *const physics = view(object)->physics;
        if (physics) {
            const Vector3 center = object->GetPosition();
            const glitch::core::aabbox3d<float> &box = object->getBoundingBox();
            physics->Init(center, box.MaxEdge.Z - box.MinEdge.Z);
        }
        clearName(view(object)->name);
    }
    return object;
}

// Creates an object at this point.
LevelObject *SpawnPoint::spawnAtPlace(int metatype)
{
    LevelObject *const object = GameObjectManager::sGom.SpawnGameObject(metatype);
    if (object) {
        object->setSpawnType(view(object)->metatypeInfo->type);
        object->OnSpawn();
        object->SetRotation(rotation);
        object->SetPosition(position);
        PhysicAttributes *const physics = view(object)->physics;
        if (physics) {
            const Vector3 place = object->GetPosition();
            const glitch::core::aabbox3d<float> &box = object->getBoundingBox();
            physics->Init(place, box.MaxEdge.Z - box.MinEdge.Z);
        }
        clearName(view(object)->name);
    }
    return object;
}

SpawnPoint *SpawnPoint::NewAndLoad(DataStream &stream, bool unknown)
{
    Structs::SpawnPoint data;
    data.Read(stream);
    data.unknown_64 = stream.ReadInt();
    resizeZeroed(data.unknown_68, stream.ReadInt());
    for (int i = 0; i < data.unknown_68.size(); ++i)
        data.unknown_68[i] = stream.ReadInt();
    data.spawnType = stream.ReadInt();
    data.unknown_78 = stream.ReadInt();
    return NewAndLoad(data, unknown);
}
