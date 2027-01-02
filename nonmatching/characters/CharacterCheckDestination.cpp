// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Parked. Difference: 7,728 bytes instead of 7,716 (1,932 instructions instead of 1,929), first at +0x8. All calls agree
// in number, and 1,369 instructions agree in order.
//
// Main cause of the rest: retail keeps the goal in fp, the PIC base in r5 and the address of position on the stack. Here the
// PIC base and the address of position have registers and the goal is on the stack. The goal is therefore loaded again at each
// test and the flags of the target are stored with strd.
// Weights in the allocator: goal 1,460, PIC base 2,100, address of position 2,280. The value with the lowest weight for each
// conflict (about 26, 24 to 27 and 22 to 25) is spilled first. So the goal needs about 2,000, and the address of position less
// than about 1,900. Its definition, the return slot of GetPosition() and the argument of TestRay() count about 610 each, the
// three uses at the side about 150 each. Retail therefore probably does not count one of the first three. Its two tests of the
// goal also differ: the one after a free ray looks at the fixture first, the other one at the goal first.
// The test for the larger height compares point with position here, position with point in retail.
//
// Sections (instructions of retail / here, blocks paired by likeness, state of round 21) and attempts in round 21:
//   start 45/53, first points 119/116, lane speed 114/122 (1), crossing 112/111 (1), waypoints 72/75, first step 122/125 (1),
//   loop over points 72/72 (1), loop over waypoints 71/71, corner 197/200 (1), ray 153/159 (4), detour 130/128,
//   side 368/368 (1), second step 93/98, second loops 72/72 and 70/70, end 92/93 (1).
//
// Round 20, 5 attempts: the saved index is a float (kept); static inline or inline for the helpers of this file (no
// effect); the progress step and the loops as shared helpers (not closer); getSideCenter() in 13 forms with the offset first.
// Round 21, 11 attempts, kept in each case the first form named:
// - Lane speed: unsigned shift by a cast, or a division by 64u (2 forms, same code).
// - Crossing: the path as a vector of TriangleUID, 24 bytes less (9 forms).
// - Ray: larger height with ">" (3 forms), other comparisons and helpers (11, no gain), the goal test as a helper (10),
//   the obstacle as a variable of its own (4).
// - Corner: "cosine > 1" negated and "++i" or "--i" for the step (7 forms).
// - End: the step to the middle through references (4 forms).
// - Side: the middle before the offset gives the fused multiplications of retail (8 forms, 3 of them did not compile).
// - Loop over points: both conditions in the "while" and the clamp after it. This puts the bodies out of line, as in retail
//   (10 forms). The conditional instructions for "nextLength != 0.0f" were an effect of the placement, not a surplus.
// - Steps: the offset to the start as a temporary gives it a stack slot of its own, as in retail (4 forms).
// Round 22, 6 attempts on the goal and the address of position, 1 on the corner loop:
// - Goal test as a helper or written out at either place, ray result in a variable, way as a variable (22 forms). Written out at
//   the second place, the order of both tests is that of retail, but fewer instructions agree in order (1,189).
// - Four kinds of test at both places, each with the drive or the detour first (28 forms). Most of them give the goal a register
//   (weight up to 2,620), but then the PIC base is spilled, not the address of position.
// - The same with the obstacle as a variable of its own (12 forms): the goal weighs only 1,240.
// - isChasing as one expression (kept, 4 bytes less; 4 forms).
// - Position: in a structure, from a helper, through a reference, behind a helper for the ray (7 forms). Only a declaration
//   followed by an assignment takes the return slot off the address. Then the goal and the PIC base both get registers,
//   but the copy of the vector is not in retail.
// - Body of the goal helper (7 forms): an early "return false" puts the goal in fp, again with the PIC base spilled
//   (1,947 instructions, 1,197 in order).
// Round 23, 1 attempt on the second step, 1 on the waypoints; nothing kept:
// - Second step: retail branches around "unknown_60 = progress", here the block becomes conditional instructions. Its five
//   instructions may be just within the limit of ce3, so retail's block may hold one more at that point (not proved). Tried:
//   turned and negated comparisons, references, helpers, the clamp at the end as "?:" (10 forms; some only change mi to gt).
// - Waypoints: the order of the two tests, the step as a variable, reversePath read once (8 forms). "!reversePath" in front
//   or reversePath read once saves 1 or 2 instructions, but 2 or 3 fewer agree in order.
// - First points: here the test of unknown_85 is repeated behind both calls of translated(), where retail branches back.
// - Corner loop: break at the top, step at the end, helper for the limit (8 forms, no gain).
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

static inline b2Vec2 getMiddle(const b2Segment &bounds)
{
    b2Vec2 middle;
    middle.x = (bounds.p1.x + bounds.p2.x) * 0.5f;
    middle.y = (bounds.p1.y + bounds.p2.y) * 0.5f;
    return middle;
}

// Center of the space beside a fixture; edges are measured from their own line. Uncertain purpose.
// Hint: always_inline, because retail has both calls in line, and GCC refuses the second one on its unlikely path.
static inline __attribute__((always_inline)) b2Vec2 getSideCenter(const b2Fixture *fixture)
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

// Whether the fixture belongs to the goal, which the character may run into. Name inferred.
static inline bool isGoalFixture(const b2Fixture *fixture, LevelObject *goal, bool isChasing)
{
    return fixture && goal && (isChasing || !goal->info->isVehicle) && fixture->body == goal->getBody();
}

// Moves the driven point along the path and steers it around obstacles.
void Character::checkDestination()
{
    LevelObject *goal = aiDestination;
    setDestinationFromAIDestination();
    const bool hasWay = physicAttributes->unknown_58 > 0 || path;
    if (hasWay) {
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
                            static_cast<unsigned int>(gPhysicMgr.segments[uid.segment].layers[uid.layer].triangles[uid.triangle].unknown_12[0]) >> 6, (int)getVehicle()->getMaxSpeed()), false);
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
            const float progress = delta.dotProduct(GetPosition() + Vector3(0.0f, 0.0f, 50.0f) - start) / (length * length) + lookAhead / length;
            if (physicAttributes->unknown_60 < progress)
                physicAttributes->unknown_60 = progress;
        }
        if (physicAttributes->unknown_58 > 0) {
            while (physicAttributes->unknown_60 >= 1.0f && physicAttributes->unknown_5c < physicAttributes->unknown_58 - 1) {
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
            if (physicAttributes->unknown_60 >= 1.0f)
                physicAttributes->unknown_60 = 1.0f;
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
                         reversePath ? --i : ++i) {
                        path->getWaypoint(i, next);
                        const Vector3 nextDirection = Vector3(next.X - corner.X, next.Y - corner.Y, next.Z - corner.Z).normalize();
                        const float cosine = direction.dotProduct(nextDirection);
                        if (!(cosine > 1.0f) && (cosine < -1.0f || acos(cosine) * 57.295776f > 30.0)) {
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
        position.Z = lift + (height > point.Z ? height : point.Z);
        point.Z = position.Z;
        const bool isChasing = hasState(4ULL) && isDriving() && target;
        if (isChasing && target->isHuman())
            goal = static_cast<Character *>(target)->getVehicle();
        if (TestRay(position, difference(point, position), false, false, false, true, 0, &hitNormal, &fixture, 0)
            || isGoalFixture(fixture, goal, isChasing)) {
            // Fitted: isGoalFixture() with its body test once for each case.
            if (!(fixture && goal
                    && (isChasing ? fixture->body == goal->getBody() : !goal->info->isVehicle && fixture->body == goal->getBody())))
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
                        const float progress = delta.dotProduct(GetPosition() + Vector3(0.0f, 0.0f, 50.0f) - start) / (length * length) + lookAhead / length;
                        if (physicAttributes->unknown_60 < progress)
                            physicAttributes->unknown_60 = progress;
                    }
                    if (physicAttributes->unknown_58 > 0) {
                        while (physicAttributes->unknown_60 >= 1.0f && physicAttributes->unknown_5c < physicAttributes->unknown_58 - 1) {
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
                        if (physicAttributes->unknown_60 >= 1.0f)
                            physicAttributes->unknown_60 = 1.0f;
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
                moveHalfway(physicAttributes->unknown_68, physicAttributes->unknown_70);
            }
        }
    }
    if (hasReachedDestination()) {
        if (hasState(0x100ULL) && hasState(STATE_DRIVING) && getDrivingManeuver())
            return;
        hasDestination(false);
    }
}
