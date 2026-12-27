// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Vehicle::onSetLod shows the nodes of a vehicle for one level of detail and hides the others.

#include "Vehicle.h"

// The name is inferred. As a function of its own, the test changes the probability that GCC gives to the early return,
// and with it the place of the block that lowers the level.
static inline bool isExplodingUpClose(const Vehicle *vehicle)
{
    return vehicle->exploding && vehicle->currentLod == 0;
}

unsigned char Vehicle::onSetLod(unsigned char lod)
{
    if (attributes->type == 5)
        lod = 0;
    if (destroyed || unknown_374) {
        for (int i = 0; i < WINDOW_NODE_COUNT; ++i)
            if (lodNodes[LOD_WINDOWS + i])
                lodNodes[LOD_WINDOWS + i]->setVisible(false);
        if (lodNodes[LOD_WINDOWS_1])
            lodNodes[LOD_WINDOWS_1]->setVisible(false);
        return currentLod;
    }
    if (isExplodingUpClose(this))
        return 0;
    for (int i = 0; i < LOD_NODE_COUNT; ++i)
        if (lodNodes[i])
            lodNodes[i]->setVisible(false);
    if (lod == 3 && !lodNodes[LOD_BODY_3])
        lod = 2;
    if (lod == 2 && !lodNodes[LOD_BODY_2])
        lod = 1;
    unknown_1a9 = false;
    if (isAnyDoorOpened())
        lod = 0;
    if (lod <= 1) {
        lodNodes[LOD_BODY]->setVisible(true);
        if (lodNodes[LOD_WHEEL_BACK])
            lodNodes[LOD_WHEEL_BACK]->setVisible(true);
        if (lodNodes[LOD_WHEEL_FRONT])
            lodNodes[LOD_WHEEL_FRONT]->setVisible(true);
        if (lod == 0) {
            if (lodNodes[LOD_INTERIOR])
                lodNodes[LOD_INTERIOR]->setVisible(true);
            for (int i = 0; i < WINDOW_NODE_COUNT; ++i)
                if (lodNodes[LOD_WINDOWS + i])
                    lodNodes[LOD_WINDOWS + i]->setVisible(true);
            unknown_1a9 = true;
        } else {
            if (lodNodes[LOD_WINDOWS_1])
                lodNodes[LOD_WINDOWS_1]->setVisible(true);
            if (unknown_1a8 && lodNodes[LOD_INTERIOR])
                lodNodes[LOD_INTERIOR]->setVisible(true);
        }
    } else if (lod == 2) {
        if (lodNodes[LOD_BODY_2])
            lodNodes[LOD_BODY_2]->setVisible(true);
    } else if (lod == 3) {
        if (lodNodes[LOD_BODY_3])
            lodNodes[LOD_BODY_3]->setVisible(true);
    }
    return lod;
}
