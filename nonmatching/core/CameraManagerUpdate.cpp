// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-early-inlining
#include "../../src/game/core/CameraManager.h"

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
    vector3df corners[4];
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

// NONMATCHING: same size as retail (4036 bytes). Remaining causes:
// - "if (unknown_37)" at the end: its body stands in line here. It is the last statement, so GCC applies the
//   early-return heuristic (39%) to it; in retail the body is a far block, as with the 29% of the call heuristic.
//   The branches to it and the literal offsets make most of the small differences.
// - the block of the second getHeight() call: nested tests make sections +0x1f4 and +0xfa0 exact, but the
//   function is then 4 bytes longer.
// - the order of the first stores into callback.corners before QueryAABB: retail mixes the two values that it
//   loads from the stack for corners[3] with the stores of the two registers, this build stores the registers first.
//
// Also tried: seven forms of Min and six of Max, the comparisons nested the other way round, 24 orders of the
// corner stores and an inline setter, 48 combinations of the two transition tests and the height test, six forms of
// the unknown_37 block, and explicit instances of the vector members with early inlining on.
// Round 8, three attempts: named bools for the transition test, the height test, the cinematic test, the result of
// TestRay() and unknown_37, and early returns, give the same code or 4040 bytes. An inline function for the last block
// does not make it cold (172 words). Without -fno-early-inlining the function has 4088 bytes, so the flag stays.
// Round 9, one attempt: in a test, a call that is inlined late to nothing behind the unknown_37 block left the code
// unchanged. So the early-return heuristic is probably not the only reason why the block stands in line.
// Sections of 500 retail bytes, compared after aligning the instructions and without branch targets,
// where literal words count as different:
//   +0x0 to +0x1f4: exact
//   +0x1f4 to +0x3e8: different
//   +0x3e8 to +0x5dc: different
//   +0x5dc to +0x7d0: exact
//   +0x7d0 to +0x9c4: exact
//   +0x9c4 to +0xbb8: different
//   +0xbb8 to +0xdac: exact
//   +0xdac to +0xfa0: exact
//   +0xfa0 to +0xfc4: exact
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
            callback.corners[0] = corner0;
            callback.corners[1] = corner1;
            callback.corners[2] = corner2;
            callback.corners[3] = corner3;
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
                        position = callback.corners[0] + (callback.corners[1] - callback.corners[0]) * right - side
                            - direction * 5.0f;
                    } else {
                        position = callback.corners[2] + (callback.corners[3] - callback.corners[2]) * left + side
                            - direction * 5.0f;
                    }
                }
            }
            if (currentCamera->target) {
                vector3df hit(0.0f, 0.0f, 0.0f);
                switch (currentCamera->target->TestRay(currentCamera->getLookAt(),
                                                    position + vector3df(0.0f, 0.0f, GROUND_DISTANCE)
                                                        - currentCamera->getLookAt(),
                                                    false, true, true, false, &hit, 0, 0, 0))
                case false:
                    position = hit - vector3df(0.0f, 0.0f, GROUND_DISTANCE);
            }
        }
        if (inTransition && !positionTransition.isFinished()) {
        } else {
            if (Player::s_player->unknown_524 != 1.0f || Player::s_player->unknown_528 != 1.0f)
                startPositionTransition(position, 0.1f);
            else
                startPositionTransition(position, 0.0f);
        }
        if (canStart(lookAtTransition))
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
