// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "GameObject.h"
#include "GameObjectType.h"

namespace Structs {
struct Jesus : GameObject {
};
}

namespace glitch {
namespace core {
template <typename T>
inline T vector3d<T>::getDistanceFromSQ(const vector3d<T> &other) const
{
    const T x = X - other.X;
    const T y = Y - other.Y;
    const T z = Z - other.Z;
    return x * x + y * y + z * z;
}
}
}

class Jesus : public GameObject {
public:
    static const glf::Rtti sRtti;

    static Jesus *New(bool unknown);
    static Jesus *NewAndLoad(DataStream &stream, bool unknown);
    static Jesus *NewAndLoad(const Structs::Jesus &data, bool unknown);

    Jesus(bool unknown);
    __attribute__((used)) virtual const glf::Rtti *GetRtti() const { return &sRtti; }
    virtual void enable();
    virtual void disable();
    virtual void Update(int elapsed);
    virtual void clean();
    virtual void Load(const Structs::GameObject &data, glitch::collada::CColladaFactory *factory);
    virtual void OnEvent(GameObject::Event event, void *data);
    virtual void repair(bool force);
    virtual void setDestroyedState(bool destroyed);
    static GameObjectType::Enum sType;
};

class GS3DStuff {
public:
    static boost::intrusive_ptr<glitch::scene::ISceneNode> getCityJesus() { return city_jesus.get(); }

private:
    static boost::intrusive_ptr<glitch::scene::ISceneNode> city_jesus;
};

class StateMachine {
public:
    static bool s_isInMainMenu;
};

class ScriptManager {
public:
    static ScriptManager *getInstance();
    void taggedKilled();
};

class SceneCamera {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual const glitch::core::vector3d<float> &getPosition() const;
};

class CameraManager {
public:
    static CameraManager *getInstance();

    int unknown_00[7];
    SceneCamera *camera;
};

Jesus *Jesus::New(bool unknown)
{
    return new ("../../sources/Game/World/GameObjectManager.h", 227, 1) Jesus(unknown);
}

Jesus *Jesus::NewAndLoad(DataStream &stream, bool unknown)
{
    Structs::Jesus data;
    data.Read(stream);
    return NewAndLoad(data, unknown);
}

Jesus *Jesus::NewAndLoad(const Structs::Jesus &data, bool unknown)
{
    Jesus *object = New(unknown);
    object->Load(data, 0);
    object->WarmUp();
    return object;
}

Jesus::Jesus(bool unknown) : GameObject(unknown)
{
}

// The statue is hidden while the camera is far away.
void Jesus::Update(int elapsed)
{
    const float HIDE_DISTANCE_SQ = 2.5e10f;

    LevelObject::Update(elapsed);
    const float height = GetPosition().Z * 0.01f;
    const glitch::core::vector3d<float> normal(0.0f, 0.0f, 1.0f);
    body->SetTransformZ(height, &normal.X);
    if (StateMachine::s_isInMainMenu)
        return;

    const float distance = GetPosition().getDistanceFromSQ(CameraManager::getInstance()->camera->getPosition());
    const glitch::core::vector3d<float> unused = GetPosition();
    if (flags & 2) {
        if (distance > HIDE_DISTANCE_SQ)
            static_cast<GameObject *>(this)->hide();
    } else {
        if (distance <= HIDE_DISTANCE_SQ)
            static_cast<GameObject *>(this)->show();
    }
}

void Jesus::Load(const Structs::GameObject &data, glitch::collada::CColladaFactory *factory)
{
    GameObject::Load(data, factory);
}

void Jesus::OnEvent(GameObject::Event event, void *)
{
    if (event != EVENT_DESTROYED)
        return;

    if (animation) {
        animation->setLoop(false);
        animation->setClip("destroy");
    }
    if (GS3DStuff::getCityJesus())
        GS3DStuff::getCityJesus()->setVisible(false);
    if (body)
        body->SetActive(false);
    if (objectFlags & 0x10000) {
        tagForKill(false, true);
        ScriptManager::getInstance()->taggedKilled();
    }
}

void Jesus::clean()
{
    GameObject::clean();
}

void Jesus::repair(bool force)
{
    GameObject::repair(force);
    if (isPersistent() == 0.0f || force) {
        animation->setClip("idle");
        setDestroyedState(false);
    }
}

void Jesus::setDestroyedState(bool destroyed_)
{
    if (destroyed_) {
        health = 0;
        destroyed = true;
        disable();
        if (GS3DStuff::getCityJesus())
            GS3DStuff::getCityJesus()->setVisible(false);
        if (body)
            body->SetActive(false);
    } else {
        destroyed = false;
        health = maximumHealth;
        if (animation) {
            animation->setSpeed(1.0f);
            animation->setClip("idle");
        }
        if (GS3DStuff::getCityJesus())
            GS3DStuff::getCityJesus()->setVisible(true);
        if (body)
            body->SetActive(true);
    }
}

void Jesus::disable()
{
    GameObject::disable();
}

void Jesus::enable()
{
    GameObject::enable();
}

GameObjectType::Enum Jesus::sType = GameObjectType::JESUS;
