// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector  --param large-unit-insns=2472 --param inline-unit-growth=0
// Not matching: 9,940 bytes like retail, 4 of 2,485 words differ.
// The inlining limits are fitted to the point where the original stops expanding b2Body functions and
// vector normalisation.
//
// Sections (offsets of the original; "exact" ignores branch targets and constant pool offsets):
//   +0x0000 mass, wheels in the air, burnout trigger         exact
//   +0x0404 axle impulses, rear grip, drift                  exact
//   +0x0754 drift timer, wheel smoke, steep slopes, input    exact
//   +0x0d84 change of velocity, load of each wheel           exact
//   +0x0e50 lift in water, ground height, wheelie, springs   exact
//   +0x1294 lights, trail, landing                           exact
//   +0x15c0 length of the drag                               exact
//   +0x1610 border of the world                              exact
//   +0x18d0 skid limits, steering to a destination           exact
//   +0x1b48 driving on the ground                            exact
//   +0x1d98 wheelie and stoppie records                      exact
//   +0x2140 burnout                                          exact
//   +0x22ac health ratio, wheelie distance, steering curve   exact
//   +0x2328 floating, catching up, wall                      exact
//   +0x25c8 no drag, stop at the wall, speed limit           exact
// The compiler orders cold blocks by estimated frequency. Nested ifs around isCurrentPlayer(), instead
// of &&, give the player's part the original's frequency.
// Round 8, two attempts: the range of the slope is 0.766 - 0.342, which corrects the last digit of a constant. The
// scaling of the drag as a b2Vec2 operation, b2Vec2::Length and other spellings of the drift, health and floating
// tests moved no block into its place. The 4 missing bytes are a nop of a constant pool; the block order decides it.
// Round 11, three attempts: b2Body::SetAwake(bool) with its real body in place of the invented WakeUp(). GCC makes the copy
// for the constant true that retail calls, and with the limit at 2,460 instead of 2,435 the rest of the code is the same
// as before. Without effect or further away: the drag scaled with b2Vec2::operator*= (factor by value or by reference),
// late assigned velocities, and 48 forms of the health, floating and drift tests. Testing inWater before
// hasAWheelDown() gives fewer different lines, but is wrong: retail always calls hasAWheelDown() first.
// Round 13, six attempts (24, 30, 43, 15, 24 and 35 variants). A replay of GCC's block reordering showed that retail takes
// the branches to the two distance sums for 29% likely, its estimate for a branch to a call, not for 50%. An accessor that
// returns the velocity by value gives that: it is too big for the early inliner, so the estimate sees a call. 103
// instead of 343 lines of the listing differ. In the replay no single probability moves the skid limits, and other
// forms of that test and of the scaling of the drag change nothing or are further away.
// Round 14. Change of velocity, three attempts: a vector filled field by field gives retail's registers. Scaling of the
// drag, six attempts (16, 12, 17, 24, 11 and 30 variants, shared with the other sections): operator*=, Set(), a scale() member,
// components read first and the quotient inside each product do not exchange the operands. Skid limits, three
// attempts (24, 30 and 38 variants): with the test in a helper that is expanded late, that block and the first scaled drag are
// exact, but the block of the wheelie test moves and the inlining limit has no value that keeps the other calls.
// Round 15. Scaling of the drag, six attempts (40, 48, 48, 42, 48 and 48 variants): GCC's first copy propagation puts the
// operand with the lower SSA version first. While a function that takes the drag by reference is still a call, the early
// scalar replacement leaves the drag in memory, and its components get the retail order later. The function must not
// contain the test of the length, because that changes the estimate from 50% to 61% and moves blocks. So lengthOf() is marked
// used, which keeps the early inliner from expanding it. With the drag set to zero before the test of the engine, the first
// scaling, the burnout and the floating part are exact. Small operand pairs, three attempts (44, 20 and 36 variants): the
// damped velocity as a local variable that is multiplied in place. Skid limits, four attempts (21, 32, 28 and 42 variants): the
// block has the same estimate (191) as the steering to a destination (+0x1924). In the replay it takes retail's place with 192,
// or when the steering has 185 to 190. Other forms of both tests and a function for the steering do not give that.
// Round 16. Skid limits, six attempts (26, 36, 48, 48, 35 and 41 variants): solved. The block has the exact estimate
// 900 * 0.85 * 0.5 * 0.5, like the steering to a destination. A separate test of the saved drift state puts it into
// retail's place. Small operand pairs, six attempts (36, 48, 48, 45, 38 and 48 variants): forwprop1 releases the names of the
// conversions to the base class that inline accessors need, which changes the operand order everywhere. With the three
// accessors isEngineKept(), hasDriver() and getDriver() in Car, the natural form of the damped velocity, the speed limit and the
// limit of Y are exact; a copy of the velocity makes its change exact. Left: the order of two cold SetAwake() calls
// (+0xb60, +0xc5c), the limit of X (+0x176c, solved in round 17) and the second product of the wall (+0x258c, operands). A drift
// update in a member function exchanges the operands of the wall too, but also those of the limit of X.
// The class of the three accessors is inferred from the operand order only; no other evidence says that they belong to Car.
// Round 17. Halving the push in place (push *= 0.5f) makes the limit of X exact. b2Vec2::Length() replaces an invented
// function lengthOf(); it has to be marked used, which stands for other users that are not identified yet, and it needs the
// explicit instance of vector3d::normalize(), which the original has as a function.
// Cold SetAwake() calls, six attempts (35, 44, 29, 48, 31 and 42 variants): in an exact replay of the block reordering the
// original's order needs estimates steep slope > linear > angular velocity, where the draft has 80 for all three. The first
// may be 80 to 99, and a difference of 1 is enough for the others. So the test of steepWheels is about 50% to 62% likely;
// "steepWheels > 0" gives 73% and moves other blocks. Helpers with an early return, other types and tests of the counter,
// the place of the two clamps, and other b2Body functions marked used do not give these estimates.
// Second product of the wall, six attempts (44, 41, 38, 48, 32 and 48 variants): the order in the source, other
// declarations of the two vectors and a default constructor that writes zeros change nothing. A member that adds a velocity
// to the body, used for the steep slope, gives the original's operands, but shifts the limit of X again.
// Round 18. Second product of the wall, four attempts (23, 46, 48 and 33 variants): solved. The three components of the velocity
// are read into locals before the change of velocity is calculated, in place of a copied vector.
// Cold SetAwake() calls, six attempts (36, 18, 22, 28, 15 and 30 variants), still 4 words (+0xb60, +0xc5c and the branches back).
// The original needs estimates steep slope > linear > angular velocity, and the slope at most 97. A test with written out
// results leaves the slope at 80. A member with an early return that is expanded late gives 97 and the original's order of the
// three calls, but moves other blocks (95 lines). In the replay of that form one more estimate puts them right: the
// loop over the wheel trails, or one of the tests of the wheel heights. Members for those do not give it. The same
// kind of member corrects three places in Boat::UpdatePhysic (const b2Vec2 &, test for 0); see round 19.
// Round 19, six attempts (10, 5, 17, 16, 17 and 43 variants), still 4 words; no form kept. pushFromSlope(const b2Vec2 &, int)
// as in Boat, with the components read first, gives the original's order of the three calls (limit 2,484 to 2,496) but moves
// other blocks. A second member expanded late for the loop over the wheel trails puts all blocks and branches right:
//     if (!shouldLeaveWheelTrail()) { if (wheelCount > 0) restartAllTrails(); }   // used member with the loop, limit 2,512
// The size is then exact and 15 lines differ, all in registers and operand order: 0x176c to 0x179c and 0x1ae8 to 0x1b18
// (push at the border of the world) and one multiply-add of the wheel loop (0x2588 or 0x258c). The change of velocity in five
// forms does not correct them; push by value does not fit at this limit. The next step is those registers, on this form.
#include "CarUpdatePhysicState.h"

extern float g_turning;
extern float g_frontRearRatio;
extern float g_frontRearRatioBreaking;
extern float g_frontRearRatioBreakingReturnTime;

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

namespace glitch {
namespace core {
template <class T> inline vector3d<T> &vector3d<T>::normalize()
{
    T length = X * X + Y * Y + Z * Z;
    if (length == T(0))
        return *this;
    length = T(1) / sqrtf(length);
    X *= length;
    Y *= length;
    Z *= length;
    return *this;
}
}
}

template glitch::scene::ISceneNode *boost::intrusive_ptr<glitch::scene::ISceneNode>::operator->() const;
template glitch::scene::ISceneNodeAnimator *boost::intrusive_ptr<glitch::scene::ISceneNodeAnimator>::operator->() const;

template glitch::core::vector3d<float> glitch::core::vector3d<float>::operator-() const;
template glitch::core::vector3d<float> &glitch::core::vector3d<float>::normalize();

static float s_frontRearRatioTimer;
static float s_driftFinishedTimer;

template<class T> static inline T max_(const T &a, const T &b) { return a < b ? b : a; }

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

void Car::UpdatePhysic(float dt)
{
    float turning = this->turning;
    const unsigned int ownMass = this->mass;
    float mass;
    if (g_overrideCarSpecs && getDriver() && getDriver()->isCurrentPlayer()) {
        mass = g_mass;
        turning = g_turning;
    } else {
        mass = ownMass;
    }
    timeStep = dt;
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
    _handleBurnoutTrigger(wheels[2].skidding && wheels[3].skidding,
        b2Vec2((wheels[0].node->getAbsolutePosition().X + wheels[1].node->getAbsolutePosition().X) * 0.5f / 100.0f,
               (wheels[0].node->getAbsolutePosition().Y + wheels[1].node->getAbsolutePosition().Y) * 0.5f / 100.0f));

    const b2Vec2 heading(cosf(steeringAngle), sinf(steeringAngle));
    b2Vec2 frontImpulse = b2Mul(body->R, heading);
    b2Vec2 rearImpulse = body->R.col1;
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
        frontImpulse *= -b2Dot(frontImpulse, frontVelocity) * 0.375f * mass * 0.15f;
        rearImpulse *= -b2Dot(rearImpulse, rearVelocity) * 1.5f * mass * 0.15f;
    }

    if (getDriver()) {
        if (getDriver()->isCurrentPlayer()) {
            // The rear axle loses grip while the player brakes and gets it back over the return time.
            const float returnTime = g_overrideCarSpecs ? g_frontRearRatioBreakingReturnTime : frontRearRatioReturnTime;
            if ((flags & 2) && getVelDirec() != 3)
                s_frontRearRatioTimer = returnTime;
            float breaking = 0.0f;
            if (s_frontRearRatioTimer > 0.0f) {
                breaking = s_frontRearRatioTimer / returnTime;
                s_frontRearRatioTimer -= dt;
                if (s_frontRearRatioTimer < 0.0f)
                    s_frontRearRatioTimer = 0.0f;
            }
            const float grip = 1.0f - breaking;
            const float ratio = frontRearRatio;
            const float ratioBreaking = frontRearRatioBreaking;
            const float rearGrip = g_overrideCarSpecs
                ? breaking * g_frontRearRatioBreaking + grip * g_frontRearRatio
                : ratioBreaking * breaking + grip * ratio;

            // The car drifts when the side force of the rear axle exceeds the threshold.
            const float threshold = getSkidThreshold();
            const float inverse = 1000.0f / mass;
            const float energy = inverse * b2Dot(rearImpulse, rearImpulse);
            const float measure = inverse * energy;
            const float previousDrift = driftAmount;
            const bool drifting = driftAmount > 0.0f;
            if (drifting) {
                driftAmount += dt;
                if (driftAmount > 1.0f)
                    driftAmount = 1.0f;
                const float friction = mass * 0.3f / 1000.0f;
                frontImpulse *= 1.0f - driftAmount + friction * driftAmount;
                rearImpulse *= rearGrip * friction * driftAmount + (1.0f - driftAmount);
                const float stopLimit = threshold * 15000.0f;
                if (measure < stopLimit)
                    driftAmount = 0.0f;
            }
            if (!drifting) {
                const float skidLimit = threshold * 20000.0f;
                const float slideLimit = threshold * 5000.0f;
                if (measure > skidLimit || (measure > slideLimit && (flags & 2)))
                    driftAmount = flags & 2 ? 1.0f : 0.5f;
            }
            if (speed < minDriftSpeed && driftAmount > 0.0f)
                driftAmount = max_(driftAmount - dt, 0.0f);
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
            for (int i = 0; i < wheelCount; ++i) {
                if ((i == 0 || i == 1) && burningOut)
                    continue;
                if (!wheels[i].smokeNode)
                    continue;
                glitch::scene::ITimelineController *controller
                    = wheels[i].smokeNode->getAnimators()->animator->getTimelineCtrl().px;
                if (controller) {
                    if (!wheels[i].touching && wheels[i].skidding && (burningOut || speed >= skidSpeed)
                        && ((driftAmount != 0.0f && previousDrift == 0.0f) || burningOut || ((flags & 2) && controlMode == 1))) {
                        wheels[i].smokeNode->setVisible(true);
                        controller->setCurrentTime((controller->startTime + controller->endTime) * 0.5f);
                        controller->setSpeed(1.0f);
                        wheels[i].touching = true;
                    } else if ((driftAmount == 0.0f && !((flags & 2) && controlMode == 1))
                        || !wheels[i].skidding || (speed < skidSpeed && !burningOut)) {
                        wheels[i].smokeNode->setVisible(false);
                        controller->setCurrentTime(controller->startTime);
                        controller->setSpeed(0.0f);
                        wheels[i].touching = false;
                    }
                }
            }
        }
    }

    b2Vec2 drag(0.0f, 0.0f);
    if (engineOn && speed > 0.5f) {
        drag = body->GetLinearVelocityFromWorldPoint(
            b2Vec2((wheels[2].wheelPosition.X + wheels[3].wheelPosition.X) * 0.5f / 100.0f,
                   (wheels[2].wheelPosition.Y + wheels[3].wheelPosition.Y) * 0.5f / 100.0f));
    }
    const float length = drag.Length();
    if (length != 0.0f) {
        const float scale = dragFactor / length;
        drag.x *= scale;
        drag.y *= scale;
    }
    driveForce = -body->R.col2;
    driveForce *= 2.0f * brakeForce;

    glitch::core::vector3df normal = (physics->getMaterial(1).normal + physics->getMaterial(2).normal
        + physics->getMaterial(3).normal + physics->getMaterial(4).normal) / 4.0f;
    normal.normalize();

    if (!isEngineKept()) {
        if (!(flags & 0x20)) {
            const glitch::core::vector3df center = GetPosition();
            const float waterHeight = physics->GetWaterHeight(center);
            const bool inWater = waterHeight > center.Z;
            if (hasAWheelDown() || inWater) {
                const float healthRatio = (float)health / (float)maximumHealth;
                float maximum;
                if (healthRatio > 0.3f)
                    maximum = maxSpeed;
                else if (healthRatio < 0.15f)
                    maximum = maxSpeed * 0.15f * 2.0f;
                else
                    maximum = healthRatio * maxSpeed * 2.0f;
                if (flags & 0x10000000) {
                    if (Player::s_player->getVehicle()) {
                        maximum = (float)((double)maximum * ((double)turnIntensity * -0.7 + 1.0));
                        const glitch::core::vector3df difference = Player::s_player->getVehicle()->GetPosition() - GetPosition();
                        maximum += maximum * glitch::core::clamp(GetFront().dotProduct(difference) / 1500.0f, -1.0f, 1.0f) * 0.8f;
                    }
                }
                const b2Vec2 rearPoint((wheels[2].wheelPosition.X + wheels[3].wheelPosition.X) * 0.5f / 100.0f,
                    (wheels[2].wheelPosition.Y + wheels[3].wheelPosition.Y) * 0.5f / 100.0f);
                const b2Vec2 frontPoint((wheels[0].wheelPosition.X + wheels[1].wheelPosition.X) * 0.5f / 100.0f,
                    (wheels[0].wheelPosition.Y + wheels[1].wheelPosition.Y) * 0.5f / 100.0f);
                floating = false;
                if (physics->ground->IsCurrentMaterialID(6)) {
                    const float height = GetPosition().Z;
                    if (inWater) {
                        // The deeper the car sinks, the stronger the drag and the weaker the engine.
                        const float depth = height - waterHeight;
                        const bool airborne = isAirborne();
                        float ratio;
                        if (depth < -150.0f || airborne) {
                            floating = true;
                            ratio = 1.0f;
                        } else {
                            ratio = depth / -150.0f;
                        }
                        drag = body->GetLinearVelocityFromWorldPoint(rearPoint);
                        const float length = sqrtf(drag.x * drag.x + drag.y * drag.y);
                        if (length > 0.0f) {
                            const float scale = ratio * dragFactor * 5.0f / length;
                            drag.x *= scale;
                            drag.y *= scale;
                        }
                        maximum *= 1.0f - ratio;
                    }
                }
                if (burningOut) {
                    // A burnout turns the car on the spot around its front axle.
                    driveForce = body->R.col2;
                    glitch::core::vector2df direction(driveForce.x, driveForce.y);
                    direction.rotateBy((turnRight ? -90.0f : 90.0f) * turnIntensity, glitch::core::vector2df(0.0f, 0.0f));
                    driveForce.x = direction.X;
                    driveForce.y = direction.Y;
                    const float rearX = (wheels[2].wheelPosition.X + wheels[3].wheelPosition.X) * 0.5f / 100.0f;
                    const float rearY = (wheels[2].wheelPosition.Y + wheels[3].wheelPosition.Y) * 0.5f / 100.0f;
                    drag = b2Vec2(0.0f, 0.0f);
                    if (engineOn && speed > 0.5f)
                        drag = body->GetLinearVelocityFromWorldPoint(b2Vec2(rearX, rearY));
                    const float length = sqrtf(drag.x * drag.x + drag.y * drag.y);
                    if (length != 0.0f) {
                        const float scale = 1000.0f / length;
                        drag.x *= scale;
                        drag.y *= scale;
                    }
                    driveForce *= dt * 5000.0f;
                    body->ApplyForce(driveForce - drag, rearPoint);
                    driftAmount = 1.0f;
                } else {
                    if (physics && !physics->isBlocked()) {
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
                            b2Body *const chassis = body;
                            b2Vec2 force;
                            if (speed < maximum || ((flags & 2) && controlMode == 1))
                                force = driveForce;
                            else
                                force = b2Vec2(0.0f, 0.0f);
                            chassis->ApplyForce(force - drag, rearPoint);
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

    // A steep slope pushes the car away.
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
    if (steepWheels) {
        push *= 0.5f;
        body->SetLinearVelocity(body->GetLinearVelocity() + push);
    }

    // The border of the world pushes the car back.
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
            // The driver steers towards the destination.
            Character *driver = getDriver();
            glitch::core::vector3df target = driver->destination - GetPosition();
            target.Z = 0.0f;
            target.normalize();
            glitch::core::vector3df heading = GetFront();
            heading.Z = 0.0f;
            heading.normalize();
            angle = acos(glitch::core::clamp(heading.dotProduct(target), -1.0f, 1.0f));
            angle = glitch::core::clamp(angle, -(turning * glitch::core::DEGTORAD), turning * glitch::core::DEGTORAD);
            angle = (turnRight ? 1.0f : -1.0f) * angle;
        }
        steeringAngle = -angle;
    }

    // All three components are read first. That decides the operand order here, and at the wall.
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
        if (height < water) {
            lift = -acceleration * (height - water) / floatHeight;
            if (fabsf(wheels[i].spin) > 0.0f) {
                const float damping = dt * 600.0f;
                if (wheels[i].spin > 0.0f)
                    wheels[i].spin -= damping;
                else
                    wheels[i].spin += damping;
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
    _handleWheelie(glitch::core::vector2df(wheels[0].wheelPosition.X - wheels[3].wheelPosition.X,
                       wheels[0].wheelPosition.Y - wheels[3].wheelPosition.Y),
        wheels[0].wheelPosition - wheels[3].wheelPosition);
    for (int i = 0; i < wheelCount; ++i) {
        WheelInfo &wheel = wheels[i];
        if (wheelieEnabled) {
            wheel.spin += dt * -1961.33f + slope;
            if (i == 2 || i == 3)
                wheel.spin -= dt * wheelieForce * wheelieRearRatio;
            else
                wheel.spin += dt * wheelieForce;
        }
        wheel.groundHeight = physics->GetHeight(wheel.wheelPosition, getBoundingBox().getExtent().Z, i + 1, 0.0f);
        wheel.height = (wheel.groundHeight - wheel.wheelPosition.Z) * physics->getMaterial(i + 1).normal.Z;
        wheel.height = glitch::core::clamp(wheel.height, -springLengthUnderWheel, springLengthOverWheel);
        wheel.wheelPosition.Z += dt * wheel.spin;
        if (wheel.skidding && wheel.spin < 0.0f)
            wheel.spin = (-physics->getMaterial(i + 1).normal).dotProduct(velocity) * 100.0f;
        const float floor = (unknown_368 && wheel.unknown_48 ? wheel.unknown_4c : 1.0f) + wheel.groundHeight;
        if (wheel.wheelPosition.Z <= floor) {
            wheel.wheelPosition.Z = floor;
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
        const float stiffness = springStiffness * 1000.0f;
        const float acceleration = -stiffness * wheel.suspension / wheel.load
            - wheel.springVelocity * springDamping - 9.8f;
        wheel.springVelocity += dt * acceleration;
        wheel.suspension += dt * wheel.springVelocity;
        wheel.suspension -= wheel.height - wheel.previousHeight;
        wheel.suspension = glitch::core::clamp(wheel.suspension, -springLengthUnderWheel, springLengthOverWheel);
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
    if (wheelieEnabled && hasDriver() && passengers[0] == Player::s_player) {
        if (wheels[2].skidding && wheels[3].skidding && !wheels[0].skidding && !wheels[1].skidding) {
            wheelieDistance += getVelocity().getLength() * dt;
        } else if (wheels[2].skidding || wheels[3].skidding || wheels[0].skidding || wheels[1].skidding) {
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
        if (!wheels[2].skidding && !wheels[3].skidding && wheels[0].skidding && wheels[1].skidding) {
            stoppieDistance += getVelocity().getLength() * dt;
        } else if (wheels[2].skidding || wheels[3].skidding || wheels[0].skidding || wheels[1].skidding) {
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

