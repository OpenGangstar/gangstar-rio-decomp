// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "GameObject.h"
#include "GameObjectType.h"

namespace Structs {
struct TombDoor : GameObject {
};
}

namespace vox {

class EmitterHandle {
public:
    virtual ~EmitterHandle();

private:
    long long identifier; // the handle is aligned to eight bytes
    unsigned char unknown_10[24];
};

}

class SoundManager {
public:
    static SoundManager *getInstance();
    void stop(const char *name, float fade);
    // Not named in retail; the name and the parameter names are inferred.
    vox::EmitterHandle playAt(const char *name, const glitch::core::vector3d<float> &position, bool loop, int unknown,
                              float fade);
};

class ScriptManager {
public:
    static ScriptManager *getInstance();
    void taggedKilled();
};

class TombDoor : public GameObject {
public:
    static const glf::Rtti sRtti;

    static TombDoor *New(bool unknown);
    static TombDoor *NewAndLoad(DataStream &stream, bool unknown);
    static TombDoor *NewAndLoad(const Structs::TombDoor &data, bool unknown);

    TombDoor(bool unknown);
    __attribute__((used)) virtual const glf::Rtti *GetRtti() const { return &sRtti; }
    virtual void Update(int elapsed);
    virtual void clean();
    virtual void Load(const Structs::GameObject &data, glitch::collada::CColladaFactory *factory);
    virtual void OnEvent(GameObject::Event event, void *data);
    virtual void repair(bool force);
    static GameObjectType::Enum sType;
};

TombDoor *TombDoor::New(bool unknown)
{
    return new ("../../sources/Game/World/GameObjectManager.h", 227, 1) TombDoor(unknown);
}

TombDoor *TombDoor::NewAndLoad(DataStream &stream, bool unknown)
{
    Structs::TombDoor data;
    data.Read(stream);
    return NewAndLoad(data, unknown);
}

TombDoor *TombDoor::NewAndLoad(const Structs::TombDoor &data, bool unknown)
{
    TombDoor *object = New(unknown);
    object->Load(data, 0);
    object->WarmUp();
    return object;
}

TombDoor::TombDoor(bool unknown) : GameObject(unknown)
{
}

void TombDoor::Load(const Structs::GameObject &data, glitch::collada::CColladaFactory *factory)
{
    GameObject::Load(data, factory);
}

void TombDoor::Update(int elapsed)
{
    GameObject::Update(elapsed);
}

// Opens the door and lets objects pass.
void TombDoor::OnEvent(GameObject::Event event, void *)
{
    if (event != EVENT_USED)
        return;

    if (animation) {
        animation->setLoop(false);
        animation->setClip("explosion");
        SoundManager::getInstance()->playAt("env_tomb_door_opening", GetPosition(), false, 1, 0.0f);
    }
    if (objectFlags & 0x10000) {
        tagForKill(false, true);
        ScriptManager::getInstance()->taggedKilled();
        if (!body)
            return;
    } else if (!body) {
        return;
    }
    body->SetActive(false);
}

void TombDoor::clean()
{
    GameObject::clean();
}

void TombDoor::repair(bool force)
{
    GameObject::repair(force);
}

GameObjectType::Enum TombDoor::sType = GameObjectType::TOMB_DOOR;
