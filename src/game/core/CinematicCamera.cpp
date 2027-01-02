// FLAGS: -O3 -fno-strict-aliasing -fsigned-char

// Partial layouts; member names are inferred.
#include "../world/LevelObject.h"
#include "../world/GameObjectType.h"

typedef glitch::core::vector3d<float> Vector3;

__attribute__((always_inline)) inline CLightFactory *CLightFactory::getInstance()
{
    static CLightFactory sLightFactory(false);
    return &sLightFactory;
}

namespace glitch {
namespace scene {

// Only the slots that are used here are known; their names are inferred.
class ICameraSceneNode : public ISceneNode {
public:
    virtual void unknown_slot_f4();
    virtual void unknown_slot_f8();
    virtual void unknown_slot_fc();
    virtual void unknown_slot_100();
    virtual const core::vector3d<float> &getTarget() const;
    virtual void unknown_slot_108();
    virtual void unknown_slot_10c();
    virtual void unknown_slot_110();
    virtual float getNearValue() const;
    virtual void unknown_slot_118();
    virtual void unknown_slot_11c();
    virtual void unknown_slot_120();
    virtual void unknown_slot_124();
    virtual void setNearValue(float value);
};

}
}

class Camera {
public:
    struct LookAt;

    explicit Camera(LookAt *lookAt);
    virtual ~Camera();
    virtual const Vector3 &getPosition() const;
    virtual Vector3 getLookAt() const;
    virtual bool isOnWater() const;
    virtual void init(LevelObject *target, int time) = 0;
    virtual void update(float time) = 0;
    virtual void enter();
    virtual void exit();
    virtual Vector3 getFacing() const;
    virtual void updateAngles(int x, int y);
    virtual void debug(glitch::video::IVideoDriver *driver) = 0;
    virtual void zoom(float amount);
    virtual void resetZoom();
    virtual void goToSide(bool right);
    virtual void lookAt(LevelObject *target);
    virtual void onShoot();

protected:
    int unknown_04;
    Vector3 position;
    int unknown_14[13];
};

// A camera that follows the camera node of a cutscene.
class CinematicCamera : public Camera, public Transformation {
public:
    CinematicCamera(bool unknown);
    virtual ~CinematicCamera() {}
    virtual const Vector3 &getPosition() const;
    virtual Vector3 getLookAt() const;
    virtual bool isOnWater() const;
    virtual void init(LevelObject *target, int time);
    virtual void update(float time);
    virtual void debug(glitch::video::IVideoDriver *driver);
    virtual const glf::Rtti *GetRtti() const { return &sRtti; }

    static LevelObject *New(bool unknown);
    static LevelObject *NewAndLoad(DataStream &stream, bool unknown);
    static LevelObject *NewAndLoad(const Structs::Marker &data, bool unknown);
    void setCameraNode(glitch::scene::ICameraSceneNode *node);

    static const glf::Rtti sRtti;

private:
    Vector3 unknown_d0;
    Vector3 unknown_dc;
    Vector3 unknown_e8;
    mutable Vector3 nodePosition;
    glitch::scene::ICameraSceneNode *cameraNode;
    static GameObjectType::Enum sType;
};

LevelObject *CinematicCamera::New(bool unknown)
{
    return new ("../../sources/Game/World/GameObjectManager.h", 227, 1) CinematicCamera(unknown);
}

LevelObject *CinematicCamera::NewAndLoad(DataStream &stream, bool unknown)
{
    Structs::Marker data;
    data.Read(stream);
    return NewAndLoad(data, unknown);
}

LevelObject *CinematicCamera::NewAndLoad(const Structs::Marker &data, bool unknown)
{
    CinematicCamera *camera = static_cast<CinematicCamera *>(New(unknown));
    camera->Load(data, CLightFactory::getInstance());
    camera->WarmUp();
    return camera;
}

CinematicCamera::CinematicCamera(bool unknown) : Camera(0), Transformation(unknown)
{
}

void CinematicCamera::init(LevelObject *, int)
{
}

void CinematicCamera::setCameraNode(glitch::scene::ICameraSceneNode *node)
{
    cameraNode = node;
}

void CinematicCamera::update(float)
{
    const Vector3 unused = cameraNode->getAbsolutePosition(); // Retail does not use this copy.
    Camera::position = cameraNode->getAbsolutePosition();
    if (cameraNode->getNearValue() == 1.0f)
        cameraNode->setNearValue(20.0f);
}

bool CinematicCamera::isOnWater() const
{
    return false;
}

void CinematicCamera::debug(glitch::video::IVideoDriver *)
{
}

const Vector3 &CinematicCamera::getPosition() const
{
    cameraNode->updateAbsolutePosition(false);
    nodePosition = cameraNode->getAbsolutePosition();
    return nodePosition;
}

Vector3 CinematicCamera::getLookAt() const
{
    return cameraNode->getTarget();
}

GameObjectType::Enum CinematicCamera::sType = GameObjectType::COUNT;
