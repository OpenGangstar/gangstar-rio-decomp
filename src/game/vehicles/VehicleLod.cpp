// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Vehicle::getLodNodes looks up the nodes of a vehicle for each level of detail.

#include "Vehicle.h"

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
    // Fitted: count is always positive and the compiler removes the test. It splits the weight of the loop's exit over two edges,
    // which decides the place of the release blocks behind the loop.
    for (int i = 0; i < WINDOW_NODE_COUNT && count > 0; ++i) {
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
