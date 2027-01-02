// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "TrainCar.h"

extern "C" double atan2(double y, double x);

class b2World;
void DestroyBody(b2World *world, b2Body *&body, bool deleteUserData);

class PhysicAttributes {
public:
    static b2World *s_world;
};

class ScriptManager {
public:
    static ScriptManager *getInstance();
    void taggedKilled();
};

class World {
public:
    glitch::scene::ISceneNode *GetObjectRoot();

    static World sWorld;
};

inline void *operator new[](size_t size, const char *file, int line, int category)
{
    return CustomAlloc(size, file, line, category);
}

TrainCar *TrainCar::New(bool unknown)
{
    return new ("../../sources/Game/World/GameObjectManager.h", 227, 1) TrainCar(unknown);
}

TrainCar *TrainCar::NewAndLoad(DataStream &stream, bool unknown)
{
    Structs::TrainCar data;
    data.Read(stream);
    return NewAndLoad(data, unknown);
}

TrainCar *TrainCar::NewAndLoad(const Structs::TrainCar &data, bool unknown)
{
    TrainCar *car = New(unknown);
    car->Load(data);
    car->WarmUp();
    return car;
}

TrainCar::TrainCar(bool unknown)
    : GameObject(unknown), unknown_118(0.0f), unknown_11c(0.0f), unknown_124(0.0f), unknown_128(0.0f),
      unknown_12c(0.0f), wheelCount(4), isReversed(false), soundVolume(0.0f), unknown_14c(0), unknown_150(0.0f),
      masterTrainCar(0)
{
    skinMesh = 0;
    collisionNode = 0;
    wheels = new ("e:\\HRP\\GangstarRio\\project_vs2008/../sources/Game/Gangstar/GameObject/Train.cpp", 60, 2)
        glitch::scene::ISceneNode *[4];
    for (int i = 0; i < wheelCount; ++i)
        wheels[i] = 0;
}

void TrainCar::Release()
{
    clean();
    GameObject::Release();
}

void TrainCar::setMasterTrainCar(EngineCar *car)
{
    masterTrainCar = car;
}

EngineCar *TrainCar::getMasterTrainCar()
{
    return masterTrainCar;
}

void TrainCar::resetMasterTrainCar()
{
    masterTrainCar = 0;
}

void TrainCar::SetPosition(const glitch::core::vector3d<float> &position)
{
    LevelObject::SetPosition(position);
    skinMesh = 0;
    b2Body *const currentBody = body;
    if (currentBody) {
        const float height = GetPosition().Z / 100.0f;
        const glitch::core::CMatrix4<float> &transformation = sceneNode->getAbsoluteTransformation();
        const glitch::core::vector3d<float> axis(transformation[8], transformation[9], transformation[10]);
        currentBody->SetTransformZ(height, &axis.X);
        const float x = GetPosition().X / 100.0f;
        const float y = GetPosition().Y / 100.0f;
        body->SetTransform(b2Vec2(x, y), body->GetAngle());
    }
}

void TrainCar::SetRotation(const glitch::core::vector3d<float> &direction)
{
    float angle = atan2(direction.X, -direction.Y);
    if (isReversed)
        angle += 3.14159265f;
    body->SetTransform(body->GetPosition(), angle);
}

void TrainCar::Load(const Structs::TrainCar &data)
{
    GameObject::Load(data, 0);
    setTypeFlag(3);
    if (hasNodePool())
        return;
    glitch::scene::ISceneNode *root = grabSceneNode(0, 0, true);
    wheels[0] = root->getSceneNodeFromUID("wheel_front_left-node").get();
    wheels[1] = root->getSceneNodeFromUID("wheel_front_right-node").get();
    wheels[2] = root->getSceneNodeFromUID("wheel_back_left-node").get();
    wheels[3] = root->getSceneNodeFromUID("wheel_back_right-node").get();
    const glitch::core::aabbox3d<float> &box = wheels[0]->getBoundingBox();
    wheelRadius = static_cast<unsigned int>((box.MaxEdge.Y - box.MinEdge.Y) * 0.5f);
    root->getSceneNodeFromUID("collision-mesh")->setVisible(false);
    if (flags & FLAG_ENABLED)
        init();
}

void TrainCar::init()
{
    grabSceneNode(0, 0, true);
    if (sceneNode)
        World::sWorld.GetObjectRoot()->addChild(sceneNode.get());
    if (!body)
        createBody();
    hide();
}

void TrainCar::setSoundVolume(float volume)
{
    float limited = volume > 1.0f ? 1.0f : volume;
    if (volume < 0.0f)
        limited = 0.0f;
    soundVolume = limited;
}

void TrainCar::enable()
{
    if (!isEnabled()) {
        GameObject::enable();
        init();
    }
}

void TrainCar::disable()
{
    if (isEnabled()) {
        if (objectFlags & OBJECT_TAGGED_FOR_KILL) {
            tagForKill(false, true);
            ScriptManager::getInstance()->taggedKilled();
        }
        Stop();
        GameObject::disable();
        clean();
    }
}

void TrainCar::clean()
{
    resetMasterTrainCar();
    removeFromDebugger();
    DestroyBody(PhysicAttributes::s_world, body, true);
}

glitch::core::vector3d<float> TrainCar::GetFront() const
{
    glitch::core::vector3d<float> front = LevelObject::GetFront();
    if (isReversed) {
        front.X = -front.X;
        front.Y = -front.Y;
        front.Z = -front.Z;
    }
    return front;
}

void TrainCar::hide()
{
    sceneNode->setVisible(false);
    dropSceneNode();
    if (sceneNode)
        sceneNode.get()->remove();
    flags &= ~FLAG_VISIBLE;
    objectList->Remove(this);
    manager->Add(this, 1);
    if (hasCollision && body && body->IsActive())
        body->SetActive(false);
}

void TrainCar::removeCollisions()
{
    if (body)
        body->SetActive(false);
}

void TrainCar::show()
{
    sceneNode->setVisible(true);
    if (name.empty())
        repair(false);
    grabSceneNode(0, 0, true);
    if (sceneNode)
        World::sWorld.GetObjectRoot()->addChild(sceneNode);
    flags |= FLAG_VISIBLE;
    objectList->Remove(this);
    manager->Add(this, 0);
    if (hasCollision && body && !body->IsActive())
        body->SetActive(true);
}

GameObjectType::Enum TrainCar::sType = GameObjectType::TRAIN_CAR;
