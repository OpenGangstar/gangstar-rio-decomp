// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Parked. Difference: 7,788 bytes instead of 7,716 (1,947 instructions instead of 1,929), first at +0x8. Retail keeps the goal in
// a register and has a stack frame that is 16 bytes larger; it places the bodies of the two
// loops along the path out of line, where this version places them inline. The calls,
// apart from one more isDriving(), and the logic agree with the retail listing.
//
// Round 20: 5 attempts, decompiled in Ghidra. The surplus by kind: the "if (nextLength != 0.0f)" of a loop is made of
// conditional instructions here and of a branch in retail (about 11 instructions), isDriving() is called 10 times
// instead of 9, and four multiplications in getSideCenter() are fused the other way.
// 1. The saved index is a float (5 forms): 16 bytes less, kept.
// 2. The offset in getSideCenter() multiplied by 0.5 and -0.5 first (5 forms): same size, no gain in order.
// 3. getSideCenter() as the middle minus the offset of a helper of its own (8 forms). If GCC expands that helper late (a
//    template with a declared instance), the first call gets the fused instructions of retail, but the second, rare
//    call stays a call (7,708 bytes). So retail expands this helper late at both places.
// 4. static inline or inline for the helpers of this file (31 combinations): no effect.
// 5. The progress step and the two loops, which appear twice, as shared helpers, plain and as templates (14 forms):
//    7,776 to 7,812 bytes as plain helpers, 7,360 to 7,796 as templates, none closer.
#define VECTOR_SUM_OUT_OF_LINE
#define VECTOR_DIFFERENCE_OUT_OF_LINE
#include "../../src/game/characters/CharacterInternal.h"

namespace GS3DStuff {
extern float s_dt;
}

// Whether the triangle lies on the layer that belongs to the crossings of its segment.
static inline bool isOnMainLayer(const TriangleUID &uid) { return uid.layer == gPhysicMgr.segments[uid.segment].materials[0]; }

static inline bool isOnCrossing(const TriangleUID &uid)
{
    return uid.value != -1 && gPhysicMgr.segments[uid.segment].layers[uid.layer].hasIntersections
        && uid.layer != gPhysicMgr.segments[uid.segment].materials[0];
}

// Center of the space beside a fixture; edges are measured from their own line. Uncertain purpose.
static inline b2Vec2 getSideCenter(const b2Fixture *fixture)
{
    float x = 0.0f;
    float y = 0.0f;
    const b2PolygonShape *shape = reinterpret_cast<const b2PolygonShape *>(fixture->shape);
    if (shape->type == b2Shape::POLYGON && shape->vertexCount == 2) {
        const b2Transform &transform = fixture->body->transform;
        const float edgeX = shape->vertices[1].x - shape->vertices[0].x;
        const float edgeY = shape->vertices[1].y - shape->vertices[0].y;
        x = edgeY * transform.column2.x + edgeX * transform.column1.x;
        y = edgeY * transform.column2.y + edgeX * transform.column1.y;
    }
    b2Vec2 center;
    center.x = (fixture->bounds.p1.x + fixture->bounds.p2.x) * 0.5f - y * 0.5f;
    center.y = (fixture->bounds.p1.y + fixture->bounds.p2.y) * 0.5f - -x * 0.5f;
    return center;
}

static inline b2Vec2 getMiddle(const b2Segment &bounds)
{
    b2Vec2 middle;
    middle.x = (bounds.p1.x + bounds.p2.x) * 0.5f;
    middle.y = (bounds.p1.y + bounds.p2.y) * 0.5f;
    return middle;
}

// Moves the driven point along the path and steers it around obstacles.
void Character::checkDestination()
{
    LevelObject *goal = aiDestination;
    setDestinationFromAIDestination();
    if (physicAttributes->unknown_58 > 0 || path) {
        int range;
        float lookAhead;
        if (hasState(0x100ULL) && hasState(STATE_DRIVING)) {
            range = 500;
            lookAhead = 500.0f;
        } else {
            range = 100;
            lookAhead = 100.0f;
        }
        const float lift = hasState(0x100000ULL) ? 50.0f : 0.0f;
        Vector3 start;
        Vector3 end;
        if (physicAttributes->unknown_58 > 0) {
            if (!physicAttributes->unknown_85 && physicAttributes->unknown_5c > 45) {
                if (!isDriving()
                    || (isDriving() && !isOnCrossing(reinterpret_cast<TriangleUID &>(physicAttributes->unknown_30[physicAttributes->unknown_5c]))))
                    setDestination(Vector3(0.0f, 0.0f, 0.0f), range, true, true, true);
            }
            if (physicAttributes->unknown_5c == 0) {
                start = translated(GetPosition(), Vector3(0.0f, 0.0f, 50.0f));
                physicAttributes->unknown_78 = start;
            } else {
                start = translated(physicAttributes->GetPathPos(physicAttributes->unknown_5c - 1, GetPosition(), true), Vector3(0.0f, 0.0f, 50.0f));
            }
            if (!physicAttributes->unknown_85 && isDriving() && physicAttributes->UpdateCurrentLane()) {
                const TriangleUID uid = getVehicle()->physicAttributes->ground->triangle;
                if (uid.value != -1) {
                    const HeightmapLayer &layer = gPhysicMgr.segments[uid.segment].layers[uid.layer];
                    if (layer.hasIntersections)
                        getVehicle()->setTargetSpeed(Vehicle::getSpawnInitialSpeed(getVehicle()->physicAttributes->ground->unknown_58,
                            gPhysicMgr.segments[uid.segment].layers[uid.layer].triangles[uid.triangle].unknown_12[0] >> 6, (int)getVehicle()->getMaxSpeed()), false);
                    else
                        getVehicle()->setTargetSpeed(Vehicle::getSpawnInitialSpeed(getVehicle()->physicAttributes->ground->unknown_58, 1,
                            (int)getVehicle()->getMaxSpeed()), false);
                } else {
                    glf::Console::Println("WARNING: cannot setTargetSpeed because triangleUID is invalid!");
                }
            }
            end = translated(physicAttributes->GetPathPos(physicAttributes->unknown_5c, GetPosition(), true), Vector3(0.0f, 0.0f, 50.0f));
            if (hasState(0x100ULL) && hasState(STATE_DRIVING) && !physicAttributes->unknown_85 && !physicAttributes->ground->unknown_5c
                && !physicAttributes->isQueued && !isFleeing && physicAttributes->unknown_58 > 0) {
                for (int i = physicAttributes->unknown_5c; i < physicAttributes->unknown_58 - 1; ++i) {
                    if (isOnMainLayer(reinterpret_cast<TriangleUID &>(physicAttributes->unknown_30[i]))
                        && isOnCrossing(reinterpret_cast<TriangleUID &>(physicAttributes->unknown_30[i + 1]))) {
                        physicAttributes->ground->unknown_5c = true;
                        physicAttributes->ground->unknown_60 = physicAttributes->GetPathPos(i, GetPosition(), true);
                        physicAttributes->ground->unknown_6c.value = physicAttributes->unknown_30[i + 1];
                        break;
                    }
                }
            }
        } else if (path) {
            if (physicAttributes->unknown_5c == 0 && !reversePath) {
                start = GetPosition();
                physicAttributes->unknown_78 = start;
            } else {
                path->getWaypoint(physicAttributes->unknown_5c + (reversePath ? 1 : -1), start);
            }
            path->getWaypoint(physicAttributes->unknown_5c, end);
            start += Vector3(0.0f, 0.0f, 50.0f);
            end += Vector3(0.0f, 0.0f, 50.0f);
        }

        Vector3 hitNormal(0.0f, 0.0f, 0.0f);
        Vector3 hitPoint(0.0f, 0.0f, 0.0f);
        b2Fixture *fixture = 0;
        Vector3 delta(end.X - start.X, end.Y - start.Y, 0.0f);
        Vector3 position = GetPosition();
        const float savedProgress = physicAttributes->unknown_60;
        const float savedIndex = physicAttributes->unknown_5c;
        float length = delta.getLength();
        if (length == 0.0f) {
            physicAttributes->unknown_60 = 1.0f;
        } else if (physicAttributes->unknown_85 && physicAttributes->unknown_58 > 0) {
            if (isDriving())
                physicAttributes->unknown_60 += 100.0f / length + getSpeed() * 100.0f * (unsigned int)GS3DStuff::s_dt / 1000.0f;
            else
                physicAttributes->unknown_60 += 100.0f / length;
        } else {
            const Vector3 offset = GetPosition() + Vector3(0.0f, 0.0f, 50.0f) - start;
            const float progress = delta.dotProduct(offset) / (length * length) + lookAhead / length;
            if (physicAttributes->unknown_60 < progress)
                physicAttributes->unknown_60 = progress;
        }
        if (physicAttributes->unknown_58 > 0) {
            while (physicAttributes->unknown_60 >= 1.0f) {
                if (physicAttributes->unknown_5c >= physicAttributes->unknown_58 - 1) {
                    physicAttributes->unknown_60 = 1.0f;
                    break;
                }
                ++physicAttributes->unknown_5c;
                const Vector3 next = translated(physicAttributes->GetPathPos(physicAttributes->unknown_5c, GetPosition(), true), Vector3(0.0f, 0.0f, 50.0f));
                start = end;
                end = next;
                delta = Vector3(end.X - start.X, end.Y - start.Y, 0.0f);
                const float nextLength = delta.getLength();
                if (nextLength != 0.0f) {
                    physicAttributes->unknown_60 = (physicAttributes->unknown_60 - 1.0f) * length / nextLength;
                    length = nextLength;
                }
            }
        } else if (path) {
            while (physicAttributes->unknown_60 >= 1.0f && (loopPath || physicAttributes->unknown_5c < path->getWaypointCount() - 1)) {
                Vector3 next(0.0f, 0.0f, 0.0f);
                nextWaypoint(next);
                physicAttributes->unknown_5c = waypoint;
                next += Vector3(0.0f, 0.0f, 50.0f);
                start = end;
                end = next;
                delta = Vector3(end.X - start.X, end.Y - start.Y, 0.0f);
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
                    for (int i = physicAttributes->unknown_5c + (reversePath ? -1 : 1); reversePath ? i >= 0 : i < (int)path->waypoints.size();
                         i += reversePath ? -1 : 1) {
                        path->getWaypoint(i, next);
                        const Vector3 nextDirection = Vector3(next.X - corner.X, next.Y - corner.Y, next.Z - corner.Z).normalize();
                        const float cosine = direction.dotProduct(nextDirection);
                        if (cosine <= 1.0f && (cosine < -1.0f || acos(cosine) * 57.29578f > 30.0)) {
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
        Vector3 point(start.X + delta.X * physicAttributes->unknown_60, start.Y + delta.Y * physicAttributes->unknown_60,
            start.Z + delta.Z * physicAttributes->unknown_60);
        const Vector3 ground = point;
        position.Z = lift + (position.Z <= point.Z ? point.Z : position.Z);
        point.Z = position.Z;
        bool isChasing = false;
        if (hasState(4ULL) && isDriving() && target) {
            if (target->isHuman())
                goal = static_cast<Character *>(target)->getVehicle();
            isChasing = true;
        }
        if (TestRay(position, difference(point, position), false, false, false, true, 0, &hitNormal, &fixture, 0)
            || (fixture && goal && (isChasing || !goal->info->isVehicle) && fixture->body == goal->getBody())) {
            if (!(fixture && goal && (isChasing || !goal->info->isVehicle) && fixture->body == goal->getBody()))
                physicAttributes->unknown_64 = false;
            driveDestination = ground;
            physicAttributes->unknown_78 = point;
            if (hasState(0x100ULL) && hasState(STATE_DRIVING))
                physicAttributes->unknown_84 = true;
        } else {
            if (physicAttributes->unknown_58 == 0 && path)
                waypoint = (int)savedIndex;
            physicAttributes->unknown_5c = (int)savedIndex;
            physicAttributes->unknown_60 = savedProgress;
            Vector3 ray(0.0f, 0.0f, 0.0f);
            Vector3 along(0.0f, 0.0f, 0.0f);
            fixture = 0;
            const Vector3 previous = driveDestination;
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
                    if (center.x != physicAttributes->unknown_68.x || center.y != physicAttributes->unknown_68.y) {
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
                    if (!TestRay(position + across, position + across - driveDestination, false, false, false, true, 0, &hitNormal, &side, 0) && side) {
                        const b2Vec2 sideCenter = getSideCenter(side);
                        if (sideCenter.x != physicAttributes->unknown_68.x || sideCenter.y != physicAttributes->unknown_68.y) {
                            const b2PolygonShape *shape = reinterpret_cast<const b2PolygonShape *>(side->shape);
                            if (fixture->body->cover->object && shape->type == b2Shape::POLYGON && shape->vertexCount == 2) {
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
                    if (length == 0.0f) {
                        physicAttributes->unknown_60 = 1.0f;
                    } else if (physicAttributes->unknown_85 && physicAttributes->unknown_58 > 0) {
                        if (isDriving())
                            physicAttributes->unknown_60 += 100.0f / length + getSpeed() * 100.0f * (unsigned int)GS3DStuff::s_dt / 1000.0f;
                        else
                            physicAttributes->unknown_60 += 100.0f / length;
                    } else {
                        const Vector3 offset = GetPosition() + Vector3(0.0f, 0.0f, 50.0f) - start;
                        const float progress = delta.dotProduct(offset) / (length * length) + lookAhead / length;
                        if (physicAttributes->unknown_60 < progress)
                            physicAttributes->unknown_60 = progress;
                    }
                    if (physicAttributes->unknown_58 > 0) {
                        while (physicAttributes->unknown_60 >= 1.0f) {
                            if (physicAttributes->unknown_5c >= physicAttributes->unknown_58 - 1) {
                                physicAttributes->unknown_60 = 1.0f;
                                break;
                            }
                            ++physicAttributes->unknown_5c;
                            const Vector3 next = translated(physicAttributes->GetPathPos(physicAttributes->unknown_5c, GetPosition(), true), Vector3(0.0f, 0.0f, 50.0f));
                            start = end;
                            end = next;
                            delta = Vector3(end.X - start.X, end.Y - start.Y, 0.0f);
                            const float nextLength = delta.getLength();
                            if (nextLength != 0.0f) {
                                physicAttributes->unknown_60 = (physicAttributes->unknown_60 - 1.0f) * length / nextLength;
                                length = nextLength;
                            }
                        }
                    } else if (path) {
                        while (physicAttributes->unknown_60 >= 1.0f && (loopPath || physicAttributes->unknown_5c < (int)path->waypoints.size() - 1)) {
                            Vector3 next(0.0f, 0.0f, 0.0f);
                            nextWaypoint(next);
                            physicAttributes->unknown_5c = waypoint;
                            next += Vector3(0.0f, 0.0f, 50.0f);
                            start = end;
                            end = next;
                            delta = Vector3(end.X - start.X, end.Y - start.Y, 0.0f);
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
                physicAttributes->unknown_68.x += (physicAttributes->unknown_70.x - physicAttributes->unknown_68.x) * 0.5f;
                physicAttributes->unknown_68.y += (physicAttributes->unknown_70.y - physicAttributes->unknown_68.y) * 0.5f;
            }
        }
    }
    if (hasReachedDestination()) {
        if (hasState(0x100ULL) && hasState(STATE_DRIVING) && getDrivingManeuver())
            return;
        hasDestination(false);
    }
}
