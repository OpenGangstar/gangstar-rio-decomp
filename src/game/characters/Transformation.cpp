// FLAGS: -fno-strict-aliasing -fsigned-char
// Adapted from the Miami Vindication and West Coast Hustle reconstructions of the same class.
#include "Transformation.h"

inline CLightFactory *CLightFactory::getInstance()
{
    static CLightFactory sLightFactory(false);
    return &sLightFactory;
}

Transformation *Transformation::New(bool unknown)
{
    return new ("../../sources/Game/World/GameObjectManager.h", 227, 1) Transformation(unknown);
}

LevelObject *Transformation::NewAndLoad(DataStream &stream, bool unknown)
{
    Structs::Marker data;
    data.Read(stream);
    return NewAndLoad(data, unknown);
}

LevelObject *Transformation::NewAndLoad(const Structs::Marker &data, bool unknown)
{
    Transformation *object = New(unknown);
    object->Load(data, CLightFactory::getInstance());
    object->WarmUp();
    return object;
}

Transformation::Transformation(bool unknown)
    : LevelObject(unknown), position(0.0f, 0.0f, 0.0f), rotation(0.0f, 0.0f, 0.0f, 1.0f)
{
}

glitch::scene::ISceneNode *Transformation::grabSceneNode(int id, void ***parameters, bool unknown)
{
    LevelObject::grabSceneNode(id, parameters, unknown);
    glitch::scene::ISceneNode *node = sceneNode;
    node->setPosition(GetPosition());
    node->setRotation(GetRotation());
    node->updateAbsolutePosition(false);
    return node;
}

void Transformation::dropSceneNode()
{
    LevelObject::dropSceneNode();
}

void Transformation::Load(const Structs::Marker &data, glitch::collada::CColladaFactory *)
{
    LevelObject::Load(data, 0);
}

void Transformation::SetPosition(const glitch::core::vector3d<float> &value)
{
    position = value;
}

void Transformation::SetRotation(const glitch::core::vector3d<float> &value)
{
    rotation = glitch::core::quaternion(value * 0.017453292f);
}

void Transformation::SetRotation(const glitch::core::quaternion &value)
{
    rotation = value;
}

glitch::core::vector3d<float> Transformation::GetPosition() const
{
    return position;
}

glitch::core::vector3d<float> &Transformation::getPosition()
{
    return position;
}

const glitch::core::quaternion &Transformation::GetRotation() const
{
    return rotation;
}

glitch::core::vector3d<float> Transformation::GetFront() const
{
    return rotation * glitch::core::vector3d<float>(0.0f, -1.0f, 0.0f);
}

glitch::core::vector3d<float> Transformation::GetRight() const
{
    return rotation * glitch::core::vector3d<float>(-1.0f, 0.0f, 0.0f);
}

GameObjectType::Enum Transformation::sType = GameObjectType::TRANSFORMATION;
