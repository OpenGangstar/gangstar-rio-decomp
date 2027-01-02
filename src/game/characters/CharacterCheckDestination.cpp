// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#define VECTOR_SUM_OUT_OF_LINE
#define VECTOR_DIFFERENCE_OUT_OF_LINE
#include "CharacterInternal.h"

namespace GS3DStuff {
extern float s_dt;
}

// Like translated(), but subtracts. Name inferred.
static inline Vector3 copiedDifference(const Vector3 &left, const Vector3 &right)
{
    Vector3 result(left);
    result.X -= right.X;
    result.Y -= right.Y;
    result.Z -= right.Z;
    return result;
}

// Whether the triangle lies on the layer that belongs to the crossings of its segment.
static inline bool isOnMainLayer(const TriangleUID &uid)
{
    if (uid.layer == gPhysicMgr.segments[uid.segment].materials[0])
        return true;
    return false;
}

static inline bool isOnCrossing(const TriangleUID &uid)
{
    return uid.value != -1 && gPhysicMgr.segments[uid.segment].layers[uid.layer].hasIntersections
        && uid.layer != gPhysicMgr.segments[uid.segment].materials[0];
}

static inline b2Vec2 getMiddle(const b2Segment &bounds)
{
    b2Vec2 middle;
    middle.x = (bounds.p1.x + bounds.p2.x) * 0.5f;
    middle.y = (bounds.p1.y + bounds.p2.y) * 0.5f;
    return middle;
}

// Center of the space beside a fixture; edges are measured from their own line. Uncertain purpose.
// Stand-in: always_inline, because retail has both calls in line, and GCC refuses them without it.
static inline __attribute__((always_inline)) b2Vec2 getSideCenter(const b2Fixture *fixture)
{
    float y = 0.0f;
    float x = 0.0f;
    const b2PolygonShape *shape = reinterpret_cast<const b2PolygonShape *>(fixture->shape);
    if (shape->type == b2Shape::POLYGON && shape->vertexCount == 2) {
        const b2Transform &transform = fixture->body->transform;
        const float edgeX = shape->vertices[1].x - shape->vertices[0].x;
        const float edgeY = shape->vertices[1].y - shape->vertices[0].y;
        x = edgeX * transform.column1.x + edgeY * transform.column2.x;
        y = edgeX * transform.column1.y + edgeY * transform.column2.y;
    }
    b2Vec2 center = getMiddle(fixture->bounds);
    b2Vec2 offset;
    offset.x = y * 0.5f;
    offset.y = x * -0.5f;
    center.x -= offset.x;
    center.y -= offset.y;
    return center;
}

// Moves a point halfway to another one. Name inferred.
static inline void moveHalfway(b2Vec2 &point, const b2Vec2 &target)
{
    point.x += (target.x - point.x) * 0.5f;
    point.y += (target.y - point.y) * 0.5f;
}

// Name inferred.
static inline float larger(float left, float right) { return left > right ? left : right; }

// Getters for the state of the driven path; names inferred. A condition that reads a field through one is estimated as a
// call, so it gives another order of the blocks than the bare field.
static inline int getIndex(const PhysicAttributes *attributes) { return attributes->unknown_5c; }

// Whether the fixture is part of the object. Name inferred. Both callers have tested the object before; the test is fitted,
// and the compiler removes it.
static inline bool isBodyOf(const b2Fixture *fixture, const LevelObject *object)
{
    return object && fixture->body == object->getBody();
}

// Number of waypoints. Name inferred.
static inline int getCount(const Path *path) { return path->waypoints.size(); }

// Number of points on the calculated way. Name inferred.
static inline int getCount(const PhysicAttributes *attributes) { return attributes->unknown_58; }

// Name inferred.
static inline bool isSame(const b2Vec2 &left, const b2Vec2 &right) { return left.x == right.x && left.y == right.y; }

// Whether the body covers an object. Name inferred.
static inline bool hasObject(const b2Body *body) { return body->cover->object != 0; }

// Angle between two directions in degrees. Name inferred.
static inline double getTurn(Vector3 left, Vector3 right)
{
    const float cosine = left.dotProduct(right);
    if (cosine > 1.0f)
        return 0.0;
    if (cosine < -1.0f)
        return 180.0;
    return acos(cosine) * 57.295776f;
}

// The body of isDriving(), as in CharacterSetDestination.cpp; retail has it in line next to its calls. Name inferred.
// "used" is a stand-in: it makes GCC expand the helper only after it has estimated the branches.
__attribute__((used)) static inline bool isAtTheWheel(const Character *character)
{
    return character->hasState(Character::STATE_IN_VEHICLE) && character->hasState(Character::STATE_DRIVING);
}

// Whether the goal counts for the driver: always in a chase, else only if it is no vehicle. Name inferred.
static inline bool isPursued(const LevelObject *goal, bool isChasing)
{
    if (!isChasing && goal->isVehicle())
        return false;
    return true;
}

// Whether the fixture that the ray met belongs to the goal. Name inferred. The second test of the fixture is fitted: the
// compiler removes it, but it lowers the estimate of the block with getBody(), which then stands where retail has it.
static inline bool isAtGoal(const b2Fixture *fixture, LevelObject *goal, bool isChasing)
{
    if (fixture && goal && isPursued(goal, isChasing)) {
        if (fixture && isBodyOf(fixture, goal))
            return true;
    }
    return false;
}

// Whether the path goes on behind the current waypoint. Name inferred. "used" is a stand-in, as for isAtTheWheel.
__attribute__((used)) static inline bool hasNext(const Character *character)
{
    return character->physicAttributes->unknown_5c < character->path->getWaypointCount() - 1;
}

// Gives the driven vehicle the speed of its lane, or warns if it stands on no triangle. Name inferred. "used" is a stand-in,
// as for isAtTheWheel. Hint: nobody uses the result. Returning it in a variable changes the estimates of the branches, which
// puts the warning and the two arms where retail has them.
__attribute__((used)) static inline bool updateLaneSpeed(Character *character)
{
    bool result = false;
    if (!character->physicAttributes->unknown_85 && character->isDriving() && character->physicAttributes->UpdateCurrentLane()) {
        const TriangleUID uid = character->getVehicle()->physicAttributes->ground->triangle;
        if (uid.value == -1) {
            glf::Console::Println("WARNING: cannot setTargetSpeed because triangleUID is invalid\n");
            return result;
        }
        const HeightmapLayer &layer = gPhysicMgr.segments[uid.segment].layers[uid.layer];
        if (layer.hasIntersections)
            character->getVehicle()->setTargetSpeed(Vehicle::getSpawnInitialSpeed(character->getVehicle()->physicAttributes->ground->unknown_58,
                static_cast<unsigned int>(gPhysicMgr.segments[uid.segment].layers[uid.layer].triangles[uid.triangle].unknown_12[0]) >> 6, (int)character->getVehicle()->getMaxSpeed()), false);
        else
            character->getVehicle()->setTargetSpeed(Vehicle::getSpawnInitialSpeed(character->getVehicle()->physicAttributes->ground->unknown_58, 1,
                (int)character->getVehicle()->getMaxSpeed()), false);
        result = true;
    }
    return result;
}

// Moves the driven point along the path and steers it around obstacles.
void Character::checkDestination()
{
    LevelObject *goal = aiDestination;
    setDestinationFromAIDestination();
    if (getCount(physicAttributes) > 0 || path) {
        const bool isOnWheels = isAtTheWheel(this);
        const int range = isOnWheels ? 500 : 100;
        const float lookAhead = isOnWheels ? 500.0f : 100.0f;
        const float lift = hasState(0x100000ULL) ? 50.0f : 0.0f;
        Vector3 start;
        Vector3 end;
        if (getCount(physicAttributes) > 0) {
            if (!physicAttributes->unknown_85 && getIndex(physicAttributes) > 45 && (!isDriving()
                || (isDriving() && !isOnCrossing(reinterpret_cast<TriangleUID &>(physicAttributes->unknown_30[physicAttributes->unknown_5c]))))) {
                setDestination(Vector3(0.0f, 0.0f, 0.0f), range, true, true, true);
            }
            if (physicAttributes->unknown_5c == 0) {
                start = GetPosition();
                start += Vector3(0.0f, 0.0f, 50.0f);
                physicAttributes->unknown_78 = start;
            } else {
                start = physicAttributes->GetPathPos(physicAttributes->unknown_5c - 1, GetPosition(), true);
                start += Vector3(0.0f, 0.0f, 50.0f);
            }
            updateLaneSpeed(this);
            end = physicAttributes->GetPathPos(physicAttributes->unknown_5c, GetPosition(), true);
            end += Vector3(0.0f, 0.0f, 50.0f);
            if (isAtTheWheel(this) && !physicAttributes->unknown_85 && !physicAttributes->ground->unknown_5c
                && !physicAttributes->isQueued && !isFleeing && getCount(physicAttributes) > 0) {
                for (int i = physicAttributes->unknown_5c; i < physicAttributes->unknown_58 - 1; ++i) {
                    if (isOnMainLayer(reinterpret_cast<std::vector<TriangleUID, GameAllocator<TriangleUID> > &>(physicAttributes->unknown_30)[i])
                        && isOnCrossing(reinterpret_cast<std::vector<TriangleUID, GameAllocator<TriangleUID> > &>(physicAttributes->unknown_30)[i + 1])) {
                        physicAttributes->ground->unknown_5c = true;
                        physicAttributes->ground->unknown_60 = physicAttributes->GetPathPos(i, GetPosition(), true);
                        physicAttributes->ground->unknown_6c.value = physicAttributes->unknown_30[i + 1];
                        break;
                    }
                }
            }
        } else if (path) {
            if (getIndex(physicAttributes) == 0 && !reversePath) {
                start = GetPosition();
                physicAttributes->unknown_78 = start;
            } else {
                path->getWaypoint(getIndex(physicAttributes) + (reversePath ? 1 : -1), start);
            }
            path->getWaypoint(getIndex(physicAttributes), end);
            start += Vector3(0.0f, 0.0f, 50.0f);
            end += Vector3(0.0f, 0.0f, 50.0f);
        }

        Vector3 hitNormal(0.0f, 0.0f, 0.0f);
        Vector3 hitPoint(0.0f, 0.0f, 0.0f);
        b2Fixture *fixture = 0;
        Vector3 delta = copiedDifference(end, start);
        delta.Z = 0.0f;
        Vector3 position = GetPosition();
        const float savedProgress = physicAttributes->unknown_60;
        const float savedIndex = physicAttributes->unknown_5c;
        float length = delta.getLength();
        if (length == 0.0f) {
            physicAttributes->unknown_60 = 1.0f;
        } else if (physicAttributes->unknown_85 && getCount(physicAttributes) > 0) {
            if (isDriving())
                physicAttributes->unknown_60 += 100.0f / length + getSpeed() * 100.0f * (unsigned int)GS3DStuff::s_dt / 1000.0f;
            else
                physicAttributes->unknown_60 += 100.0f / length;
        } else {
            const float progress = delta.dotProduct(GetPosition() + Vector3(0.0f, 0.0f, 50.0f) - start) / (length * length) + lookAhead / length;
            if (physicAttributes->unknown_60 < progress)
                physicAttributes->unknown_60 = progress;
        }
        if (getCount(physicAttributes) > 0) {
            while (physicAttributes->unknown_60 >= 1.0f && physicAttributes->unknown_5c < physicAttributes->unknown_58 - 1) {
                ++physicAttributes->unknown_5c;
                const Vector3 next = translated(physicAttributes->GetPathPos(physicAttributes->unknown_5c, GetPosition(), true), Vector3(0.0f, 0.0f, 50.0f));
                start = end;
                end = next;
                delta = copiedDifference(end, start);
                delta.Z = 0.0f;
                const float nextLength = delta.getLength();
                if (nextLength != 0.0f) {
                    physicAttributes->unknown_60 = (physicAttributes->unknown_60 - 1.0f) * length / nextLength;
                    length = nextLength;
                }
            }
            if (physicAttributes->unknown_60 >= 1.0f)
                physicAttributes->unknown_60 = 1.0f;
        } else if (path) {
            while (physicAttributes->unknown_60 >= 1.0f && (loopPath || hasNext(this))) {
                Vector3 next(0.0f, 0.0f, 0.0f);
                nextWaypoint(next);
                physicAttributes->unknown_5c = waypoint;
                next = translated(next, Vector3(0.0f, 0.0f, 50.0f));
                delta = copiedDifference(next, end);
                delta.Z = 0.0f;
                start = end;
                end = next;
                const float nextLength = delta.getLength();
                if (nextLength != 0.0f) {
                    physicAttributes->unknown_60 = (physicAttributes->unknown_60 - 1.0f) * length / nextLength;
                    length = nextLength;
                }
            }
            if (isDriving() && !physicAttributes->ground->unknown_5c) {
                if (hasState(4ULL) && getVehicle() && !GameObjectManager::isBoat(getVehicle()->metatype)) {
                    Vector3 direction = (end - start).normalize();
                    Vector3 corner = end;
                    Vector3 next(0.0f, 0.0f, 0.0f);
                    for (int i = physicAttributes->unknown_5c + (reversePath ? -1 : 1); reversePath ? i >= 0 : i < getCount(path);
                        reversePath ? --i : ++i) {
                        path->getWaypoint(i, next);
                        const Vector3 nextDirection = difference(next, corner).normalize();
                        if (getTurn(direction, nextDirection) > 30.0) {
                            physicAttributes->ground->unknown_5c = true;
                            physicAttributes->ground->unknown_60 = corner;
                            break;
                        }
                        direction = nextDirection;
                        corner = next;
                    }
                }
                if (!loopPath && physicAttributes->unknown_5c == (int)path->waypoints.size() - 1) {
                    physicAttributes->ground->unknown_5c = true;
                    physicAttributes->unknown_91 = true;
                    initCatchUp(0, 0, 0, 0);
                    path->getWaypoint(physicAttributes->unknown_5c, physicAttributes->ground->unknown_60);
                }
            }
        }
        if (physicAttributes->unknown_60 < 0.0f)
            physicAttributes->unknown_60 = 0.0f;
        const float height = position.Z;
        Vector3 point(start.X + delta.X * physicAttributes->unknown_60, start.Y + delta.Y * physicAttributes->unknown_60,
            start.Z + delta.Z * physicAttributes->unknown_60);
        const Vector3 ground = point;
        point.Z = lift + larger(height, point.Z);
        position.Z = point.Z;
        const bool isChasing = hasState(4ULL) && isDriving() && target;
        if (isChasing && target->isHuman())
            goal = static_cast<Character *>(target)->getVehicle();
        if (TestRay(position, copiedDifference(point, position), false, false, false, true, 0, &hitNormal, &fixture, 0)
            || isAtGoal(fixture, goal, isChasing)) {
            if (!(fixture && goal && (isChasing || !goal->isVehicle()) && isBodyOf(fixture, goal)))
                physicAttributes->unknown_64 = false;
            driveDestination = ground;
            physicAttributes->unknown_78 = point;
            if (isAtTheWheel(this))
                physicAttributes->unknown_84 = true;
        } else {
            if (physicAttributes->unknown_58 == 0 && path)
                waypoint = (int)savedIndex;
            physicAttributes->unknown_5c = (int)savedIndex;
            physicAttributes->unknown_60 = savedProgress;
            Vector3 ray(0.0f, 0.0f, 0.0f);
            Vector3 along(0.0f, 0.0f, 0.0f);
            fixture = 0;
            const Vector3 previous(driveDestination.X, driveDestination.Y, driveDestination.Z);
            if (physicAttributes->unknown_64 && physicAttributes->unknown_68.x == 0.0f && physicAttributes->unknown_68.y == 0.0f)
                physicAttributes->unknown_64 = false;
            if (physicAttributes->unknown_64)
                ray = Vector3(physicAttributes->unknown_68.x * 100.0f, physicAttributes->unknown_68.y * 100.0f, driveDestination.Z) - driveDestination;
            if ((!physicAttributes->unknown_64
                && !TestRay(physicAttributes->unknown_78, point - physicAttributes->unknown_78, false, false, false, true, &hitPoint, &hitNormal, &fixture, 0))
                || (physicAttributes->unknown_64 && !TestRay(driveDestination, ray, false, false, false, true, &hitPoint, &hitNormal, &fixture, 0))) {
                if (fixture) {
                    along.X = -hitNormal.Y;
                    along.Y = hitNormal.X;
                    const b2Vec2 center = getSideCenter(fixture);
                    if (!isSame(center, physicAttributes->unknown_68)) {
                        physicAttributes->unknown_68 = center;
                        physicAttributes->unknown_70 = getMiddle(fixture->bounds);
                    }
                    ray.normalize();
                    if (!physicAttributes->unknown_64) {
                        physicAttributes->unknown_64 = true;
                        if ((driveDestination.X - position.X) * (center.y * 100.0f - position.Y)
                            - (driveDestination.Y - position.Y) * (center.x * 100.0f - position.X) < 0.0f)
                            physicAttributes->unknown_65 = true;
                        else
                            physicAttributes->unknown_65 = false;
                    }
                    if (physicAttributes->unknown_65)
                        along = -along;
                    if (isDriving())
                        driveDestination = hitPoint + hitNormal * 50.0f - ray * 200.0f + along * 150.0f;
                    else
                        driveDestination = hitPoint + hitNormal * 10.0f - ray * 60.0f + along * 30.0f;
                    b2Fixture *side = 0;
                    Vector3 across = driveDestination - position;
                    const float x = across.X;
                    across.X = across.Y * (physicAttributes->unknown_65 ? 1.0f : -1.0f);
                    across.Y = (physicAttributes->unknown_65 ? -1.0f : 1.0f) * x;
                    across = across.normalize() * (isDriving() ? 100.0f : 30.0f);
                    if (!TestRay(position + across, driveDestination - (position + across), false, false, false, true, 0, &hitNormal, &side, 0)) {
                        if (side) {
                            const b2Vec2 sideCenter = getSideCenter(side);
                            if (!isSame(sideCenter, physicAttributes->unknown_68)) {
                                const b2PolygonShape *shape = reinterpret_cast<const b2PolygonShape *>(side->shape);
                                if (hasObject(fixture->body) && shape->type == b2Shape::POLYGON && shape->vertexCount == 2) {
                                    const float edgeX = shape->vertices[0].x - shape->vertices[1].x;
                                    const float edgeY = shape->vertices[0].y - shape->vertices[1].y;
                                    if (edgeX * edgeX + edgeY * edgeY > 100.0f) {
                                        physicAttributes->unknown_65 = !physicAttributes->unknown_65;
                                        physicAttributes->unknown_66 = true;
                                    }
                                }
                                physicAttributes->unknown_68 = sideCenter;
                                physicAttributes->unknown_70 = getMiddle(side->bounds);
                            }
                            driveDestination = previous;
                            physicAttributes->unknown_84 = true;
                        }
                    }
                    if (length == 0.0f) {
                        physicAttributes->unknown_60 = 1.0f;
                    } else if (physicAttributes->unknown_85 && getCount(physicAttributes) > 0) {
                        if (isDriving())
                            physicAttributes->unknown_60 += 100.0f / length + getSpeed() * 100.0f * (unsigned int)GS3DStuff::s_dt / 1000.0f;
                        else
                            physicAttributes->unknown_60 += 100.0f / length;
                    } else {
                        const float progress = delta.dotProduct(GetPosition() + Vector3(0.0f, 0.0f, 50.0f) - start) / (length * length) + lookAhead / length;
                        if (physicAttributes->unknown_60 < progress)
                            physicAttributes->unknown_60 = progress;
                    }
                    if (getCount(physicAttributes) > 0) {
                        while (physicAttributes->unknown_60 >= 1.0f && physicAttributes->unknown_5c < physicAttributes->unknown_58 - 1) {
                            ++physicAttributes->unknown_5c;
                            const Vector3 next = translated(physicAttributes->GetPathPos(physicAttributes->unknown_5c, GetPosition(), true), Vector3(0.0f, 0.0f, 50.0f));
                            start = end;
                            end = next;
                            delta = copiedDifference(end, start);
                            delta.Z = 0.0f;
                            const float nextLength = delta.getLength();
                            if (nextLength != 0.0f) {
                                physicAttributes->unknown_60 = (physicAttributes->unknown_60 - 1.0f) * length / nextLength;
                                length = nextLength;
                            }
                        }
                        if (physicAttributes->unknown_60 >= 1.0f)
                            physicAttributes->unknown_60 = 1.0f;
                    } else if (path) {
                        while (physicAttributes->unknown_60 >= 1.0f && (loopPath || physicAttributes->unknown_5c < (int)path->waypoints.size() - 1)) {
                            Vector3 next(0.0f, 0.0f, 0.0f);
                            nextWaypoint(next);
                            physicAttributes->unknown_5c = waypoint;
                            next = translated(next, Vector3(0.0f, 0.0f, 50.0f));
                            delta = copiedDifference(next, end);
                            delta.Z = 0.0f;
                            start = end;
                            end = next;
                            const float nextLength = delta.getLength();
                            if (nextLength != 0.0f) {
                                physicAttributes->unknown_60 = (physicAttributes->unknown_60 - 1.0f) * length / nextLength;
                                length = nextLength;
                            }
                        }
                    }
                    if (physicAttributes->unknown_60 < 0.0f)
                        physicAttributes->unknown_60 = 0.0f;
                }
            } else if (physicAttributes->unknown_64) {
                moveHalfway(physicAttributes->unknown_68, physicAttributes->unknown_70);
            }
        }
    }
    if (hasReachedDestination() && !(isAtTheWheel(this) && getDrivingManeuver()))
        hasDestination(false);
}
