// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector --param large-unit-insns=2254 --param inline-unit-growth=0
// Not matching: 9,084 of 9,084 bytes, 2,187 of 2,190 instructions equal. Size, frame, calls and registers equal retail.
// Open difference: the two blocks at +0x180c (the force starts a drift) and +0x1824 (the drift ends) have changed places.
// Both have the edge frequency 96, so the heap of GCC's block ordering decides between them.
// Round 24 found:
// - updateBraking() as a member that is expanded late (limit 2254 for 2238) puts the two blocks for SetAwake(true) in
//   the damping code (+0x1b44, +0x1b50) in order. Their contents are equal, so round 23 had missed that they were exchanged.
// - The replay of the heap (build/shared/blockheap.py) then gives retail's whole order if the test against slideLimit
//   (+0x15f8) has a frequency of 97 to 124 in place of 96, while the edge into +0x180c stays at 96. No other single
//   frequency, no added block and none of the tried pairs of frequencies of other cold blocks does it.
// - (!drifting && measure > skidLimit) || (!drifting && measure > slideLimit && (flags & 2)) gives that test 143, because GCC
//   estimates the second !drifting before it removes it. It corrects the SetAwake(true) blocks without the late member,
//   but the block at +0x180c gets 95. The second test of the drift would need about 39 percent in place of 50.
// Attempts in round 24: six, 148 variants with the trials of the inlining limit.
// - pushFromSlope() late, as in Car and Boat: other blocks change places (2,121 instructions equal at best).
// - restartAllTrails() and the stop at rest late: the stop gives +0x180c and +0x1824 in retail's order, but its own block
//   gets 175 in place of 130 (39 percent, from the early return together with the call) and moves.
// - six forms of that stop: isResting() keeps 130, but then the order of the two blocks stays wrong.
// - other parts late, alone or with updateBraking(): start of the drift, slow drift, drift timer, wheel trails, wall, weak
//   steering, springs, end of a jump. None is better.
// - countDown() for two of the timers: the same code, or other registers.
// - the two thresholds as separate conditions, as statements, or in a helper with returns (early or late).
// Round 23 found:
// - The condition for the rear wheel's smoke as an inline member raises the edge to the second test from 124 to 142. That
//   puts the block at +0x1768 in its place, and the two assertion blocks follow.
// - The product at +0x0950 needs both parts of the velocity below linearFactor in GCC's numbering, which takes the names
//   of local structures from a stack. The named steps `pushed`, `back` and `current` at the border of the world and the
//   scaling of `push` in a statement of its own shift that stack by 11 to 13 places. Each alone is not enough.
// Attempts in round 23 for the order of the blocks: six. The member as it is, delayed by `used` (worse) or for one part of
//   the condition; eleven forms of its body (the same code, or the block of getHandbrake() leaves its place); further
//   members for the other three smoke conditions, ten forms (no gain); forms of the drift conditions, eleven (`slideLimit`
//   first gives retail's order, but exchanges the limits and the two amounts); thirteen single conditions of the same
//   section; fourteen forms of the block that ends the drift. None of the others changes the order of the two blocks.
// Attempts in round 23 for +0x0950: six, 72 variants (the damping, the border, the slope, scalars for the push).
// Round 22 found, by comparison with CarUpdatePhysic.cpp and BoatUpdatePhysic.cpp:
// - `steepWheels > 0` gives the block for SetAwake(true) of the slope 84, before the two of the damping code with 80. The
//   range from 43 to 46 that older notes gave for those two was wrong.
// - `else if (getDriver())` with a second read gives the block that clears the steering angle 34 instead of 68, because
//   the test then guards no call directly.
// - The plain conditions for wheelie and stoppie, the named test for the burnout's drag, the drag in Boat's form, and
//   getHandbrake() > 0 from the sibling project put the other blocks in order; the wall has Car's form.
// Attempts in round 22 for +0x1770..+0x1900: five, 56 variants. Without getHandbrake() the block has 128, but the test of
//   controlMode stays in line. No gain from: the smoke as a member or static function with early returns (as a `used`
//   member it stays a call), a test of the controller in both conditions, getHandbrake() in the second condition or
//   compared with 1, a named test for the wheel, `&&` for the driver tests. A hint on `if (rear)` moves too much.
// Attempts in round 22 for +0x0950: two, 21 variants of the velocity accessor, the locals and the damping. Those that turn this
//   product turn one at the wall (+0x21d0) instead.
// Older attempts; they started from a source that differed in all the points above:
// Attempts in round 9: driver test 12 forms, getDriver() 6 (no effect), damping 3, handbrake test 3 (worse), wheelie and
// stoppie 15 (each gets one of the two branches right, never both), length of the drag 7 (no effect), wall 6.
// Attempts in round 10: steering angle section (+0x1db0..+0x1f40) one search of nine forms: the order of the three cases
// and one or several calls of getDriver(). None is closer than this one; one form gives the same code.
// Attempts in round 11, by section:
// - +0x1770..+0x1900, two: ten forms of the condition for the rear wheel's smoke (operand order, nested groups, ?:, a
//   named value) and a predicate member for the drift mode, twelve forms. The test of controlMode has frequency 15 here;
//   its place behind the front wheel's blocks in retail needs 8 or less. No form moves it, the named forms are worse.
// - +0x1a90..+0x1c20, four: SetAwake(bool) as a wrapper of WakeUp(), seven forms; SetAwake(bool) with its real body, which
//   gives the unnamed function of retail (kept); the limit fitted again, 16 values; without the `used` attributes, 20
//   forms. The blocks keep 80, 61 percent for the type test times 29 for the call. 45 would need a second predictor of
//   about 33 percent at the test of the velocity; its source form is not found.
// - +0x12c0..+0x1450, one: nine forms of the length of the drag. Seven give the same code, two are worse.
// Attempts in round 12, +0x1770..+0x1900, two, no gain: a getter for controlMode, plain or `used`, at one to four places
//   (six forms; the block keeps frequency 15 in the forms examined); nine forms of the weight of the flag test. With
//   __builtin_expect on the first flag test for the rear wheel, for diagnosis only, the test of controlMode leaves the line
//   and ends with the two branches of retail (bne, b +0x1704), but stands at +0x2368 instead of +0x20f4. So the weight of
//   `flags & 2` is the cause, and it has to be lower than 50 percent but higher than with a hint.
// Attempts in round 13, the same section, three, no gain: a named bool for the flag or for both tests, three forms (the
//   test of controlMode stays in line or merges with others); a member with early returns for both tests, eight forms.
//   As a delayed member its block gets frequency 18 instead of 30, so the test of controlMode would come near the 8 that
//   retail needs, but at the limit of 2230 the member stays a call. Limits from 2235 to 2270, three forms, never expand it
//   and change other code. A `continue` does not apply, because this code stands in no loop.
// Attempts in round 19, no gain; the code is unchanged. The velocity accessor by value that decided CarUpdatePhysic.cpp is
//   already used here. Three attempts shared by +0x1770..+0x1900 and +0x1a90..+0x1c20 (44, 22 and 32 variants):
// - A test that GCC sees as an equality with the mask, (value & mask) == mask in a helper, gives 28 percent instead of
//   50. For the damping code the two SetAwake(true) blocks then get 45 and 46, which is inside retail's 43 to 46, and the
//   section has 97 instead of 94 instructions equal. But the test no longer merges with the earlier one of the same flag, and
//   +0x07d0..+0x0af0 and +0x12c0..+0x15e0 get worse (1,973 instead of 2,080 instructions equal in all).
// - For the first flag test of the rear wheel it gives the test of controlMode 9 instead of 15. The test leaves the line with
//   retail's four instructions, but stands behind the code for the wall (frequency 11), which it precedes in retail. So
//   its frequency has to lie between that of the wall and 15, not at 8 or less as noted above.
// - A helper for both tests, six forms (early returns, ?:, &&) at four sets of places: 2,079 instructions equal at best.
// Round 20, whole function, two attempts, for diagnosis only: does retail have a lower scale of all frequencies, from a loop that
//   vanished? No. The SetAwake(true) blocks need 0.54 to 0.58 of the value here and the test of controlMode 0.73 to 1, so no
//   single factor explains both, and a common factor does not change which of two blocks is the more frequent one.
//   Scratch copies with a small loop, alone or nested in the first loop over the wheels (12 forms, entry 330 instead of 900
//   in the one without other changes), have at most 1,804 instructions equal instead of 2,080. Loops under a condition
//   (20 forms) give 1,757 to 1,944, or the same code where they do not change the scale. The limit for hot blocks
//   (hot-bb-frequency-fraction from 50 to 10,000) changes nothing from 1,250 on, and lower values are worse.
// The inlining limit is fitted to the point where the original stops expanding b2Body functions.
// Sections of the retail function (branch targets and constant pool offsets ignored):
//   +0x0000..+0x0190  exact
//   +0x0190..+0x0320  exact
//   +0x0320..+0x04b0  exact
//   +0x04b0..+0x0640  exact
//   +0x0640..+0x07d0  exact
//   +0x07d0..+0x0960  exact
//   +0x0960..+0x0af0  exact
//   +0x0af0..+0x0c80  exact
//   +0x0c80..+0x0e10  exact
//   +0x0e10..+0x0fa0  exact
//   +0x0fa0..+0x1130  exact
//   +0x1130..+0x12c0  exact
//   +0x12c0..+0x1450  exact
//   +0x1450..+0x15e0  exact
//   +0x15e0..+0x1770  exact
//   +0x1770..+0x1900  different (4 of 96 instructions)
//   +0x1900..+0x1a90  exact
//   +0x1a90..+0x1c20  exact
//   +0x1c20..+0x1db0  exact
//   +0x1db0..+0x1f40  exact
//   +0x1f40..+0x20d0  exact
//   +0x20d0..+0x2260  exact
//   +0x2260..+0x237c  exact
#include "MotoUpdatePhysicState.h"

class JumpParentMarker {
public:
    static bool s_isInSlowMotion;
};

class StringManager {
public:
    const char *getString(int id) const;
};

class Application {
public:
    static Application *s_application;

    unsigned char unknown_00000[97000];
    StringManager *stringManager;
};

class InGameTextLayout {
public:
    void setReputationGainTextLong(const char *text);
};

class MenuMgr {
public:
    static MenuMgr *getInstance();

    int unknown_00;
    InGameTextLayout *textLayout;
};

class AchievementManager {
public:
    static AchievementManager *getInstance()
    {
        static AchievementManager s_achievementManager;
        return &s_achievementManager;
    }
    void recordWheelie(int distance);
    void recordStoppie(int distance);

private:
    unsigned char unknown_00[64];
};

// The original file calls this operator elsewhere. The instance puts its assertion out of line, as in retail.
template glitch::scene::ISceneNode *boost::intrusive_ptr<glitch::scene::ISceneNode>::operator->() const;
template glitch::scene::ISceneNodeAnimator *boost::intrusive_ptr<glitch::scene::ISceneNodeAnimator>::operator->() const;
template glitch::core::vector3d<float> glitch::core::vector3d<float>::operator-() const;

static float s_frontRearRatioTimer;
static float s_driftFinishedTimer;

template<class T> static inline T max_(const T &a, const T &b) { return a < b ? b : a; }

static inline float degToRad(float degrees) { return degrees * glitch::core::DEGTORAD; }

static inline float interpolate(float from, float to, float ratio) // the name is inferred
{
    return from * (1.0f - ratio) + to * ratio;
}

// Clamps to the range of the springs. The name is inferred.
static inline float clampSpring(float value, float low, float high)
{
    return glitch::core::clamp(value, low, high);
}

// Response curve of the player's steering input.
static inline float steeringCurve(float amount)
{
    if (amount == 0.0f)
        return 0.0f;
    if (amount == 1.0f)
        return 1.0f;
    return pow(amount, 1.618034f);
}

// Moves the bike for one physics step, as Car::UpdatePhysic does for four wheels.
void Moto::UpdatePhysic(float dt)
{
    timeStep = dt;
    Character *const player = getDriver();
    if (player && player->isCurrentPlayer()) {
        updateBraking(dt);
    }
    const unsigned int ownMass = this->mass;
    float turning = this->turning;
    float mass;
    if (!UseTweakerOverrides()) {
        mass = ownMass;
    } else {
        mass = g_massMoto;
        turning = g_turningMoto;
    }
    resetDistance += dt * -1000.0f;
    if (resetDistance < 0.0f)
        resetDistance = 0.0f;
    for (int i = 0; i < wheelCount; ++i)
        sceneNode->getRelativeTransformation().transformVect(wheels[i].wheelPosition, wheels[i].position);
    if (!getDriver()) {
        accelerationAmount = 0.0f;
        turnIntensity = 0.0f;
        brakeScale = 0.0f;
        unknown_514 = 0.0f;
    } else {
        _handleDriverLean();
    }
    _handleBurnoutTrigger(wheels[1].skidding,
        b2Vec2(wheels[0].node->getAbsolutePosition().X / 100.0f, wheels[0].node->getAbsolutePosition().Y / 100.0f));

    b2Vec2 drag;
    const b2Vec2 heading(cosf(steeringAngle), sinf(steeringAngle));
    b2Vec2 frontImpulse = b2Mul(body->R, heading);
    b2Vec2 rearImpulse = body->R.col1;
    const b2Vec2 frontVelocity = body->GetLinearVelocityFromWorldPoint(
        b2Vec2(wheels[0].wheelPosition.X / 100.0f, wheels[0].wheelPosition.Y / 100.0f));
    const b2Vec2 rearVelocity = body->GetLinearVelocityFromWorldPoint(
        b2Vec2(wheels[1].wheelPosition.X / 100.0f, wheels[1].wheelPosition.Y / 100.0f));
    Character *const rider = getDriver();
    if (rider && !rider->isCurrentPlayer()) {
        frontImpulse *= -b2Dot(frontImpulse, frontVelocity) * 0.1f * this->mass;
        rearImpulse *= -b2Dot(rearImpulse, rearVelocity) * 0.15f * this->mass;
    } else {
        frontImpulse *= -b2Dot(frontImpulse, frontVelocity) * 0.1f * mass;
        rearImpulse *= -b2Dot(rearImpulse, rearVelocity) * 0.1f * mass * 7.0f;
    }

    if (getDriver())
    if (getDriver()->isCurrentPlayer()) {
        // The rear wheel loses grip while the player brakes and gets it back over the return time.
        const float returnTime = frontRearRatioReturnTime;
        if ((flags & 2) && getVelDirec() != 3)
            s_frontRearRatioTimer = returnTime;
        float breaking = 0.0f;
        if (s_frontRearRatioTimer > 0.0f) {
            breaking = s_frontRearRatioTimer / returnTime;
            s_frontRearRatioTimer -= dt;
            if (s_frontRearRatioTimer < 0.0f)
                s_frontRearRatioTimer = 0.0f;
        }
        const float ratio = frontRearRatio;
        const float ratioBreaking = frontRearRatioBreaking;
        const float grip = 1.0f - breaking;
        const float rearGrip = g_overrideMotoSpecs
            ? breaking * g_frontRearRatioBreakingMoto + grip * g_frontRearRatioMoto
            : ratioBreaking * breaking + grip * ratio;

        // The bike drifts when the side force of the rear wheel exceeds the threshold.
        const float skidLimit = GetTireGrip() * 20000.0f;
        const float slideLimit = GetTireGrip() * 5000.0f;
        const float stopLimit = GetTireGrip() * 20000.0f;
        const float inverse = 250.0f / mass;
        const float energy = inverse * b2Dot(rearImpulse, rearImpulse);
        const float measure = inverse * energy;
        const float previousDrift = driftAmount;
        const bool drifting = driftAmount > 0.0f;
        if (drifting) {
            driftAmount += dt * 0.5f;
            if (driftAmount > 1.0f)
                driftAmount = 1.0f;
            const float friction = mass * 0.24 / 250.0;
            frontImpulse *= 1.0f - driftAmount + friction * driftAmount;
            rearImpulse *= rearGrip * friction * driftAmount + (1.0f - driftAmount);
            if (measure < stopLimit)
                driftAmount = 0.0f;
        }
        if (!drifting && (measure > skidLimit || (measure > slideLimit && (flags & 2))))
            driftAmount = flags & 2 ? 1.0f : 0.5f;
        if (speed < minDriftSpeed)
            driftAmount = 0.0f;
        if (isAirborne())
            driftAmount = 0.0f;
        if (driftAmount <= 0.6f) {
            if (previousDrift > 0.6f) {
                s_driftFinishedTimer = 0.5f;
            } else if (s_driftFinishedTimer > 0.0f) {
                s_driftFinishedTimer -= dt;
                if (s_driftFinishedTimer < 0.0f)
                    Player::s_player->driftFinished();
            }
        }
        // Each smoke node plays its animation while its wheel skids on the ground.
        glitch::scene::ITimelineController *front = wheels[0].smokeNode->getAnimators()->animator->getTimelineCtrl().px;
        if (front && !burningOut) {
            if (!wheels[0].touching && wheels[0].skidding && speed >= skidSpeed
                && ((driftAmount != 0.0f && previousDrift == 0.0f) || ((flags & 2) && controlMode == 1))) {
                wheels[0].smokeNode->setVisible(true);
                front->setCurrentTime((front->startTime + front->endTime) * 0.5f);
                front->setSpeed(1.0f);
                wheels[0].touching = true;
            } else if ((driftAmount == 0.0f && !((flags & 2) && controlMode == 1)) || speed < skidSpeed) {
                front->setCurrentTime(front->startTime);
                front->setSpeed(0.0f);
                wheels[0].touching = false;
            }
        }
        glitch::scene::ITimelineController *rear = wheels[1].smokeNode->getAnimators()->animator->getTimelineCtrl().px;
        if (rear) {
            if (!wheels[1].touching && wheels[1].skidding
                && isRearWheelSmoking(previousDrift)) {
                wheels[1].smokeNode->setVisible(true);
                rear->setCurrentTime((rear->startTime + rear->endTime) * 0.5f);
                rear->setSpeed(1.0f);
                wheels[1].touching = true;
            } else if ((driftAmount == 0.0f && !burningOut && !((flags & 2) && controlMode == 1))
                || (speed < skidSpeed && !burningOut)) {
                rear->setCurrentTime(rear->startTime);
                rear->setSpeed(0.0f);
                wheels[1].touching = false;
            }
        }
    }

    if (engineOn && speed > 0.5f) {
        const b2Vec2 current = body->GetLinearVelocityFromWorldPoint(
            b2Vec2(wheels[1].wheelPosition.X / 100.0f, wheels[1].wheelPosition.Y / 100.0f));
        drag = current;
    } else {
        drag = b2Vec2(0.0f, 0.0f);
    }
    const float length = drag.Length();
    if (length != 0.0f)
        drag *= dragFactor / length;
    b2Vec2 driveForce = -body->R.col2;
    driveForce *= 2.0f * brakeForce;

    glitch::core::vector3df normal = (physics->getMaterial(1).normal + physics->getMaterial(2).normal) / 2.0f;
    normal.normalize();
    normal *= normal.dotProduct(glitch::core::vector3df(0.0f, 0.0f, mass * 9.8f));

    if (!isEngineKept()) {
        if (!(flags & 0x20)) {
            if (hasAWheelDown()) {
                const float healthRatio = (float)health / (float)maximumHealth;
                float maximum;
                if (velocity.dotProduct(GetFront()) < 0.0f && !riderAccelerating) {
                    maximum = reverseSpeed;
                } else {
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
                }
                b2Vec2 slowing;
                const b2Vec2 rearPoint(wheels[1].wheelPosition.X / 100.0f, wheels[1].wheelPosition.Y / 100.0f);
                const b2Vec2 frontPoint(wheels[0].wheelPosition.X / 100.0f, wheels[0].wheelPosition.Y / 100.0f);
                floating = false;
                if (physics->ground->IsCurrentMaterialID(6)) {
                    const float depth = GetPosition().Z;
                    if (depth < 0.0f) {
                        // The deeper the bike sinks, the stronger the drag and the weaker the engine.
                        float ratio;
                        if (depth < -150.0f) {
                            floating = true;
                            ratio = 1.0f;
                        } else {
                            ratio = depth / -150.0f;
                        }
                        slowing = body->GetLinearVelocityFromWorldPoint(rearPoint);
                        const float length = slowing.Length();
                        if (length > 0.0f)
                            slowing *= ratio * dragFactor * 5.0f / length;
                        drag = slowing;
                        maximum *= 1.0f - ratio;
                    }
                }
                if (burningOut) {
                    // The burnout pushes the rear wheel sideways around the pinned front wheel.
                    glitch::core::vector2df direction(body->R.col2.x, body->R.col2.y);
                    direction.rotateBy((turnRight ? -90.0f : 90.0f) * turnIntensity, glitch::core::vector2df(0.0f, 0.0f));
                    const b2Vec2 side(direction.X, direction.Y);
                    const bool rolling = engineOn && speed > 0.5f;
                    if (rolling) {
                        slowing = body->GetLinearVelocityFromWorldPoint(
                            b2Vec2(wheels[1].wheelPosition.X / 100.0f, wheels[1].wheelPosition.Y / 100.0f));
                        const float length = slowing.Length();
                        if (length != 0.0f)
                            slowing *= 1000.0f / length;
                    } else {
                        slowing = b2Vec2(0.0f, 0.0f);
                    }
                    body->ApplyForce(dt * 5000.0f * side - slowing, rearPoint);
                    driftAmount = 1.0f;
                } else if (physics && !physics->isBlocked()) {
                    if (getDriver() && getDriver()->catchUpTarget) {
                        const float target = getDriver()->updateCatchUp(catchUpSpeed);
                        if (target >= 0.0f)
                            setTargetSpeed(target, true);
                    }
                    const float speedSQ = b2Dot(body->GetLinearVelocity(), body->GetLinearVelocity());
                    const float limitSQ = getTargetSpeed() * getTargetSpeed();
                    if (speedSQ > limitSQ)
                        body->SetLinearVelocity(limitSQ / speedSQ * body->GetLinearVelocity());
                    else if (speedSQ != limitSQ) {
                        b2Vec2 force;
                        if (speed < maximum)
                            force = driveForce;
                        else
                            force = b2Vec2(0.0f, 0.0f);
                        body->ApplyForce(force - drag, rearPoint);
                    }
                    body->ApplyLinearImpulse(rearImpulse, rearPoint);
                    body->ApplyLinearImpulse(frontImpulse, frontPoint);
                } else {
                    // Against a wall: only a force that leads away from it is applied.
                    glitch::core::vector3df wall = physics->ground->wallNormal;
                    if (-wall.Z > physics->ground->normal.Z)
                        wall = physics->ground->normal;
                    const glitch::core::vector3df motion(body->GetLinearVelocity().x, body->GetLinearVelocity().y, 0.0f);
                    const glitch::core::vector3df force(driveForce.x, driveForce.y, 0.0f);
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

    if (isEngineKept()) {
        int contacts = 0;
        for (int i = 0; i < wheelCount; ++i) {
            if (wheels[i].skidding || wheels[i].groundHeight < 0.0f)
                ++contacts;
        }
        const float grip = contacts * 0.25f;
        const float linearFactor = b2Clamp(1.0f - dt * grip * 1.5f, 0.0f, 1.0f);
        const float angularFactor = b2Clamp(1.0f - dt * grip * 1.5f, 0.0f, 1.0f);
        const b2Vec2 current = body->GetLinearVelocity();
        body->SetLinearVelocity(linearFactor * current);
        body->SetAngularVelocity(body->GetAngularVelocity() * angularFactor);
        if (b2Dot(body->GetLinearVelocity(), body->GetLinearVelocity()) + body->GetAngularVelocity() < 0.001f) {
            Stop();
            unknown_fc = 0;
        }
    }

    // A steep slope pushes the bike away.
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
    if (steepWheels > 0) {
        push = 1.0f / steepWheels * push;
        const b2Vec2 current = body->GetLinearVelocity();
        body->SetLinearVelocity(current + push);
    }

    // The border of the world pushes the bike back.
    const float overX = fabsf(GetPosition().X) - 94000.0f;
    const float y = GetPosition().Y;
    if (overX > 0.0f && fabsf(GetPosition().X) - 98000.0 < 0.0) {
        glitch::core::vector3df direction = -GetPosition();
        direction.normalize();
        const glitch::core::vector3df pushed = direction * overX;
        const glitch::core::vector3df back(pushed.X / 1000.0f, pushed.Y / 1000.0f, 0.0f);
        const b2Vec2 current = body->GetLinearVelocity();
        body->SetLinearVelocity(b2Vec2(back.X, back.Y) + current);
    } else {
        const float overY = fabsf(y) - 94000.0f;
        if (overY > 0.0f && fabsf(GetPosition().Y) - 98000.0 < 0.0) {
            glitch::core::vector3df direction = -GetPosition();
            direction.normalize();
            const glitch::core::vector3df pushed = direction * overY;
            const glitch::core::vector3df back(pushed.X / 1000.0f, pushed.Y / 1000.0f, 0.0f);
            const b2Vec2 current = body->GetLinearVelocity();
            body->SetLinearVelocity(b2Vec2(back.X, back.Y) + current);
        }
    }

    if (!isEngineKept()) {
        // A wheelie weakens the steering.
        if (getDriver())
            if (wheelieAmount > 0.0f)
                turnIntensity *= glitch::core::clamp(wheelieSteering + 1.0f - wheelieAmount, 0.0f, 1.0f);
        turnAmount = turnIntensity;
        const float limit = turning * glitch::core::DEGTORAD;
        float angle = limit * turnAmount * (turnRight ? 1.0f : -1.0f);
        if (getDriver() && (getDriver()->isCurrentPlayer() || getDriver()->driveMode != 2)) {
            turnAmount = steeringCurve(turnIntensity);
            angle *= (1.0f - speed / maxSpeed * steeringSpeedFactor) * steeringScale;
        } else if (getDriver()) {
            Character *driver = getDriver();
            glitch::core::vector3df target = driver->destination - GetPosition();
            target.Z = 0.0f;
            target.normalize();
            glitch::core::vector3df heading = GetFront();
            heading.Z = 0.0f;
            heading.normalize();
            const float turn = acos(glitch::core::clamp(heading.dotProduct(target), -1.0f, 1.0f));
            angle = glitch::core::clamp(turn, -(turning * glitch::core::DEGTORAD), limit);
            angle = (turnRight ? 1.0f : -1.0f) * angle;
        } else {
            angle = 0.0f;
        }
        steeringAngle = -angle;
    }

    groundHeight = physics->GetHeight(GetPosition(), getBoundingBox().getExtent().Z, 0, 0.0f);
    _handleWheelie(glitch::core::vector2df(wheels[0].wheelPosition.X - wheels[1].wheelPosition.X,
        wheels[0].wheelPosition.Y - wheels[1].wheelPosition.Y),
        wheels[0].wheelPosition - wheels[1].wheelPosition);
    for (int i = 0; i < wheelCount; ++i) {
        WheelInfo &wheel = wheels[i];
        wheel.spin += dt * -1961.33f + 0.0f;
        if (i == 1)
            wheel.spin -= dt * wheelieForce * wheelieRearRatio;
        else
            wheel.spin += dt * wheelieForce;
        wheel.groundHeight = physics->GetHeight(wheel.wheelPosition, getBoundingBox().getExtent().Z, i + 1, 0.0f);
        wheel.height = (wheel.groundHeight - wheel.wheelPosition.Z) * physics->getMaterial(i + 1).normal.Z;
        wheel.height = clampSpring(wheel.height, -GetSpringLengthUnderWheel(), GetSpringLengthOverWheel());
        wheel.wheelPosition.Z += dt * wheel.spin;
        if (wheel.skidding && wheel.spin < 0.0f)
            wheel.spin = (-physics->getMaterial(i + 1).normal).dotProduct(velocity) * 100.0f;
        float offset = 0.0f;
        if (unknown_368 && wheel.unknown_48)
            offset = wheel.unknown_4c;
        if (wheel.wheelPosition.Z <= wheel.groundHeight + 1.0f + offset) {
            wheel.wheelPosition.Z = wheel.groundHeight + offset;
            wheel.skidding = true;
        } else {
            const float top = wheel.wheelPosition.Z + getBoundingBox().getExtent().Z;
            const float ceiling = physics->getMaterial(i + 1).ceiling;
            if (top > ceiling) {
                wheel.wheelPosition.Z = ceiling - getBoundingBox().getExtent().Z;
                wheel.spin = 0.0f;
                wheel.skidding = false;
            } else {
                wheel.skidding = false;
            }
        }
        float stiffness;
        float damping;
        if (g_overrideMotoSpecs) {
            stiffness = g_springStiffness * 1000.0f;
            damping = g_springDamping;
        } else {
            stiffness = springStiffness * 1000.0f;
            damping = springDamping;
        }
        const float acceleration = -stiffness * wheel.suspension / wheel.load + -damping * wheel.springVelocity - 9.8f;
        wheel.springVelocity += dt * acceleration;
        wheel.suspension += dt * wheel.springVelocity;
        wheel.suspension -= wheel.height - wheel.previousHeight;
        wheel.suspension = clampSpring(wheel.suspension, -GetSpringLengthUnderWheel(), GetSpringLengthOverWheel());
        wheel.previousHeight = wheel.height;
    }

    if (isAirborne()) {
        jumping = true;
    } else if (jumping) {
        jumping = false;
        if (hasDriver() && passengers[0] == Player::s_player && !JumpParentMarker::s_isInSlowMotion)
            Player::s_player->jumpFinished();
    }
    HandleLights(dt);
    if (!shouldLeaveWheelTrail()) {
        for (int i = 0; i < wheelCount; ++i) {
            if (wheels[i].trail)
                wheels[i].trail->restart = true;
        }
    }

    // Wheelies and stoppies of the player give reputation.
    if (hasDriver() && passengers[0] == Player::s_player) {
        if (wheels[1].skidding && !wheels[0].skidding) {
            wheelieDistance += getVelocity().getLength() * dt;
        } else if (wheels[1].skidding || wheels[0].skidding) {
            if (wheelieDistance > 10.0f) {
                const int distance = static_cast<int>(wheelieDistance);
                const int gain = static_cast<int>(distance * 3 / 10.0f);
                Player *player = Player::s_player;
                player->setReputation(player->getReputation() + gain);
                char text[256];
                sprintf(text, Application::s_application->stringManager->getString(12825), distance, gain);
                if (MenuMgr::getInstance()->textLayout)
                    MenuMgr::getInstance()->textLayout->setReputationGainTextLong(text);
                AchievementManager::getInstance()->recordWheelie(static_cast<int>(wheelieDistance));
            }
            wheelieDistance = 0.0f;
        }
        if (!wheels[1].skidding && wheels[0].skidding) {
            stoppieDistance += getVelocity().getLength() * dt;
        } else if (wheels[1].skidding || wheels[0].skidding) {
            if (stoppieDistance > 10.0f) {
                const int distance = static_cast<int>(stoppieDistance);
                const int gain = static_cast<int>(distance * 6 / 10.0f);
                Player *player = Player::s_player;
                player->setReputation(player->getReputation() + gain);
                char text[256];
                sprintf(text, Application::s_application->stringManager->getString(12826), distance, gain);
                if (MenuMgr::getInstance()->textLayout)
                    MenuMgr::getInstance()->textLayout->setReputationGainTextLong(text);
                AchievementManager::getInstance()->recordStoppie(static_cast<int>(stoppieDistance));
            }
            stoppieDistance = 0.0f;
        }
    }
    if (accelerationAmount == 0.0f && brakeScale == 0.0f && turnIntensity == 0.0f)
        body->SetAngularVelocity(_accelerateVelocity(body->GetAngularVelocity(), 0.0f, 0.2f, dt));
    noLandingSound = false;
}
