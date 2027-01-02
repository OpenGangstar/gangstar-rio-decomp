// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Character::updatePhysic: moves a character with the ground, along slopes and
// through a fall, and keeps it inside the world.
//
// Difference: 1 of 785 words (+0x338), the operand order of one addition: the X part of the velocity on a
// slope. GCC orders the operands by the number of their SSA names, the smaller first. Early scalar
// replacement (the esra dump) takes the names of the velocity copies from the list of released names, in
// the order of the blocks. Here the X part gets a small number on the slope; retail needs a larger one
// than that of pushX.
// Attempts in round 8, none with a new match: "used" on velocityOf, SetLinearVelocity, opposite and
// operator+; the push as a Vector3 in either block and in both; the push as a b2Vec2 in either and both.
// Round 9: 1, a late helper for the two vehicle states (10 words).
// Round 10: 7 for the slope (one over the limit) and 5 for the edges. The helper pushBack at the north
// and south edges corrects the word there and changes one in the walking section, which the helper
// addVelocity corrects again. On the slope: real instances of the vector operators (size 3228), sums that
// take one or both sides by value or in the other order, addVelocity there too (X right, Y wrong), nine
// forms of the velocity and the push.
// Round 11: 1, a search over the locals of the push, the new velocity and the sum (no form fixes the word).
// Round 12: 6 searches (limit), best still 1 word: how the velocity is read, locals and helpers in the rest of
// the function, a Vector3 for the new velocity, the order of the push locals, transformation.M[14], and the
// negated conditions. -fno-unit-at-a-time changes nothing. With the new velocity as a Vector3 in the slope
// section this word is right, and the one at +0x17c (the scalar product of the first section) is wrong
// instead. The released names come from the last uses of transformation[14] (used in the first section), from
// operator[] and from the other temporaries in between, so the list must be shorter by about three names
// between the two sections.
// Sections: walking with the ground exact, slope 1 word, edges exact, height and fall exact,
// transformation exact.
#define VECTOR_DIFFERENCE_OUT_OF_LINE
#include "../../src/game/characters/CharacterInternal.h"

// The unary minus of the vector class. Retail expands it at one edge of the world
// and calls it at the other.
static inline Vector3 opposite(const Vector3 &vector)
{
    return Vector3(-vector.X, -vector.Y, -vector.Z);
}

// Box2D's own function; retail expands it in some places only.
inline void b2Body::SetLinearVelocity(const b2Vec2 &velocity)
{
    if (type == 0)
        return;
    if (velocity.x * velocity.x + velocity.y * velocity.y > 0.0f) {
        if (!(flags & 0x400)) {
            flags |= 0x400;
            sleepTime = 0.0f;
        }
    }
    linearVelocity = velocity;
}

// Box2D's GetLinearVelocity, which returns a copy here.
static inline b2Vec2 velocityOf(const b2Body *body)
{
    return body->linearVelocity;
}

// Names inferred. Each helper is used in one place only, which gives retail's operand order there.
static inline void addVelocity(Character *character, const b2Vec2 &velocity)
{
    b2Body *body = character->getBody();
    body->SetLinearVelocity(velocityOf(character->getBody()) + velocity);
}

static inline void pushBack(Character *character, Vector3 &direction, float distance)
{
    direction.normalize();
    b2Body *body = character->getBody();
    body->SetLinearVelocity(velocityOf(character->getBody()) + b2Vec2(direction.X * distance / 1000.0f, direction.Y * distance / 1000.0f));
}

void Character::updatePhysic(int elapsed)
{
    const bool isChangingVehicle = hasState(STATE_ENTERING_VEHICLE) || hasState(STATE_EXITING_VEHICLE);
    if (!isChangingVehicle && !enterVehicleInstantly && !isInAVehicle()) {
        unknown_87c = physicAttributes->GetHeight(GetPosition(), boxHeight(getBoundingBox()), 0, 0.0f);
        if (physicAttributes->isPushed) {
            Vector3 direction = physicAttributes->ground->push;
            const float pushX = direction.X;
            const float pushY = direction.Y;
            if (-direction.Z > physicAttributes->ground->normal.Z)
                direction = physicAttributes->ground->normal;
            const Vector3 velocity(velocityOf(getBody()).x, velocityOf(getBody()).y, 0.0f);
            direction.Z = 0.0f;
            direction.normalize();
            const float speed = velocity.dotProduct(direction);
            if (speed < 0.0f) {
                direction *= speed;
                const float x = velocity.X - direction.X;
                const float y = velocity.Y - direction.Y;
                getBody()->SetLinearVelocity(makeVec2(x, y));
            }
            addVelocity(this, b2Vec2(pushX, pushY));
            physicAttributes->isPushed = false;
        }
        const bool isSliding = unknown_6cc && physicAttributes->ground->normal.Z < 0.5f && !unknown_66a;
        if (isSliding) {
            Vector3 direction = physicAttributes->ground->normal;
            const float pushX = direction.X;
            const float pushY = direction.Y;
            const Vector3 velocity(velocityOf(getBody()).x, velocityOf(getBody()).y, 0.0f);
            direction.Z = 0.0f;
            direction.normalize();
            const float speed = velocity.dotProduct(direction);
            if (speed < 0.0f) {
                direction *= speed;
                const float x = velocity.X - direction.X;
                const float y = velocity.Y - direction.Y;
                getBody()->SetLinearVelocity(makeVec2(x, y));
            }
            b2Body *body = getBody();
            body->SetLinearVelocity(velocityOf(getBody()) + b2Vec2(pushX, pushY));
        }

        // Turn back at the edges of the world.
        const float outsideX = __builtin_fabsf(GetPosition().X) - 94000.0f;
        const float outsideY = __builtin_fabsf(GetPosition().Y) - 94000.0f;
        if (outsideX > 0.0f && __builtin_fabsf(GetPosition().X) - 98000.0 < 0.0) {
            Vector3 direction = opposite(GetPosition());
            direction.normalize();
            b2Body *body = getBody();
            body->SetLinearVelocity(velocityOf(getBody()) + b2Vec2(direction.X * outsideX / 1000.0f, direction.Y * outsideX / 1000.0f));
        } else if (outsideY > 0.0f && __builtin_fabsf(GetPosition().Y) - 98000.0 < 0.0) {
            Vector3 direction = -GetPosition();
            pushBack(this, direction, outsideY);
        }

        glitch::core::CMatrix4<float> transformation(sceneNode->getAbsoluteTransformation());
        if (unknown_6cc && !isHurdling && !isClimbing && !positionChanged) {
            const float seconds = elapsed / 1000.0f;
            if (unknown_778 != 1 && unknown_778 != 3 && unknown_778 != 4 && unknown_778 != 5)
                blastZVelocity += seconds * -1961.33f * animationPlayerSpeed;
            float rise = seconds * blastZVelocity;
            const float ground = isInWater() ? physicAttributes->groundHeight - 140.0f : unknown_87c;
            float top = transformation[14];
            const BoundingBox &box = getBoundingBox();
            top += (box.max - box.min).Z;
            top += rise;
            const float ceiling = physicAttributes->ground->ceiling;
            if (top > ceiling && blastZVelocity > 0.0f) {
                rise = 0.0f;
                blastZVelocity = 0.0f;
            }
            const float height = transformation[14] + rise;
            if (ground < height - 50.0f || (ground < height && (unknown_778 == 6 || unknown_778 == 1 || unknown_778 == 8))) {
                if (unknown_778 == 0 || unknown_778 == 8) {
                    if (isCurrentMainAnimation(105) || isCurrentMainAnimation(100) || isCurrentMainAnimation(146)
                        || isCurrentMainAnimation(212) || isCurrentMainAnimation(159)) {
                        unknown_778 = 1;
                    } else {
                        if (isFallenDown || unknown_77d || unknown_77e) {
                            isFallenDown = false;
                            unknown_77d = false;
                            unknown_77e = false;
                            resetAnimationToMonitor();
                        }
                        unknown_778 = 6;
                        unknown_66a = true;
                    }
                }
                if (isCurrentMainAnimation(7) || isCurrentMainAnimation(9))
                    unknown_778 = 6;
                if (unknown_778 == 6 || unknown_778 == 8) {
                    transformation[14] += rise;
                    unknown_6bc -= rise;
                }
            } else {
                if (unknown_87c < -140.0f) {
                    if (unknown_6bc > 0.0f || unknown_778 == 6 || unknown_778 == 1)
                        unknown_778 = 8;
                    transformation[14] = physicAttributes->groundHeight - 140.0f;
                } else {
                    transformation[14] = unknown_87c;
                    if (unknown_6bc > 0.0f || unknown_778 == 6 || unknown_778 == 1) {
                        unknown_778 = unknown_6bc >= 3000.0f ? 9 : unknown_6bc >= 400.0f ? 8 : 2;
                        if (unknown_778 == 8 && unknown_87c > physicAttributes->groundHeight - 140.0f)
                            applyDamage((int)((unknown_6bc - 400.0f) * 300.0f / 2600.0f), 4, 0, -1);
                    }
                }
                blastZVelocity = 0.0f;
                unknown_6bc = 0.0f;
                unknown_ab0[0] = false;
                unknown_66a = false;
            }
        }
        if (positionChanged)
            positionChanged = false;
        sceneNode->setAbsoluteTransformation(transformation);
        sceneNode->updateAbsolutePosition(false);
        b2Body *body = getBody();
        const float elevation = transformation[14] / 100.0f;
        const glitch::core::CMatrix4<float> &absolute = sceneNode->getAbsoluteTransformation();
        const Vector3 axis(absolute.M[8], absolute.M[9], absolute.M[10]);
        body->SetTransformZ(elevation, &axis.X);
    }
}
