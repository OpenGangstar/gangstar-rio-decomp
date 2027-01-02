// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Character::pollForCover, which does not match yet. The comment above the function
// gives the difference that tools.trial reports.
#include "../../src/game/characters/CharacterInternal.h"

// Compiler dumps (sched2): both instructions have priority 64 and two dependents, so their order in
// the RTL decides, and the colour is a temporary that is computed before the arguments are placed.
// Retail must have formed the address first; no source form for that is known yet.
// Difference: 2 of 344 words. Retail forms the address of the cover segment one
// instruction before the colour for drawSegment; here they are exchanged. Tried:
// named and shared colours, a copy of the segment, inline helpers and references.
// Round 12: 1 attempt (44 forms of the colour, the segment, the height and helpers for the call), none better.
// The scheduler gives both instructions the same priority (63) and keeps their order of creation, so retail
// must create the address first. -fno-unit-at-a-time changes nothing.
// Round 10: 2 attempts. Late helpers for the segment, the colour, the single call and the whole drawing
// block (2 or 10 words); a helper that takes the colour by value exchanges more of its instructions (5).
// Measured by w08: in sched1 both instructions have priority 63, two dependents and the same position rule, so the
// colour wins by order. One step less in its chain, or one more dependent of the address, would exchange them. Two
// b2Vec2 in the callback with a cast to the segment put the address first, but expand splits it and gcse1 shares it
// with the QueryAABB call (36 words).
// Round 11: 1 attempt. The height repeated as an expression (13 words), one named point (8 bytes shorter), other fixture names.
// Round 38: 3 attempts, none better. An unfolded pointer to the segment gives retail's order if gcse1 does not share
// &callback with QueryAABB(), but the rest of the function needs gcse1. See CharacterPollForCover.md.
// Round 29: 4 attempts (kinds of member, carried colours, -fno-gcse), none better.
// The vertices are read through a cast, because naming the member gives another
// address form.
// Name inferred.
inline Vector3 offsetPoint(const Vector3 &point, const Vector3 &offset)
{
    Vector3 result(point);
    result.X += offset.X;
    result.Y += offset.Y;
    result.Z += offset.Z;
    return result;
}

void Character::pollForCover()
{
    if (!body)
        return;
    const b2Vec2 position = body->transform.position;
    isCovered();
    b2AABB area;
    area.lowerBound.x = position.x - 3.5f;
    area.lowerBound.y = position.y - 3.5f;
    area.upperBound.x = position.x + 3.5f;
    area.upperBound.y = position.y + 3.5f;
    area.lowerZ = GetPosition().Z / 100.0f - 3.5f;
    area.upperZ = GetPosition().Z / 100.0f + 3.5f;
    if (debugCover)
        GS3DStuff::drawAABB(area, glitch::video::SColor(255, 20, 147, 255));
    AABBQueryCallback callback(QUERY_COVER);
    callback.source = this;
    PhysicAttributes::s_world->QueryAABB(&callback, area);
    if (callback.coverFixture) {
        coverEnd = callback.coverSegment.p2;
        const Vector3 normal(callback.coverNormal.x, callback.coverNormal.y, 0.0f);
        coverNormal = normal;
        coverDestination = offsetPoint(callback.coverPoint, normal * 30.0f);
        switch (callback.coverFixture->shape->type) {
 case b2Shape::CIRCLE: {
            if (unknown_554) {
                if (coverEdge != -2) {
                    coverMovingLeft = true;
                    unknown_559 = false;
                    unknown_564 = 0.7f;
                    unknown_58c.X = normal.X;
                    unknown_58c.Y = normal.Y;
                }
                if (coverCameraState > 1 && unknown_58c.dotProduct(normal) <= unknown_564) {
                    coverCameraState = 0;
                    unknown_58c.X = normal.X;
                    unknown_58c.Y = normal.Y;
                    unknown_564 = 0.0f;
                    unknown_559 = !unknown_559;
                }
            }
        break; }
 case b2Shape::POLYGON: {
            if (callback.coverFixture != coverFixture || callback.coverEdge != coverEdge || unknown_5b0) {
                const b2PolygonShape *shape = reinterpret_cast<const b2PolygonShape *>(callback.coverFixture->shape);
const b2Vec2 *vertices = reinterpret_cast<const b2Vec2 *>(reinterpret_cast<const char *>(shape) + 20);
                const b2Vec2 start = vertices[callback.coverEdge];
 b2Vec2 half = vertices[(callback.coverEdge + 1) % shape->vertexCount] - start;
                half.x *= 0.5f;
                half.y *= 0.5f;
                coverEnd.x = half.x + start.x - half.y;
                coverEnd.y = half.x + (half.y + start.y);
                coverEnd = callback.coverFixture->body->getWorldPoint(coverEnd);
                if (unknown_554 && (coverEdge != -2 || unknown_559) && callback.coverFixture->body == coverFixture->body) {
                    coverMovingLeft = false;
                    unknown_559 = false;
                    coverCameraState = 0;
                }
            }
        }
}
        coverFixture = callback.coverFixture;
        coverEdge = callback.coverEdge;
        unknown_555 = true;
        if (debugCover) {
            float height = 0.0f;
            switch (callback.coverFixture->shape->type) {
 case b2Shape::CIRCLE:
                height = (callback.coverFixture->body->z + callback.coverFixture->shape->zMax) * 100.0f;
            break;
 case b2Shape::POLYGON:
                height = (callback.coverFixture->body->z + reinterpret_cast<const b2PolygonShape *>(callback.coverFixture->shape)->zMax) * 100.0f;
break;
}
            height += 1.0f;
            GS3DStuff::drawShape(callback.coverFixture, glitch::video::SColor(255, 0, 0, 255));
            GS3DStuff::drawSegment(callback.coverSegment, height, glitch::video::SColor(255, 0, 0, 255));
            GS3DStuff::drawPoint(Vector3(callback.coverPoint.X, callback.coverPoint.Y, 0.0f), height, 5.0f, glitch::video::SColor(255, 0, 0, 255));
            GS3DStuff::drawLine(Vector3(callback.coverPoint.X, callback.coverPoint.Y, 0.0f),
                offsetPoint(Vector3(callback.coverPoint.X, callback.coverPoint.Y, 0.0f), coverNormal * 100.0f), height, glitch::video::SColor(255, 0, 0, 255));
        }
        if (unknown_5b0)
            unknown_5b0 = false;
    } else {
        if (unknown_554 && coverFixture && !coverFixture->isSensor)
            coverFixture->body->cover->user = 0;
        unknown_554 = false;
        unknown_557 = true;
        coverCameraState = 4;
        coverMovingLeft = false;
        coverEdge = -1;
        unknown_559 = false;
        unknown_564 = 0.0f;
        coverFixture = 0;
        unknown_5b0 = false;
    }
}
