// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-tree-copy-prop
//
// The flag is fitted: it reproduces the retail register allocation, but there is
// no independent evidence that the original build used it.

#include "Vehicle.h"

void Vehicle::UpdateCarTireTrails(int, int alpha)
{
    if (!hasWheels())
        return;

    for (int i = 0; i < wheelCount; ++i) {
        if (!wheels[i].grounded)
            continue;
        const bool leavesTrail = shouldLeaveWheelTrail();
        glitch::video::SColor color(0, 0, 0, alpha);
        if (unknown_4f8 > 0.01f) {
            if (i < wheelCount - 2)
                continue;
            if (wheelCount == 2 && i == 0)
                continue;
            color.alpha = static_cast<int>(unknown_4f8 * 50.0f);
            color.blue = 255;
        }
        if (leavesTrail) {
            if (!wheels[i].trail) {
                wheels[i].trail = GS3DStuff::GetTrailMgr()->AllocTrail();
                if (!wheels[i].trail)
                    continue;
            }
            vector3df up(0.0f, 0.0f, 1.0f);
            wheels[i].trail->SetColor(color);
            vector3df position = wheels[i].position;
            position += vector3df(0.0f, 0.0f, 3.0f);
            wheels[i].trail->Update(position, up, false);
        }
    }
}
