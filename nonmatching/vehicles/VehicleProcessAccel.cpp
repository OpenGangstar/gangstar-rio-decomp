// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Vehicle::_processAccel differs in 7 of 170 words. At +0x94 retail copies the low ratio before it adds the
// index of the high one, and the stores of b2Body::SetAwake are scheduled in another order.

#include "../../src/game/vehicles/Vehicle.h"

void Vehicle::_processAccel(int time)
{
    if (driveDirection == 3) {
        engineForce = GetBraking() * acceleratorAmount;
    } else {
        float low;
        float high;
        float progress;
        if (gearProfiles[gearProfile].gearCount > 1) {
            const bool first = gear == -1 || gear == 1;
            const int lower = first ? 0 : gear - 1;
            const int upper = first ? 1 : gear;
            low = accelerationForce * gearProfiles[gearProfile].gearRatios[lower];
            high = gear == static_cast<int>(gearProfiles[gearProfile].gearCount) ? low : accelerationForce * gearProfiles[gearProfile].gearRatios[upper];
            if (first)
                progress = speed / 1000.0f * 3600.0f / npcMaxSpeed / gearProfiles[gearProfile].shiftSpeeds[0];
            else
                progress = (speed / 1000.0f * 3600.0f / npcMaxSpeed - gearProfiles[gearProfile].shiftSpeeds[gear - 2])
                    / (gearProfiles[gearProfile].shiftSpeeds[gear - 1] - gearProfiles[gearProfile].shiftSpeeds[gear - 2]);
        } else {
            low = 0.0f;
            high = accelerationForce * gearProfiles[gearProfile].gearRatios[gear - 1];
            const float remaining = (1.0f - speed / maxSpeed) * 1.5f;
            const float slowdown = clamp(gearProfiles[gearProfile].slowdown, 0.0f, 1.0f);
            progress = (1.0f - slowdown) + remaining * slowdown;
        }
        progress = clamp(progress, 0.0f, 1.0f);
        engineForce = (low + (high - low) * progress) * acceleratorAmount;
    }
    unknown_554 += time / -100.0f;
    if (unknown_554 < 0.0f)
        unknown_554 = 0.0f;
    body->SetAwake(true);
}
