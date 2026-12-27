// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Character::getCoverPoint: finds where a line toward a fixture reaches the
// edge of the cover that it gives.
#include "CharacterInternal.h"

int Character::getCoverPoint(b2Fixture *fixture, float &fraction, b2Vec2 &normal, b2Segment &segment, bool hasEnd, bool extend)
{
    int result = -1;
    if (fixture) {
        switch (fixture->shape->type) {
        case b2CircleShape::CIRCLE: {
            if (!hasEnd)
                segment.p2 = fixture->body->getWorldPoint(fixture->shape->center);
            if (extend) {
                b2Vec2 direction = segment.p2 - segment.p1;
                direction.x *= 2.0f;
                direction.y *= 2.0f;
                segment.p1 = direction + segment.p1;
            }
            b2RayCastInput input;
            input.p1 = segment.p1;
            input.p2 = segment.p2;
            input.maxFraction = 1.0f;
            b2RayCastOutput output;
            if (fixture->shape->RayCast(&output, input, fixture->body->transform)) {
                fraction = output.fraction;
                normal = output.normal;
                result = -2;
            }
            break;
        }
        case b2CircleShape::POLYGON:
            if (!hasEnd)
                segment.p2 = fixture->body->transform.position;
            if (extend) {
                b2Vec2 direction = segment.p2 - segment.p1;
                direction.x *= 2.0f;
                direction.y *= 2.0f;
                segment.p1 = direction + segment.p1;
            }
            result = GS3DStuff::TestSegment(*reinterpret_cast<const b2PolygonShape *>(fixture->shape), fixture->body->transform, &fraction, &normal, segment, 1.0f);
            break;
        }
    }
    return result;
}
