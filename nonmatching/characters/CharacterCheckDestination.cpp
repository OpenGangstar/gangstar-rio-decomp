// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Parked. 1,928 instructions instead of 1,929; 1,906 agree in order with their registers, 1,915 by opcode. Without regard to
// order, 11 instructions of retail have no partner. All calls and all registers of long life agree.
//
// The flag -fno-early-inlining of round 25 is not needed. "used" on isAtTheWheel() and getTurn() does the same where it
// matters; without the first 1,409 instructions agree, without the second 1,885.
//
// Open:
// - 0x6b4: retail continues with the test of the path, here that block stands at 0x1044. The count is tested in a block of
//   232 here (616 / 2, less 77 lost when GCC threads the goal test), so the edge block weighs 139 and not 177. Six attempts
//   in round 27; they are used up.
// - 0x1388: the last branch is turned, with the same cause.
// - 0x1ae0 stands behind the warning (0x1b2c) here: the blocks count 16 and 18. Two attempts in round 27.
// - 0x1c7c and 0x1c88: the factors of two products of the cosine are exchanged. Their order follows the numbers of the SSA
//   names, which the PHIs of "direction" take from the names released before the second scalar replacement. Six attempts
//   in round 27; they are used up.
// Another form solves 0x6b4 and 0x1388 and has 1,929 instructions, but two blocks stand elsewhere and only 1,857 agree in
// order: in isAtGoal() "if (fixture && goal && isPursued(goal, isChasing)) { if (isBodyOf(fixture, goal)) return true; }
// return false;", and "(isChasing || !goal->isVehicle())" written out in the second goal test. There the block 0x135c counts
// 108; with 105 or less (a twentieth of the entry is 106) the replay puts it and 0xc90 where retail has them.
//
// Round 27, kept:
// - Loops over waypoints: delta is the new point minus the old end, before both are moved. This orders the stores of Z at
//   0xf14 and 0x19f4, because the scheduler prefers the store whose register dies.
// - First loop over waypoints: the count is compared in hasNext(), which GCC expands after the branch estimates. The call then
//   gives the loop flag 71 percent, and the scheduler moves both arguments of nextWaypoint() up one block (0xe20), for which
//   the block needs 40 percent.
// Not kept: isAtGoal() in 45 forms, isBodyOf() and the outer condition in other forms, the goal test in the caller (11), a
// nested helper for it (30), "used" on isAtGoal() (12); tests as helpers with two returns, alone and in pairs, and delta by
// field (about 200 forms for the cosine, names only); the edge test of getSideCenter() in 12 forms and the lane block in 15.
// The lane conditions as nested "if" solve 0x1ae0, but then the blocks of the lane speed stand elsewhere (1,846).
//
// Sections (instructions of retail / here, blocks paired by likeness), attempts of round 26 in brackets:
//   start 67/64 (3), first points 107/109 (1), lane speed 157/160 (2), crossing 102/103 (1), waypoints 68/69 (1),
//   first step 132/132 (2), loop over points 72/72 (1), loop over waypoints 71/71 (5; 3 in round 27), corner 180/180 (4), ray 147/147 (8),
//   detour 130/128 (6), side 365/365 (5), second step 99/99 (2), second loops 72/72 and 101/102 (1), end 52/55 (2).
//   An attempt is one search of at most 50 variants; most differences of count are words of the constant pool.
//
// Round 26, kept:
// - Both goal tests through isPursued() and isBodyOf(): the goal gets fp, and nearly all blocks the order of retail.
// - The ray to the side is "driveDestination - (position + across)"; it was the wrong way round before.
// - delta as copiedDifference() with Z set to zero at all places; the waypoint moved by translated(). "previous" by field.
// - The test of the side nested behind its ray: the region counts 55 instead of 65, which gives the registers of the center.
// - Range and look-ahead by "?:" from one variable.
// - Getters stay at the index of the far test and the count of the first tests; isFollowing(), isAvoiding(), isLeft(),
//   setProgress() and isZero() had no effect and are gone.
// Not kept: the progress step as a helper (10 forms), hasNext() for the loop over waypoints (9), a helper for the count and the
// path (25), other bodies of isSame() (14), lane test nested (7), sums and declarations in getSideCenter() (17), first
// condition as a helper (9), the null test of isBodyOf() in other forms (9).
//
// Round 25, with the flag, kept: larger() and the order of both heights, getCount() for the waypoints, getTurn(), isSame() and
// hasObject(). Not kept: a helper that stores the center, operators in line (frame of 444 bytes), pointer guard for the count.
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
// Round 24. Kept then: hasWay, always_inline for getSideCenter(), height read before point, the flag, and the following.
// - Start: vector as an array (no effect), first test and guard in other forms. Ray: both goal tests (31 forms).
// - First points (3): start test turned, far and lane tests nested or as helpers; only the nested lane test is kept.
// - Loop over points (4): break, continue, do and helpers for its condition. One way back instead of two lowers the estimate
//   of the loop, but not enough by itself.
// - Side (3): center compared by a helper, sums with the X edge first, y set to zero before x.
// - Corner (2): order of declarations and factors (no effect); hasWaypoint() for the limit.
// - Detour (1): index put back in 8 ways (no gain without changing the code), isZero().
// - Crossing and end: isAtTheWheel() as in setDestination(), other exits (no gain). Waypoints: step and offset (no gain).
// - setDestination() and parkVehicle() in front and behind in the same file: no effect.
#define VECTOR_SUM_OUT_OF_LINE
#define VECTOR_DIFFERENCE_OUT_OF_LINE
#include "../../src/game/characters/CharacterInternal.h"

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
// Hint: always_inline, because retail has both calls in line, and GCC refuses both without it.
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
static inline bool isBodyOf(const b2Fixture *fixture, const LevelObject *object) { return object && fixture->body == object->getBody(); }

// Number of waypoints. Name inferred.
static inline int getCount(const Path *path) { return path->waypoints.size(); }

// Number of points on the calculated way. Name inferred.
static inline int getCount(const PhysicAttributes *attributes) { return attributes->unknown_58; }

// Name inferred.
static inline bool isSame(const b2Vec2 &left, const b2Vec2 &right) { return left.x == right.x && left.y == right.y; }

// Whether the body covers an object. Name inferred.
static inline bool hasObject(const b2Body *body) { return body->cover->object != 0; }

// Angle between two directions in degrees. Name inferred. "used" is a stand-in, as for isAtTheWheel.
__attribute__((used)) static inline double getTurn(const Vector3 &left, const Vector3 &right)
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

// Whether the fixture that the ray met belongs to the goal. Name inferred.
static inline bool isAtGoal(const b2Fixture *fixture, LevelObject *goal, bool isChasing)
{
    return fixture && goal && isPursued(goal, isChasing) && isBodyOf(fixture, goal);
}

// Whether the path goes on behind the current waypoint. Name inferred. "used" is a stand-in, as for isAtTheWheel.
__attribute__((used)) static inline bool hasNext(const Character *character) { return character->physicAttributes->unknown_5c < character->path->getWaypointCount() - 1; }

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
            if (!(fixture && goal && isPursued(goal, isChasing) && isBodyOf(fixture, goal)))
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
