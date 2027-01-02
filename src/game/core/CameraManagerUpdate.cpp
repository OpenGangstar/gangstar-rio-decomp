// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-early-inlining
// -fno-early-inlining is fitted and stands for other callers or larger helpers in retail's file, which are not known:
// without it CameraManager::update() has 4088 bytes in place of 4036.

#include "CameraManager.h"

template <class T>
inline const T &Min(const T &a, const T &b)
{
    return b < a ? b : a;
}

template <class T>
inline const T &Max(const T &a, const T &b)
{
    return a < b ? b : a;
}

// By value: with this form the innermost comparison of the corners has retail's operand order.
inline float MinValue(float a, float b) { return b < a ? b : a; }

struct b2Vec2 {
    float x;
    float y;
};

struct b2AABB {
    b2Vec2 lowerBound;
    b2Vec2 upperBound;
    float lowerZ;
    float upperZ;
};

class b2QueryCallback {
public:
    virtual ~b2QueryCallback() {}
    virtual bool ReportFixture(b2Fixture *fixture) = 0;
};

class b2World {
public:
    void QueryAABB(b2QueryCallback *callback, const b2AABB &bounds) const;
};

class PhysicAttributes {
public:
    static b2World *s_world;
};

enum EAABBQueryType { AABB_QUERY_CAMERA = 4 }; // Name inferred.

// Partial layout; the names of the members are inferred.
class AABBQueryCallback : public b2QueryCallback {
public:
    AABBQueryCallback(EAABBQueryType type);
    virtual bool ReportFixture(b2Fixture *fixture);

    unsigned char unknown_04[92];
    // Four members and not an array: GCC then knows that they do not overlap PhysicAttributes::s_world.
    vector3df rightStart;
    vector3df rightEnd;
    vector3df leftStart;
    vector3df leftEnd;
    float rightFraction;
    float leftFraction;
};

class Explosion {
public:
    static vector3df updateShakeFx(int milliseconds);
};

class ScriptManager {
public:
    static ScriptManager *getInstance();
    bool isInCinematic() const;
};

class SoundManager {
public:
    static SoundManager *getInstance();
    void setListenerPos(const vector3df &position, const vector3df &direction, const vector3df &up);
};

extern bool gDisableCameraUpdate;

// File-local in retail; its real name is unknown.
static bool sAvoidWalls = true;

static const float PHYSICS_SCALE = 100.0f;
static const float GROUND_DISTANCE = 50.0f;

void CameraManager::update(float elapsed)
{
    if (gDisableCameraUpdate)
        return;
    if (upAngle != targetUpAngle) {
        float ratio = elapsed * 0.25f / 0.033f;
        if (ratio > 1.0f)
            ratio = 1.0f;
        upAngle = unknown_a8 + (targetUpAngle - unknown_a8) * ratio;
    }
    unknown_a8 = upAngle;
    if (sceneCamera) {
        vector3df direction = getLookAt() - getPosition();
        direction.normalize();
        glitch::core::quaternion rotation;
        rotation.fromAngleAxis(upAngle, direction);
        sceneCamera->setUpVector(rotation * vector3df(0.0f, 0.0f, 1.0f));
    }
    if (currentCamera == cinematicCamera) {
        inTransition = false;
        currentCamera->update(elapsed);
    } else if (currentCamera) {
        currentCamera->update(elapsed);
        if (inTransition) {
            if (positionTransition.progress >= 1.0f && lookAtTransition.progress >= 1.0f) {
                currentCamera->enter();
                inTransition = false;
                modeChanged = false;
            }
        } else {
            modeChanged = false;
        }
        vector3df position = currentCamera->getPosition();
        if (isFollowMode()) {
            vector3df direction = currentCamera->getPosition() - currentCamera->getLookAt();
            direction.Z = 0.0f;
            direction.normalize();
            const vector3df up(0.0f, 0.0f, 25.0f);
            const vector3df side(direction.Y * up.Z, -(direction.X * up.Z), 0.0f);
            const vector3df corner0 = currentCamera->getLookAt() + side + direction * 5.0f;
            const vector3df corner1 = currentCamera->getPosition() + side + direction * 5.0f;
            const vector3df corner2 = currentCamera->getLookAt() - side + direction * 5.0f;
            const vector3df corner3 = currentCamera->getPosition() - side + direction * 5.0f;
            b2AABB bounds;
            bounds.lowerBound.x = Min(corner0.X, Min(corner1.X, MinValue(corner2.X, corner3.X))) / PHYSICS_SCALE;
            bounds.lowerBound.y = Min(corner0.Y, Min(corner1.Y, MinValue(corner2.Y, corner3.Y))) / PHYSICS_SCALE;
            bounds.upperBound.x = Max(corner0.X, Max(corner1.X, Max(corner2.X, corner3.X))) / PHYSICS_SCALE;
            bounds.upperBound.y = Max(corner0.Y, Max(corner1.Y, Max(corner2.Y, corner3.Y))) / PHYSICS_SCALE;
            const vector3df lowerLookAt = currentCamera->getLookAt();
            bounds.lowerZ = Min(lowerLookAt.Z, currentCamera->getPosition().Z) / PHYSICS_SCALE;
            const vector3df upperLookAt = currentCamera->getLookAt();
            bounds.upperZ = Max(upperLookAt.Z, currentCamera->getPosition().Z) / PHYSICS_SCALE;
            AABBQueryCallback callback(AABB_QUERY_CAMERA);
            callback.rightStart = corner0;
            callback.rightEnd = corner1;
            callback.leftStart = corner2;
            callback.leftEnd = corner3;
            PhysicAttributes::s_world->QueryAABB(&callback, bounds);
            if (callback.rightFraction < 1.0f || callback.leftFraction < 1.0f) {
                LevelObject *const target = currentCamera->target;
                Character *const character = target->isCharacter() ? static_cast<Character *>(target) : 0;
                if (!sAvoidWalls && character && character->hasUnknownState())
                    sAvoidWalls = true;
                if (sAvoidWalls && CHudManager::getInstance()->screen->freeLookPressed)
                    sAvoidWalls = false;
                if (sAvoidWalls && (callback.rightFraction == 1.0f || callback.leftFraction == 1.0f)
                    && !(currentCamera->target && currentCamera->target->isCharacter()
                         && static_cast<Character *>(currentCamera->target)->unknown_9b4)
                    && mode == 0) {
                    position = position - currentCamera->getLookAt();
                    const float angle = elapsed * 360.0f;
                    if (callback.rightFraction < 1.0f)
                        position.rotateXYBy(angle, vector3df(0.0f, 0.0f, 0.0f));
                    else
                        position.rotateXYBy(-angle, vector3df(0.0f, 0.0f, 0.0f));
                    position = currentCamera->getLookAt() + position;
                    currentCamera->setPosition(position);
                } else {
                    const float right = callback.rightFraction;
                    const float left = callback.leftFraction;
                    if (right < left) {
                        position = callback.rightStart + (callback.rightEnd - callback.rightStart) * right - side
                            - direction * 5.0f;
                    } else {
                        position = callback.leftStart + (callback.leftEnd - callback.leftStart) * left + side
                            - direction * 5.0f;
                    }
                }
            }
            if (currentCamera->target) {
                vector3df hit(0.0f, 0.0f, 0.0f);
                // The switch is a branch hint: with an if GCC makes the function four bytes longer.
                switch (currentCamera->target->TestRay(currentCamera->getLookAt(),
                                                    position + vector3df(0.0f, 0.0f, GROUND_DISTANCE)
                                                        - currentCamera->getLookAt(),
                                                    false, true, true, false, &hit, 0, 0, 0))
                case false:
                    position = hit - vector3df(0.0f, 0.0f, GROUND_DISTANCE);
            }
        }
        // Named bools: they give the far blocks of this function retail's order.
        const bool startPosition = !inTransition || positionTransition.progress >= 1.0f;
        if (startPosition) {
            const bool scaled = Player::s_player->unknown_524 != 1.0f || Player::s_player->unknown_528 != 1.0f;
            if (scaled)
                startPositionTransition(position, 0.1f);
            else
                startPositionTransition(position, 0.0f);
        }
        const bool startLookAt = !inTransition || lookAtTransition.progress >= 1.0f;
        if (startLookAt)
            startLookAtTransition(currentCamera->getLookAt(), 0.1f);
        if (unknown_00) {
            positionTransition.begin(sceneCamera->getPosition(), position);
            lookAtTransition.begin(sceneCamera->getTarget(), currentCamera->getLookAt());
            unknown_00 = false;
        }
        positionTransition.update(elapsed);
        lookAtTransition.update(elapsed);
        const vector3df shake = Explosion::updateShakeFx(int(elapsed * 1000.0f));
        float height = currentCamera->getHeight(positionTransition.current);
        vector3df shaken = positionTransition.current + shake;
        if (isFollowMode() && height > shaken.Z - GROUND_DISTANCE)
            height = currentCamera->getHeight(positionTransition.current);
        if (currentCamera->isOnWater() && shaken.Z < 25.0f)
            shaken.Z = 25.0f;
        else if (isFollowMode() && shaken.Z - GROUND_DISTANCE < height)
            shaken.Z = height + GROUND_DISTANCE;
        sceneCamera->setPosition(shaken);
        sceneCamera->setTarget(lookAtTransition.current + shake);
        sceneCamera->updateAbsolutePosition(false);
        vector3df direction = sceneCamera->getTarget() - sceneCamera->getPosition();
        direction.Z = 0.0f;
        direction.normalize();
        if (unknown_37) {
            if (ScriptManager::getInstance()->isInCinematic() && currentCamera)
                SoundManager::getInstance()->setListenerPos(getPosition(), direction, vector3df(0.0f, 0.0f, 1.0f));
            else
                SoundManager::getInstance()->setListenerPos(Player::s_player->GetPosition(), direction,
                                                            vector3df(0.0f, 0.0f, 1.0f));
        }
    }
}
