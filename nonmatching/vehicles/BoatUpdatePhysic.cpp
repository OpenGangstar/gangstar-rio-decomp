// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-unit-at-a-time --param large-unit-insns=1882 --param inline-unit-growth=0
// Not matching: 7,440 bytes like retail, 1 of 1,860 words differs, with swapped operands. The two inlining limits in FLAGS are fitted to the
// set of calls that retail keeps out of line; only the matching bytes support them.
//
// Sections (offset in the function):
//   0x0000 lean and propeller             exact
//   0x03d0 hull ends, side friction       same shape, operands of one multiplication swapped (0x4d8)
//   0x0520 drag                           exact
//   0x05d8 contact normal                 exact
//   0x06f0 kept engine                    exact
//   0x0850 steep slope                    exact
//   0x0a50 border tests                   exact
//   0x0b88 wheel spin                     exact
//   0x0d2c tilted hull                    exact
//   0x0e60 wheel contacts                 exact
//   0x1120 jump, trail, lights            exact
//   0x1240 border push                    exact
//   0x13d0 steering                       exact
//   0x1654 drive, force and catch-up      exact
//   0x19b0 wall                           exact
//   0x1b80 cold blocks                    exact
// The swapped operands follow the SSA name numbers of GCC: the lower number comes first. In retail the drag has a lower
// number than its scale, and the push away from a slope a higher one. Tried without effect: the scale as a local, inline
// helpers for it (in one, setLength, the order is right until the jump threading pass renames the drag), the drag scaled
// inside the engine test (moves the block), 50 combinations of equal forms of the vector operators.
// Round 9, five attempts on the whole function: the explicit instance of operator-() below, as in HelicopterUpdatePhysic.cpp,
// gives the wheel contacts retail's registers; it needs the inlining limit at 1,840 (1,830 leaves a call, 1,850 expands one
// too many). Without effect: the drag scaled by operator*, by a local or with Set(), the push scaled in place, the
// normal as the left vector of the spin, the new height as a local.
// Round 10, six attempts (48, 32, 48, 48, 48 and 50 forms), 23 to 13 words: b2Vec2::operator*= takes its factor by value, and
// the two hull velocities are declared first and then assigned. Without effect: other forms of the drag, the push away
// from a slope, the wheel loop and the force at the wall.
// Round 11, three attempts (144 forms), still 13 words: b2Body::SetAwake(bool) now has its real body, from which GCC makes the
// clone for true that retail has at 0x51ce48; the fitted limit is 1,864 with it. Without effect or with more differences:
// GetLinearVelocity by reference, operators with one argument by value, other forms of the change of velocity, of the drag
// and of the push. Some of these swap single operands at other places, so the order follows small changes of the numbering.
// Round 12, six attempts (48, 39, 48, 48, 50 and 45 forms), 13 to 5 words. -fno-unit-at-a-time, as in the rest of retail, gives
// the change of velocity retail's registers. The velocity for the drag goes through a local of its own, which gives the
// scaled drag a higher number, and the motion at the wall is filled with set(). The five words have two causes:
// - 0x4d8, 0xa44, 0xa48 stayed in every form of the same size. At 0xa44 the scale needs a lower number than the sum: here
//   the early replacement of aggregates gives the sum a freed number (469 against 632 for the scale).
// - 0x1a58 and 0x1cc0 change with nearly every edit elsewhere (b2Dot with a vector by value, for instance).
// Round 13, three attempts (48, 48 and 36 forms), no gain: the vector operators that fill a local vector or use the
// constructor, in all combinations (the forms below are the only ones with five words), forms of the push, of the friction
// and of GetLinearVelocityFromWorldPoint. 0x4d8, 0xa44 and 0xa48 differ in every one.
// The fitted limit cannot be replaced by the other functions of Boat: together they have 5,460 units in GCC's estimate, and
// the limit for a file works only from 10,000. Without the limit GCC expands three more calls of b2Body::SetLinearVelocity
// and SetAngularVelocity (7,460 bytes). Retail's file holds at least the airplane, the boat and the cars, more than 14,000.
// Round 22, five attempts (45, 49, 49, 47 and 50 forms), no form kept. Where the numbers come from (-fdump-tree-all): forwprop1
// frees the names of negated conditions and of "&this->Vehicle", the conversion for a call of an inline Vehicle member.
// The early scalar replacement then reuses the freed numbers, the last freed first. It takes 107; here 23 of the 71 that
// forwprop1 frees are above 632, the number of the scale of the slope, and push gets 469 and 505. About ten more freed names
// after the slope put push above the scale.
// - The tail as inline members (jump, trail, rotation, wheel stops) and tests in WheelInfo: 0x4d8 and 0xa44 stay.
// - Inline getters of Vehicle from the slope to the end: a getter for physics corrects 0xa44 and 0xa48 and leaves 4 words
//   (0x4d8, one multiplication of the engine, one multiply-add of the steering and 0x1cc0). A getter for body corrects
//   0x4d8 instead (11 words). Both together correct both, but 16 words differ at other places. 97 further combinations
//   with getters for the speeds, the turning angle and side, the floating height, the velocity and the wheel count have
//   4 to 28 words.
// The form with 4 words is not used: a getter for only half of the function fits by chance and shows nothing about retail.
// 0x4d8 depends on a later pass: its operand is a name of the partial redundancy elimination (562 here, 1845 with the getter for
// body).
// Retail's symbols have no witness for such getters: LevelObject::getBody() const (0x38a780) and GameObject::getBody() const
// (0x4a40ac) are virtual overrides, and Vehicle has only getMass(), getMesh() and getSpeed().
// Round 17 of the worker for Car, six attempts (48, 39, 48, 48, 40 and 48 variants), still 5 words. The accessors isEngineKept(),
// getDriver() and hasDriver() are now in Boat, as in the draft of Car::UpdatePhysic; the class is inferred from the operand
// order only. With them the drag at the wall no longer needs a local of its own. 0x1cc0 is exact, 0x7c8 is not, and
// the multiply-add at the wall (0x1a5c) has the same swapped operands as the one in Car, so one cause may explain both.
// Constant hull velocities correct 0x4d8 but exchange three other pairs. 0xa44 and 0xa48 differ in every form of the right
// size. Getters for physics and body in the whole function, in all combinations with the three accessors, give 6 words or more.
// Round 18 of the worker for Car, six attempts (42, 32, 48, 49, 43 and 49 variants), 5 words to 1. 0xa44 and 0xa48 multiply the
// reciprocal of the number of steep wheels with the push. This last step as a member that is expanded late, with an
// early return, corrects 0x7c8, 0xa44, 0xa48 and 0x1a5c together. The limit fits from 1,874 to 1,890 with it. The components of
// the velocity are read first, as in Car, and the motion at the wall uses the constructor again. Left: 0x4d8, the
// dot product of the friction at one hull end. Without effect there: the order of the headings; worse: constant
// hull velocities, operator*= by reference, separately assigned impulses and headings.
// Round 19 of the worker for Car, six attempts (36, 24, 23, 32, 31 and 48 variants), still 1 word; no form kept. The operand
// at 0x4d8 is the name that the partial redundancy elimination gives to frontImpulse.y (495); the original needs one above the
// number of frontVelocity.y (1710), and for frontImpulse.x one below that of frontVelocity.x. The names come from a stack
// of freed ones. Forms of the dot product, at one end or both, do not change that. The direction at the border declared first
// and then assigned, with a local for the velocity in the speed limit, keeps 1 word and frees 1805 to 1809 near the needed
// place. With initialised hull velocities on top, 0x4d8 is exact, but x gets a high number too: 4 words (0x4f0,
// 0xc28, 0xfec and a branch). The stack is then off by about one or two names.
// Round 20 of the worker for Car, six attempts (24, 12, 9, 12, 18 and 46 variants), still 1 word. Constant hull velocities and
// the local for the velocity in the speed limit, both as in gangstar-mv-decomp, are now in the code: 1 word without any
// change at the border. Of the three changes of round 19 none is enough by itself: 0x4d8 takes the direction
// that is assigned after its declaration together with the constant hull velocities; the local in the speed limit does not
// matter for it, but it keeps 0xc28, 0xc34 and a branch right when the hull velocities are constant.
// The count: copyprop2 frees names in source order and PRE takes them from the end (825 500 675 1397 1400 1404 1405
// 535-538 550 551 1415 1793 1794 1796 1797 562 1038 ...). frontImpulse.y gets 500 and needs one above 1707, that is the double
// reads of SetLinearVelocity() in the grip block (1793 to 1797), so 10 to 13 more names have to be freed behind that block.
// wheels[i] in place of wheel in the two conditions of the ground height frees 8 and leaves 1 word. The normal of the
// slope read again in its test, on top of that, makes 0x4d8 exact and leaves 0xc28, 0xfec and the branch behind it. Without the
// two changes of the ground height that form has 4 words.
// Untried here: the locals that match Car::UpdatePhysic (away, current, back assigned after their declaration, motion
// before force, and the late member for the trails with its limit, all of them together).
#include "BoatUpdatePhysicState.h"

class JumpParentMarker {
public:
    static bool s_isInSlowMotion;
};

// The original file calls this operator elsewhere. The instance puts its assertion out of line, as in retail.
template glitch::scene::ISceneNode *boost::intrusive_ptr<glitch::scene::ISceneNode>::operator->() const;
template glitch::core::vector3d<float> glitch::core::vector3d<float>::operator-() const;

static inline float degToRad(float degrees) { return degrees * glitch::core::DEGTORAD; }

// Response curve of the player's steering input.
static inline float steeringCurve(float amount)
{
    if (amount == 0.0f)
        return 0.0f;
    if (amount == 1.0f)
        return 1.0f;
    return pow(amount, 1.618034f);
}

// Moves the boat for one physics step: side friction at both ends of the hull, the driving force, steering, and one
// contact point per wheel that follows the water or the ground.
void Boat::UpdatePhysic(float dt)
{
    leanStep = dt;
    if (!((wheels[0].previousHeight < 0.0f && wheels[3].previousHeight < 0.0f && wheels[1].previousHeight > 0.0f && wheels[2].previousHeight > 0.0f)
            || (wheels[1].previousHeight < 0.0f && wheels[2].previousHeight < 0.0f && wheels[0].previousHeight > 0.0f && wheels[3].previousHeight > 0.0f)
            || (wheels[0].previousHeight < 0.0f && wheels[2].previousHeight < 0.0f && wheels[3].previousHeight > 0.0f && wheels[1].previousHeight > 0.0f)
            || (wheels[1].previousHeight < 0.0f && wheels[3].previousHeight < 0.0f && wheels[2].previousHeight > 0.0f && wheels[0].previousHeight > 0.0f)
            || !(speed > 0.01f))
        || resetDistance > 0.0f) {
        resetDistance += dt * -1000.0f;
        if (resetDistance < 0.0f)
            resetDistance = 0.0f;
        for (int i = 0; i < wheelCount; ++i)
            sceneNode->getRelativeTransformation().transformVect(wheels[i].wheelPosition, wheels[i].position);
    }
    if (!getDriver()) {
        accelerationAmount = 0.0f;
        turnIntensity = 0.0f;
        brakeScale = 0.0f;
        unknown_514 = 0.0f;
    } else {
        _handleDriverLean();
    }
    if (propellerNode) {
     const int state = propellerState;
     if (state == 1 || state == 3) {
        const float ratio = getPropellerRatio();
        turnIntensity *= ratio;
        accelerationAmount *= ratio;
    }
 }

    // The player steers with both ends of the hull, the other drivers with the front only.
    b2Vec2 frontHeading;
    b2Vec2 rearHeading;
    if (getDriver() && !getDriver()->isCurrentPlayer()) {
        const float frontAngle = steeringAngle;
        frontHeading.Set(cosf(frontAngle), sinf(frontAngle));
        const float rearAngle = frontAngle * -0.0f;
        rearHeading.Set(cosf(rearAngle), sinf(rearAngle));
    } else {
        const float frontAngle = steeringAngle * 0.3f;
        frontHeading.Set(cosf(frontAngle), sinf(frontAngle));
        const float rearAngle = steeringAngle * -0.7f;
        rearHeading.Set(cosf(rearAngle), sinf(rearAngle));
    }
    b2Vec2 frontImpulse = b2Mul(body->R, frontHeading);
    b2Vec2 rearImpulse = b2Mul(body->R, rearHeading);
    const b2Vec2 frontVelocity = body->GetLinearVelocityFromWorldPoint(
        b2Vec2((wheels[0].wheelPosition.X + wheels[1].wheelPosition.X) * 0.5f / 100.0f,
               (wheels[0].wheelPosition.Y + wheels[1].wheelPosition.Y) * 0.5f / 100.0f));
    const b2Vec2 rearVelocity = body->GetLinearVelocityFromWorldPoint(
        b2Vec2((wheels[2].wheelPosition.X + wheels[3].wheelPosition.X) * 0.5f / 100.0f,
               (wheels[2].wheelPosition.Y + wheels[3].wheelPosition.Y) * 0.5f / 100.0f));
    if (getDriver() && !getDriver()->isCurrentPlayer()) {
        frontImpulse *= -b2Dot(frontImpulse, frontVelocity) * 1.5f * mass * 0.15f;
        rearImpulse *= -b2Dot(rearImpulse, rearVelocity) * 1.5f * mass * 0.15f;
    } else {
        frontImpulse *= -b2Dot(frontImpulse, frontVelocity) * 1.2f * mass * 0.15f;
        rearImpulse *= -b2Dot(rearImpulse, rearVelocity) * 1.2f * mass * 0.15f;
    }

    b2Vec2 drag;
    if (engineOn && speed > 0.5f) {
        const b2Vec2 current = body->GetLinearVelocityFromWorldPoint(
            b2Vec2((wheels[2].wheelPosition.X + wheels[3].wheelPosition.X) * 0.5f / 100.0f,
                   (wheels[2].wheelPosition.Y + wheels[3].wheelPosition.Y) * 0.5f / 100.0f));
        drag = current;
    } else {
        drag = b2Vec2(0.0f, 0.0f);
    }
    const float length = drag.Length();
    if (length != 0.0f)
        drag *= dragFactor / length;
    driveForce = -body->R.col2;
    driveForce *= 2.0f * brakeForce;

    glitch::core::vector3df normal = (physics->getMaterial(1).normal + physics->getMaterial(2).normal
        + physics->getMaterial(3).normal + physics->getMaterial(4).normal) / 4.0f;
    normal.normalize();
    const float weight = normal.dotProduct(glitch::core::vector3df(0.0f, 0.0f, mass * 9.8f));
    normal *= weight;

    if (!isEngineKept()) {
        if (!(flags & 0x20)) {
            glitch::core::vector3df center;
            center = wheels[2].wheelPosition + wheels[3].wheelPosition;
            center /= 2.0f;
            const float level = center.Z;
            const float water = physics->GetWaterHeight(center);
            const bool inWater = level < water && physics->ground->IsCurrentMaterialID(6);
            if (hasAWheelDown() || inWater) {
                const float healthRatio = (float)health / (float)maximumHealth;
                float maximum;
                if (healthRatio > 0.3f)
                    maximum = maxSpeed;
                else if (healthRatio < 0.15f)
                    maximum = maxSpeed * 0.15f * 2.0f;
                else
                    maximum = healthRatio * maxSpeed * 2.0f;
                if ((flags & 0x10000000) && Player::s_player->getVehicle()) {
                    maximum = (float)((double)maximum * ((double)turnIntensity * -0.7 + 1.0));
                    const glitch::core::vector3df difference = Player::s_player->getVehicle()->GetPosition() - GetPosition();
                    maximum += maximum * glitch::core::clamp(GetFront().dotProduct(difference) / 4500.0f, -1.0f, 1.0f) * 0.67f;
                }
                const b2Vec2 rearPoint((wheels[2].wheelPosition.X + wheels[3].wheelPosition.X) * 0.5f / 100.0f,
                    (wheels[2].wheelPosition.Y + wheels[3].wheelPosition.Y) * 0.5f / 100.0f);
                const b2Vec2 frontPoint((wheels[0].wheelPosition.X + wheels[1].wheelPosition.X) * 0.5f / 100.0f,
                    (wheels[0].wheelPosition.Y + wheels[1].wheelPosition.Y) * 0.5f / 100.0f);
                if (!physics->ground->IsCurrentMaterialID(6) && !inWater && !unknown_83c) {
                    // Aground: a weaker rudder, a strong drag and no engine force.
                    turnIntensity *= 0.75f;
                    drag = body->GetLinearVelocityFromWorldPoint(rearPoint);
                    const float length = drag.Length();
                    if (length > 0.0f)
                        drag *= dragFactor * 5.0f / length * 0.75f;
                    maximum = 0.0f;
                }
                {
                    if (physics && !physics->isBlocked()) {
                        if (getDriver() && getDriver()->catchUpTarget) {
                            const float target = getDriver()->updateCatchUp(catchUpSpeed);
                            if (target >= 0.0f)
                                setTargetSpeed(target, true);
                        }
                        const b2Vec2 current = body->GetLinearVelocity();
                        const float speedSQ = b2Dot(current, current);
                        const float limitSQ = getTargetSpeed() * getTargetSpeed();
                        if (speedSQ > limitSQ)
                            body->SetLinearVelocity(limitSQ / speedSQ * body->GetLinearVelocity());
                        else if (speedSQ != limitSQ) {
                            b2Vec2 force;
                            if (speed < maximum)
                                force = driveForce;
                            else
                                force.Set(0.0f, 0.0f);
                            body->ApplyForce(force - drag, rearPoint);
                        }
                        body->ApplyLinearImpulse(rearImpulse, rearPoint);
                        body->ApplyLinearImpulse(frontImpulse, frontPoint);
                    } else {
                        // Against a wall: only a force that leads away from it is applied.
                        glitch::core::vector3df wall = physics->ground->wallNormal;
                        if (-wall.Z > physics->ground->normal.Z)
                            wall = physics->ground->normal;
                        const glitch::core::vector3df force(driveForce.x, driveForce.y, 0.0f);
                        const glitch::core::vector3df motion(body->GetLinearVelocity().x, body->GetLinearVelocity().y, 0.0f);
                        wall.Z = 0.0f;
                        wall.normalize();
                        const float push = force.dotProduct(wall);
                        const float drift = motion.dotProduct(wall);
                        if (push < 0.0f || drift < 0.0f) {
                            body->SetLinearVelocity(b2Vec2(0.0f, 0.0f));
                            body->SetAngularVelocity(0.0f);
                            for (int i = 0; i < wheelCount; ++i)
                                wheels[i].spin = 0.0f;
                            velocity.set(0.0f, 0.0f, 0.0f);
                            previousVelocity.set(0.0f, 0.0f, 0.0f);
                        } else {
                            body->ApplyForce(b2Vec2(force.X, force.Y), rearPoint);
                        }
                        physics->blocked = false;
                    }
                }
            }
        }
    }

    if (isEngineKept()) {
        int contacts = 0;
        for (int i = 0; i < wheelCount; ++i) {
            if (wheels[i].skidding || wheels[i].groundHeight < 0.0f)
                ++contacts;
        }
        const float grip = contacts * 0.25f;
        const float linearFactor = b2Clamp(1.0f - dt * grip * 1.5f, 0.0f, 1.0f);
        const float angularFactor = b2Clamp(1.0f - dt * grip * 1.5f, 0.0f, 1.0f);
        body->SetLinearVelocity(linearFactor * body->GetLinearVelocity());
        body->SetAngularVelocity(body->GetAngularVelocity() * angularFactor);
        if (b2Dot(body->GetLinearVelocity(), body->GetLinearVelocity()) + body->GetAngularVelocity() < 0.001f) {
            Stop();
            unknown_fc = 0;
        }
    }

    // A steep slope pushes the boat away.
    b2Vec2 push(0.0f, 0.0f);
    int steepWheels = 0;
    for (int i = 0; i < wheelCount; ++i) {
        const float slope = physics->getMaterial(i + 1).normal.Z;
        if (slope < 0.766f && wheels[i].skidding && !physics->getMaterial(i + 1).IsCurrentMaterialID(7)
            && !physics->getMaterial(i + 1).IsCurrentMaterialID(0)) {
            const float amount = (0.766f - slope) / (0.766f - 0.342f);
            push.x += amount * physics->getMaterial(i + 1).normal.X;
            push.y += amount * physics->getMaterial(i + 1).normal.Y;
            ++steepWheels;
        }
    }
    pushFromSlope(push, steepWheels);

    // The border of the world pushes the boat back.
    const float overX = fabsf(GetPosition().X) - 94000.0f;
    const float y = GetPosition().Y;
    if (overX > 0.0f && fabsf(GetPosition().X) - 98000.0 < 0.0) {
        glitch::core::vector3df direction = -GetPosition();
        direction.normalize();
        body->SetLinearVelocity(b2Vec2(overX * direction.X / 1000.0f, overX * direction.Y / 1000.0f) + body->GetLinearVelocity());
    } else {
        const float overY = fabsf(y) - 94000.0f;
        if (overY > 0.0f && fabsf(GetPosition().Y) - 98000.0 < 0.0) {
            glitch::core::vector3df direction = -GetPosition();
            direction.normalize();
            body->SetLinearVelocity(b2Vec2(overY * direction.X / 1000.0f, overY * direction.Y / 1000.0f) + body->GetLinearVelocity());
        }
    }

    if (!isEngineKept()) {
        float angle = 0.0f;
        if (getDriver() && (getDriver()->isCurrentPlayer() || getDriver()->driveMode != 2)) {
            // The player's input follows a curve and loses effect with the speed.
            angle = steeringCurve(turnIntensity) * degToRad(turning) * (turnRight ? 1.0f : -1.0f)
                * (1.0f - speed / maxSpeed * steeringSpeedFactor) * steeringScale;
        } else if (getDriver()) {
            Character *driver = getDriver();
            glitch::core::vector3df target = driver->destination - GetPosition();
            target.Z = 0.0f;
            target.normalize();
            glitch::core::vector3df heading = GetFront();
            heading.Z = 0.0f;
            heading.normalize();
            glitch::core::vector3df side = GetRight();
            side.Z = 0.0f;
            turnRight = side.dotProduct(target) > 0.0f;
            angle = acos(glitch::core::clamp(heading.dotProduct(target), -1.0f, 1.0f));
            angle = glitch::core::clamp(angle, -(turning * glitch::core::DEGTORAD), turning * glitch::core::DEGTORAD);
            angle = (turnRight ? 1.0f : -1.0f) * angle;
        }
        steeringAngle = -angle;
    }

    // All three components are read first. That decides the operand order here.
    const float currentX = velocity.X;
    const float currentY = velocity.Y;
    const float currentZ = velocity.Z;
    glitch::core::vector3df delta;
    delta.X = currentX - previousVelocity.X;
    delta.Y = currentY - previousVelocity.Y;
    delta.Z = currentZ - previousVelocity.Z;
    float slope = 0.0f;
    for (int i = 0; i < wheelCount; ++i) {
        if (physics)
            slope = delta.dotProduct(-physics->getMaterial(i + 1).normal) * 100.0f * dt;
        const float acceleration = dt * -1961.33f + slope;
        const float height = wheels[i].wheelPosition.Z;
        const float water = physics->GetWaterHeight(wheels[i].wheelPosition);
        float lift;
        if (noLandingSound) {
            wheels[i].wheelPosition.Z = water + floatHeight;
            wheels[i].spin = 0.0f;
            lift = -acceleration;
        } else if (height < water) {
            lift = -acceleration * (height - water) / floatHeight;
            if (fabsf(wheels[i].spin) > 0.0f) {
                const float damping = dt * 600.0f;
                if (wheels[i].spin > 0.0f) {
                    wheels[i].spin -= damping;
                    if (wheels[i].spin > 750.0f)
                        wheels[i].spin = 750.0f;
                } else {
                    wheels[i].spin += damping;
                    if (wheels[i].spin < -750.0f)
                        wheels[i].spin = -750.0f;
                }
            }
        } else {
            lift = 0.0f;
        }
        wheels[i].spin += acceleration + lift;
    }
    if ((wheels[0].height < 0.0f && wheels[3].height < 0.0f && wheels[1].height > 0.0f && wheels[2].height > 0.0f)
        || (wheels[1].height < 0.0f && wheels[2].height < 0.0f && wheels[0].height > 0.0f && wheels[3].height > 0.0f)) {
        for (int i = 0; i < wheelCount; ++i)
            wheels[i].spin = 0.0f;
    }
    if (wheels[0].height < 0.0f && wheels[2].height < 0.0f && wheels[3].height > 0.0f && wheels[1].height > 0.0f)
        wheels[3].spin = wheels[1].spin = 0.0f;
    if (wheels[1].height < 0.0f && wheels[3].height < 0.0f && wheels[2].height > 0.0f && wheels[0].height > 0.0f)
        wheels[2].spin = wheels[0].spin = 0.0f;

    groundHeight = physics->GetHeight(GetPosition(), getBoundingBox().getExtent().Z, 0, 0.0f);
    float rise = 0.0f;
    for (int i = 0; i < wheelCount; ++i) {
        float extra;
        float low;
        switch (i) {
        case 0:
        case 1:
            extra = 100.0f;
            low = 0.0f;
            break;
        default:
            extra = 0.0f;
            low = springLengthUnderWheel;
            break;
        }
        WheelInfo &wheel = wheels[i];
        wheel.groundHeight = wheel.skidding && physics->getMaterial(i + 1).triangle != -1
            ? physics->GetHeight(wheel.wheelPosition, getBoundingBox().getExtent().Z, i + 1, 0.0f)
            : physics->GetHeightFrom(0, getBoundingBox().getExtent().Z, wheel.wheelPosition, i + 1);
        wheel.height = (wheel.groundHeight - wheel.wheelPosition.Z) * physics->getMaterial(i + 1).normal.Z;
        wheel.height = glitch::core::clamp(wheel.height, -low, extra + springLengthOverWheel);
        wheel.skidding = false;
        wheel.wheelPosition.Z += dt * wheel.spin;
        if (wheel.wheelPosition.Z < wheel.groundHeight) {
            wheel.wheelPosition.Z = wheel.groundHeight;
            if (physics)
                rise = (-physics->getMaterial(i + 1).normal).dotProduct(velocity) * 100.0f;
            wheel.spin = rise;
        } else {
            const float top = wheel.wheelPosition.Z + getBoundingBox().getExtent().Z;
            const float ceiling = physics->getMaterial(i + 1).ceiling;
            if (top > ceiling)
                wheel.wheelPosition.Z = ceiling - getBoundingBox().getExtent().Z;
        }
        if (wheel.wheelPosition.Z <= wheel.groundHeight + 1.0f)
            wheel.skidding = true;
        wheel.previousHeight = wheel.height;
    }

    if (isAirborne() && !isInWater()) {
        jumping = true;
    } else if (jumping) {
        jumping = false;
        if (hasDriver() && passengers[0] == Player::s_player && !JumpParentMarker::s_isInSlowMotion)
            Player::s_player->jumpFinished();
    }
    if (!shouldLeaveWheelTrail()) {
        for (int i = 0; i < wheelCount; ++i) {
            if (wheels[i].trail)
                wheels[i].trail->restart = true;
        }
    }
    HandleLights(dt);
    if (accelerationAmount == 0.0f && brakeScale == 0.0f && turnIntensity == 0.0f)
        body->SetAngularVelocity(_accelerateVelocity(body->GetAngularVelocity(), 0.0f, 0.2f, dt));
    noLandingSound = false;
}
