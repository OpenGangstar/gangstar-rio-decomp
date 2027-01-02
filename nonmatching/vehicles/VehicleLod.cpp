// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// getLodNodes: 1480 against 1460 bytes. The code up to the loop agrees, registers included, except for the place of
// the release blocks. Retail keeps the release after each call behind the loop in line, and here all are out of line.
// The pass keeps such a block in line if the edge around it has at least half of the entry frequency (152 of 303).
// That edge has 0.61 * 231 = 141 here. 231 is a stale number from before the null test of the pointer conversion was
// removed; with the true 272 it would be 166. So retail removed that test earlier behind the loop than in front of it.
// Four attempts, two in round 9: the loop written out with memset (this form) or with a clearing loop (1464 bytes), and
// eight forms of an inline helper for the window nodes (1480 bytes, the same code).
// Round 10, one attempt: explicit instances of the copy constructor, the destructor and intrusive_ptr_add_ref and an
// overload of intrusive_ptr_release for nodes, used or not (36 variants), leave both sizes, 1480 and 1464, as they are.
//
// The nodes of a vehicle for each level of detail.
//
// Round 14, one attempt (15 forms): get() instead of the conversion, continue, while and do loops, and a helper for the search
// that is expanded early or late. They give 1480 to 1512 bytes, and the releases behind the loop stay out of line.
//
// Round 16, two attempts. Five forms of the release, three of the pointer and an explicit instance or no early inlining (45
// variants) give 1480, 1512 or 1548 bytes. Four forms that clear the windows with eight forms of the search (32 variants):
// a pointer loop gives 1460 bytes, but only because that loop is not unrolled and the releases stay out of line, so 262
// words differ. A merged file of the whole unit, with GetLodSceneNode in front, gives 1480 bytes too.
//
// Round 24, two attempts (36 and 40 variants), none adopted: do-while loops, a switch with one case for the found node, the ten windows
// cleared one by one, and a helper for the search in all calls or a part of them. They give 1,464 to 1,512 bytes, or more by value.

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
