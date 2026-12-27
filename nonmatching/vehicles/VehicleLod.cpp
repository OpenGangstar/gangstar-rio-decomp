// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Neither function matches yet.
//
// onSetLod: 676 bytes as in retail, 29 of 169 words differ. Only one block is misplaced: retail has the block that lowers
// the level behind the one that tests for levels 2 and 3. The block order pass (-fdump-rtl-bbro) starts traces only
// from blocks with at least 5 percent of the entry frequency, 20.2 of 404 here. The misplaced block has 23, so it is
// placed one round too early; in retail it must have been at most 20.
// Four attempts: a switch adds a jump table, nested tests (692 bytes), one local node for levels 2 and 3 (668 bytes),
// and in round 9 five forms of the early return with five forms of lowering the level (29 words or 688 bytes).
//
// getLodNodes: 1480 against 1460 bytes. The code up to the loop agrees, registers included, except for the place of
// the release blocks. Retail keeps the release after each call behind the loop in line, and here all are out of line.
// The pass keeps such a block in line if the edge around it has at least half of the entry frequency (152 of 303).
// That edge has 0.61 * 231 = 141 here. 231 is a stale number from before the null test of the pointer conversion was
// removed; with the true 272 it would be 166. So retail removed that test earlier behind the loop than in front of it.
// Four attempts, two in round 9: the loop written out with memset (this form) or with a clearing loop (1464 bytes), and
// eight forms of an inline helper for the window nodes (1480 bytes, the same code).
//
// The nodes of a vehicle for each level of detail.

#include "../../src/game/vehicles/Vehicle.h"

extern "C" void *memset(void *memory, int value, unsigned int size);
ISceneNode *GetLodSceneNode(boost::intrusive_ptr<ISceneNode> root, const char *name, int index);

void Vehicle::getLodNodes()
{
    for (int i = 0; i < LOD_NODE_COUNT; ++i)
        lodNodes[i] = 0;
    lodNodes[LOD_BODY] = GetLodSceneNode(sceneNode, "car_body", -1);
    lodNodes[LOD_INTERIOR] = GetLodSceneNode(sceneNode, "interior", -1);
    memset(&lodNodes[LOD_WINDOWS], 0, WINDOW_NODE_COUNT * sizeof(ISceneNode *));
    lodNodes[LOD_WINDOWS] = GetLodSceneNode(sceneNode, "windows", -1);
    int count = 1;
    for (int i = 0; i < WINDOW_NODE_COUNT; ++i) {
        ISceneNode *const node = GetLodSceneNode(sceneNode, "windows", i);
        if (node)
            lodNodes[LOD_WINDOWS + count++] = node;
    }
    lodNodes[LOD_WINDOWS_1] = GetLodSceneNode(sceneNode, "windows_lod", 1);
    lodNodes[LOD_BODY_2] = GetLodSceneNode(sceneNode, "car_body_lod", 2);
    lodNodes[LOD_BODY_3] = GetLodSceneNode(sceneNode, "car_body_lod", 3);
    lodNodes[LOD_WHEEL_BACK] = GetLodSceneNode(sceneNode, "wheel_back", -1);
    lodNodes[LOD_WHEEL_FRONT] = GetLodSceneNode(sceneNode, "wheel_front", -1);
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
    if (exploding && currentLod == 0)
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
