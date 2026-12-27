// FLAGS: -O3 -fstack-protector -fno-strict-aliasing -fsigned-char
// Adapted from gangstar-mv-decomp src/game/core/CameraManager.cpp, which follows
// gangstar-wch-decomp. Rio adds the jetpack, cinematic and debug modes, a scene node that
// marks the point of interest, and zoom transitions.

#include "CameraManager.h"

#define CAMERA_MANAGER_SOURCE \
    "e:\\HRP\\GangstarRio\\project_vs2008/../sources/Game/Camera/CameraManager.cpp"

static const float PI = 3.14159265359f;
static const float DEGTORAD = PI / 180.0f;
static const float RADTODEG = 180.0f / PI;

CameraManager *CameraManager::getInstance()
{
    if (!s_instance)
        s_instance = new (CAMERA_MANAGER_SOURCE, 46, 1) CameraManager(40.0f, 8000.0f, 50.0f * DEGTORAD, 0);
    return s_instance;
}

void CameraManager::clean()
{
    if (s_instance) {
        delete s_instance;
        s_instance = 0;
        Camera::clean();
    }
}

void CameraManager::addFov(int milliseconds, int limit, float scale)
{
    if (getFOV() < limit)
        setFOV(getFOV() + milliseconds / 50.0f * scale);
}

void CameraManager::subFov(int milliseconds, int limit, float scale)
{
    if (getFOV() > limit)
        setFOV(getFOV() + milliseconds / -50.0f * scale);
}

CameraManager::CameraManager(float nearValue, float farValue, float fov, LevelObject *target)
    : unknown_00(false), mode(0),
      followCamera(new (CAMERA_MANAGER_SOURCE, 88, 1)
                       FollowCamera(static_cast<Character *>(target), &lookAtNode)),
      vehicleCamera(new (CAMERA_MANAGER_SOURCE, 89, 1) VehicleCamera(target, &lookAtNode)),
      flyingCamera(new (CAMERA_MANAGER_SOURCE, 90, 1) FlyingCamera(target, &lookAtNode)),
      jetpackingCamera(new (CAMERA_MANAGER_SOURCE, 91, 1) JetpackingCamera(target, &lookAtNode)),
      fpsCamera(new (CAMERA_MANAGER_SOURCE, 92, 1) FPSCamera()),
      debugCamera(new (CAMERA_MANAGER_SOURCE, 93, 1) DebugCamera()), camera_28(0),
      cinematicCamera(new (CAMERA_MANAGER_SOURCE, 99, 1) CinematicCamera(false)), freeLook(false),
      inTransition(false), modeChanged(false), unknown_37(false), upAngle(0.0f), targetUpAngle(0.0f),
      unknown_a8(0.0f)
{
    glitch::scene::CSceneManager *sceneManager = Application::GetInstance()->device->sceneManager;
    sceneManager->addCameraSceneNode("camera", World::sWorld.GetObjectRoot());
    sceneCamera = sceneManager->activeCamera;
    sceneCamera->setNearValue(nearValue);
    sceneCamera->setFarValue(farValue);
    sceneCamera->setFOV(fov);
    sceneCamera->setUpVector(vector3df(0.0f, 0.0f, 1.0f));
    currentCamera = 0;
}

CameraManager::~CameraManager()
{
    lookAtNode.remove();
    delete followCamera;
    delete vehicleCamera;
    delete flyingCamera;
    delete jetpackingCamera;
    delete fpsCamera;
    delete debugCamera;
}

void CameraManager::setTarget(LevelObject *target)
{
    if (currentCamera)
        currentCamera->target = target;
}

LevelObject *CameraManager::getTarget() const { return currentCamera ? currentCamera->target : 0; }

void CameraManager::setFOV(float degrees)
{
    if (currentCamera == cinematicCamera)
        return;
    sceneCamera->setFOV(degrees * DEGTORAD);
}

float CameraManager::getFOV() const { return sceneCamera->getFOV() * RADTODEG; }

void CameraManager::zoom(float amount, float duration)
{
    if (currentCamera) {
        currentCamera->zoom(amount);
        if (duration != 0.0f) {
            currentCamera->update(0.0f);
            positionTransition.begin(positionTransition.current, currentCamera->getPosition(), duration);
            inTransition = true;
            modeChanged = false;
        }
    }
}

void CameraManager::resetZoom(float duration)
{
    if (currentCamera) {
        currentCamera->resetZoom();
        if (duration != 0.0f) {
            currentCamera->update(0.0f);
            positionTransition.begin(positionTransition.current, currentCamera->getPosition(), duration);
            inTransition = true;
            modeChanged = false;
        }
    }
}

const vector3df &CameraManager::getPosition() const
{
    if (inTransition)
        return positionTransition.current;
    if (currentCamera)
        return currentCamera->getPosition();
    return sceneCamera->getPosition();
}

void CameraManager::setPosition(const vector3df &position)
{
    if (currentCamera)
        currentCamera->setPosition(position);
    else
        sceneCamera->setPosition(position);
}

vector3df CameraManager::getLookAt() const
{
    if (currentCamera)
        return currentCamera->getLookAt();
    return vector3df(0.0f, 0.0f, 0.0f);
}

void CameraManager::setLookAt(const vector3df &lookAt)
{
    if (currentCamera)
        currentCamera->setLookAt(lookAt);
}

bool CameraManager::isActiveCamera(int type) const
{
    switch (type) {
    case 0:
        return currentCamera == followCamera;
    case 1:
        return currentCamera == vehicleCamera;
    case 2:
        return currentCamera == flyingCamera;
    case 3:
        return currentCamera == camera_28;
    case 4:
        return currentCamera == fpsCamera;
    case 5:
        return currentCamera == debugCamera;
    case 6:
        return currentCamera == cinematicCamera;
    case 7:
        return currentCamera == jetpackingCamera;
    }
    return false;
}

DebugCamera *CameraManager::getDebugCamera() { return debugCamera; }

bool CameraManager::hasEntered() const { return currentCamera->entered; }

void CameraManager::updateUpVector(float angle) { targetUpAngle = angle; }

// Switches to a camera mode and initialises its camera. With an old camera and a non-negative
// transition time the view blends from the old camera to the new one; otherwise the scene
// camera snaps to the new view. Mode 6 hands the scene to the cinematic camera node.
void CameraManager::enterMode(int newMode, LevelObject *target, float transition, int flags)
{
    if (gDisableCameraSwitch)
        return;
    CHudManager::getInstance()->screen->resetTouch();
    freeLook = false;

    const int oldMode = mode;
    mode = newMode;
    vector3df position(0.0f, 0.0f, 0.0f);
    vector3df lookAt(0.0f, 0.0f, 0.0f);
    bool hadCamera = false;
    if (currentCamera && newMode != 6) {
        position = currentCamera->getPosition();
        lookAt = currentCamera->getLookAt();
        currentCamera->exit();
        setFOV(50.0f);
        hadCamera = true;
    }
    switch (mode) {
    case 0:
        currentCamera = followCamera;
        break;
    case 1:
        currentCamera = vehicleCamera;
        break;
    case 2:
        currentCamera = flyingCamera;
        break;
    case 3:
        currentCamera = camera_28;
        break;
    case 4:
        currentCamera = fpsCamera;
        break;
    case 5:
        currentCamera = debugCamera;
        break;
    case 6:
        cinematicCamera->cameraNode->getPosition();
        currentCamera = cinematicCamera;
        Application::GetInstance()->device->sceneManager->setActiveCamera(cinematicCamera->cameraNode);
        return;
    case 7:
        currentCamera = jetpackingCamera;
        break;
    }
    currentCamera->init(target, flags);
    if (hadCamera && transition >= 0.0f) {
        positionTransition.begin(transition != 0.0f ? position : currentCamera->getPosition(),
                                 currentCamera->getPosition(), transition);
        lookAtTransition.begin(transition != 0.0f ? lookAt : currentCamera->getLookAt(),
                               currentCamera->getLookAt(), transition);
        inTransition = true;
        modeChanged = mode != oldMode;
    } else {
        sceneCamera->setPosition(currentCamera->getPosition());
        sceneCamera->setTarget(currentCamera->getLookAt());
        const vector3df newPosition = currentCamera->getPosition();
        positionTransition.begin(newPosition, currentCamera->getPosition(), transition);
        lookAtTransition.begin(currentCamera->getLookAt(), currentCamera->getLookAt(), transition);
        currentCamera->enter();
        modeChanged = false;
    }
}

void CameraManager::goBehind(LevelObject *object)
{
    const vector3df position = followCamera->getPosition();
    const vector3df lookAt = followCamera->getLookAt();
    followCamera->goBehind(object);
    positionTransition.begin(position, followCamera->getPosition(), 0.3f);
    lookAtTransition.begin(lookAt, followCamera->getLookAt(), 0.3f);
    inTransition = true;
    modeChanged = false;
}

void CameraManager::goToSide(bool left)
{
    const vector3df position = currentCamera->getPosition();
    const vector3df lookAt = currentCamera->getLookAt();
    currentCamera->goToSide(left);
    positionTransition.begin(position, currentCamera->getPosition(), 0.3f);
    lookAtTransition.begin(lookAt, currentCamera->getLookAt(), 0.3f);
    inTransition = false;
    modeChanged = false;
    currentCamera->enter();
}

static inline const Character *asCharacter(const LevelObject *object)
{
    if (object && object->info->type == Character::TYPE_CHARACTER)
        return static_cast<const Character *>(object);
    return 0;
}

// Only long movements of the camera of a character outside a vehicle take time.
static inline bool isLongTransition(const LevelObject *object, const vector3df &from, const vector3df &to)
{
    const float dx = from.X - to.X;
    const float dy = from.Y - to.Y;
    if (dx * dx + dy * dy > 10000.0f) {
        const Character *character = asCharacter(object);
        return character && !character->isInAVehicle();
    }
    return false;
}

void CameraManager::startPositionTransition(vector3df target, float duration)
{
    vector3df current = sceneCamera->getPosition();
    float time = 0.0f;
    if (isLongTransition(currentCamera->target, current, target))
        time = duration;
    positionTransition.begin(current, target, time);
}

void CameraManager::startLookAtTransition(vector3df target, float duration)
{
    vector3df current = sceneCamera->getTarget();
    float time = 0.0f;
    if (isLongTransition(currentCamera->target, current, target))
        time = duration;
    lookAtTransition.begin(current, target, time);
}

// Free look: computes a normalised axis across the view direction. The Rio version does not
// use the result.
void CameraManager::updateFreeLook(int)
{
    if (currentCamera == camera_28 || currentCamera == cinematicCamera)
        return;
    if (CHudManager::getInstance()->screen->freeLookPressed || freeLook) {
        vector3df axis;
        const vector3df lookAt = currentCamera->getLookAt();
        const vector3df &position = currentCamera->getPosition();
        axis = lookAt;
        axis -= position;
        axis.Z = 0.0f;
        axis.normalize();
        axis.rotateXYBy(-90.0, vector3df(0.0f, 0.0f, 0.0f));
        axis.normalize();
        freeLook = false;
    }
}

glitch::scene::ICameraSceneNode *CameraManager::getCamera() const
{
    return currentCamera == cinematicCamera ? cinematicCamera->cameraNode : sceneCamera;
}

void CameraManager::setFollowMode(FollowCamera::eFollowMode mode)
{
    followCamera->setFollowMode(mode);
    startPositionTransition(currentCamera->getPosition(), 0.1f);
    startLookAtTransition(currentCamera->getLookAt(), 0.1f);
}

void CameraManager::setClimbingMode(bool climbing) { followCamera->setClimbingMode(climbing); }
