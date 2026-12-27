// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-early-inlining
//
// Character functions that show the retail compiler deciding on some inline
// functions late. It inlines a function early only when that does not grow the
// code much; the retail versions of these inline functions were larger before
// optimization, or had more callers, than the reconstructions here. The flag
// has the same effect on block order.
#include "CharacterInternal.h"

bool Character::nextWaypoint(Vector3 &position)
{
    if (path) {
        const int previous = waypoint;
        if (reversePath) {
            if (--waypoint < 0) {
                waypoint = previous;
                reversePath = false;
                unknown_92c = unknown_928;
            }
        } else if (++waypoint >= path->getWaypointCount()) {
            if (!loopPath) {
                waypoint = path->waypoints.size() - 1;
            } else if (unknown_91d) {
                waypoint = previous;
                reversePath = true;
                unknown_92c = unknown_928;
            } else {
                waypoint = 0;
                unknown_92c = unknown_928;
            }
        }
        if (!path->getWaypoint(waypoint, position))
            return false;
        return waypoint != previous;
    }
    if (guard.radius > 0.0f) {
        const int previous = waypoint;
        position = getGuardZone()->GetPosition();
        int next = ++waypoint;
        if (next > 0)
            next = waypoint = 0;
        return previous != next;
    }
    return false;
}

bool Character::hasNextWaypoint() const
{
    Vector3 position;
    if (!path)
        return false;
    int next;
    const int current = waypoint;
    if (reversePath) {
        next = current - 1;
        if (next < 0)
            next = current;
    } else {
        next = current + 1;
        if (next >= path->getWaypointCount()) {
            if (!loopPath)
                next = path->waypoints.size() - 1;
            else if (unknown_91d)
                next = current;
            else
                next = 0;
        }
    }
    if (!path->getWaypoint(next, position))
        return false;
    return next != current;
}

void Character::overtakeManeuver()
{
    Vehicle *car = static_cast<Character *>(target)->getVehicle();
    if (car && car == static_cast<Vehicle *>(unknown_76c)) {
        setDrivingManeuver(CHASE_3);
        return;
    }
    Vector3 position;
    if ((GetPosition() - target->GetPosition()).getLengthSQ() > 4000000.0f)
        setDestination(position = target->GetPosition(), 100, true, false, false);
    else {
    Vector3 side = target->GetRight();
    if (getDrivingManeuver() == CHASE_2)
        side = -side;
    position = target->GetPosition() + side * 500.0f + target->GetFront() * 300.0f;
    if ((GetPosition() - position).getLengthSQ() <= 250000.0f) {
        setDrivingManeuver(CHASE_3);
        return;
    }
    setDestination(position, 100, true, false, false);
    }
}

void Character::pitManeuver()
{
    Vector3 position;
    if ((GetPosition() - target->GetPosition()).getLengthSQ() > 4000000.0f)
        setDestination(position = target->GetPosition(), 100, true, false, false);
    else {
    Vector3 side = target->GetRight();
    if (getDrivingManeuver() == CHASE_2)
        side = -side;
    position = target->GetPosition() + side * 250.0f - target->GetFront() * 150.0f;
    if (!((GetPosition() - position).getLengthSQ() <= 250000.0f)) {
        setDestination(position, 100, true, false, false);
        return;
    }
    Vehicle *car = static_cast<Character *>(target)->getVehicle();
    if (car && car != static_cast<Vehicle *>(unknown_76c))
        setDestination(car->GetPosition(), 100, true, false, false);
    else
        clearDrivingManeuver();
    }
}

void Character::initPhysic()
{
    if (!body) {
        if (!physicAttributes)
            physicAttributes = new ("../../project_vs2008/../sources_spec/Game/Gangstar/Character.cpp", 4903, 1) PhysicAttributes(1, 0, true);
        if (vehicle)
            physicAttributes->SetPhysicInfo(*vehicle->physicAttributes, 0, 0);
        b2BodyDef definition;
        definition.position = makeVec2(GetPosition().X / 100.0f, GetPosition().Y / 100.0f);
        definition.type = 2;
        definition.allowSleep = false;
        definition.zMin = 0.0f;
        definition.zMax = 1.85f;
        body = PhysicAttributes::s_world->CreateBody(&definition);
        physicAttributes->body = body;
        b2FixtureDef fixture;
        b2CircleShape circle;
        circle.radius = 0.3f;
        circle.zMin = 0.0f;
        circle.zMax = 1.85f;
        fixture.density = 1.0f;
        fixture.friction = 0.3f;
        if (this == Player::s_player)
            fixture.filter.categoryBits = 2;
        else
            fixture.filter.categoryBits = 4;
        fixture.filter.groupIndex = physicAttributes->collisionGroup + 1;
        fixture.shape = &circle;
        collisionFilter = fixture.filter;
        setBodyElevation(body, GetPosition().Z / 100.0f, sceneNode->getAbsoluteTransformation());
        body->CreateFixture(&fixture);
        body->ResetMassData();
        b2MassData mass;
        mass.I = body->I
            + body->mass * (body->localCenter.x * body->localCenter.x + body->localCenter.y * body->localCenter.y);
        mass.center = body->localCenter;
        mass.mass = 0.00005f;
        body->SetMassData(&mass);
        body->setCover(new ("../../project_vs2008/../sources_spec/Game/Gangstar/Character.cpp", 4954, 1) CoverInfo(this));
    }
    resetCollisions();
}

bool Character::turnToward(Vector3 direction, float step)
{
    const float angle = (GetRight().dotProduct(direction) > 0.0f ? 1.0f : -1.0f) * step;
    glitch::scene::ISceneNode *node = sceneNode.operator->();
    node->setRotation(node->getRotation() * glitch::core::ZRotation(angle * 0.0174532924f));
    return GetFront().dotProduct(direction) < -0.99f;
}

void Character::resetTurning(bool reorient)
{
    if (reorient) {
        glitch::core::quaternion rotation;
        const Vector3 direction(-turnDirection.X, -turnDirection.Y, -turnDirection.Z);
        rotation.rotationFromTo(Vector3(0.0f, -1.0f, 0.0f), direction);
        rotation.normalize();
        getSceneNode()->setRotation(rotation);
        getSceneNode()->updateAbsolutePosition(false);
    }
    isTurning = false;
    turnDirection.set(0.0f, 0.0f, 0.0f);
}

bool Character::isFacingTarget(LevelObject *object) const
{
    const float threshold = object->isVehicle() ? 0.95f : 0.99f;
    Vector3 direction = object->GetPosition() - GetPosition();
    direction.Z = 0.0f;
    normalizeVector(direction);
    Vector3 front = GetFront();
    front.Z = 0.0f;
    normalizeVector(front);
    return threshold < direction.X * front.X + direction.Y * front.Y + front.Z * direction.Z;
}

void Character::teleport(glitch::scene::ISceneNode *node, bool turnAround)
{
    glitch::core::CMatrix4<float> transform(node->getAbsoluteTransformation());
    if (turnAround) {
        glitch::core::CMatrix4<float> current(getSceneNode()->getAbsoluteTransformation());
        glitch::core::quaternion currentRotation(current);
        glitch::core::quaternion rotation(transform);
        rotation.X = currentRotation.X;
        rotation.Y = currentRotation.Y;
        rotation = glitch::core::ZRotation(3.1415927f) * rotation;
        getSceneNode()->setRotation(rotation);
    }
    SetPosition(Vector3(transform.M[12], transform.M[13], transform.M[14]));
}

void Character::rotate(float angle, bool absolute)
{
    {
        const glitch::core::CMatrix4<float> transform(absolute ? sceneNode.get()->getAbsoluteTransformation() : sceneNode.get()->getRelativeTransformation());
        glitch::core::quaternion rotation(transform);
        rotation *= glitch::core::ZRotation(-angle);
        sceneNode.get()->setRotation(rotation);
    }
    {
        const glitch::core::CMatrix4<float> transform(attachNode->getRelativeTransformation());
        glitch::core::quaternion rotation(transform);
        rotation *= glitch::core::ZRotation(-angle);
        attachNode->setRotation(rotation);
    }
}

bool Character::isAggressive() const
{
    if (unknown_66d)
        return true;
    if (GameObjectManager::isCop(metatype))
        return true;
    return hasState(STATE_IN_VEHICLE) && vehicleDoor == 0 && path && unknown_920 == 1;
}

bool Character::hasTargetLastKnowPosition() const
{
    if (!knowsTargetLastPosition && GameObjectManager::isCop(metatype))
        return s_hasCopsTargetLastKnowPosition;
    return knowsTargetLastPosition;
}
