// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Vehicle::_processAccel sets the force of the engine from the gear, the speed and the accelerator.
//
// The number of gears is tested twice: once for the two ratios and once for the progress between them. GCC removes the second
// test by jump threading, so the test is fitted and only the matching bytes support it. With one test 15 words differ.
// The threading puts the copy "high = low" and the test of "first" at the end of the function, behind b2Body::SetAwake(). The
// last if-conversion pass needs neighbouring blocks, so it leaves the choice of the high ratio and SetAwake() alone, and the
// second scheduling gives both retail's order. Block reordering moves the blocks back afterwards.
// The case of a single gear has to stand first in the first test. The order of the second test, the place of "low = 0" and a
// repeated test of the gear in place of "first" make no difference.
#include "Vehicle.h"

void Vehicle::_processAccel(int time)
{
    if (driveDirection == 3) {
        engineForce = GetBraking() * acceleratorAmount;
    } else {
        float low;
        float high;
        float progress;
        bool first;
        if (gearProfiles[gearProfile].gearCount <= 1) {
            low = 0.0f;
            high = accelerationForce * gearProfiles[gearProfile].gearRatios[gear - 1];
        } else {
            first = gear == -1 || gear == 1;
            const int lower = first ? 0 : gear - 1;
            const int upper = first ? 1 : gear;
            low = accelerationForce * gearProfiles[gearProfile].gearRatios[lower];
            high = gear == static_cast<int>(gearProfiles[gearProfile].gearCount) ? low : accelerationForce * gearProfiles[gearProfile].gearRatios[upper];
        }
        // Fitted: see above.
        if (gearProfiles[gearProfile].gearCount <= 1) {
            const float remaining = (1.0f - speed / maxSpeed) * 1.5f;
            const float slowdown = clamp(gearProfiles[gearProfile].slowdown, 0.0f, 1.0f);
            progress = (1.0f - slowdown) + remaining * slowdown;
        } else {
            if (first)
                progress = speed / 1000.0f * 3600.0f / npcMaxSpeed / gearProfiles[gearProfile].shiftSpeeds[0];
            else
                progress = (speed / 1000.0f * 3600.0f / npcMaxSpeed - gearProfiles[gearProfile].shiftSpeeds[gear - 2])
                    / (gearProfiles[gearProfile].shiftSpeeds[gear - 1] - gearProfiles[gearProfile].shiftSpeeds[gear - 2]);
        }
        progress = clamp(progress, 0.0f, 1.0f);
        engineForce = (low + (high - low) * progress) * acceleratorAmount;
    }
    unknown_554 += time / -100.0f;
    if (unknown_554 < 0.0f)
        unknown_554 = 0.0f;
    body->SetAwake(true);
}
