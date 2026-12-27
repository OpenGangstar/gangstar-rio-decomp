// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Does not match yet: onSetLod has the retail size, 160 of 169
// instructions equal (retail has the block that lowers the level behind the one that tests for levels 2 and 3), getLodNodes 1488 against 1460 (release
// blocks moved). A switch in place of the if/else chain adds a jump table.
// A switch that only lowers the level, nested tests (692 bytes) and one local node for levels 2 and 3 (668 bytes)
// leave the block in place.
//
// The nodes of a vehicle for each level of detail.

#include "../../src/game/vehicles/Vehicle.h"

extern "C" void *memset(void *memory, int value, unsigned int size);
ISceneNode *GetLodSceneNode(boost::intrusive_ptr<ISceneNode> root, const char *name, int index);

// Inferred: the frequencies of the blocks in retail show that the compiler learned the count late, as
// for the parameter of an inline function. Retail has no symbol for it.
static inline void getWindowNodes(const boost::intrusive_ptr<ISceneNode> &root, const char *name, ISceneNode **nodes, int limit)
{
    memset(nodes, 0, limit * sizeof(ISceneNode *));
    nodes[0] = GetLodSceneNode(root, name, -1);
    int count = 1;
    for (int i = 0; i < limit; ++i) {
        ISceneNode *const node = GetLodSceneNode(root, name, i);
        if (node)
            nodes[count++] = node;
    }
}

void Vehicle::getLodNodes()
{
    for (int i = 0; i < LOD_NODE_COUNT; ++i)
        lodNodes[i] = 0;
    lodNodes[LOD_BODY] = GetLodSceneNode(sceneNode, "car_body", -1);
    lodNodes[LOD_INTERIOR] = GetLodSceneNode(sceneNode, "interior", -1);
    getWindowNodes(sceneNode, "windows", &lodNodes[LOD_WINDOWS], WINDOW_NODE_COUNT);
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
