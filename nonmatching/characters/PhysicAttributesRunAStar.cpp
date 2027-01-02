// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Not matching: 2644 bytes as in retail, 382 words differ, most of them registers and stack offsets. 37 of the
// instructions differ when those are ignored. Sections, by retail offset:
//   0x000 costs, count of the open list      different: retail keeps both rows of the costs and closed.rend() in the frame
//   0x1e8 mark of the node, success tests    same shape
//   0x364 neighbours, marks and costs        one load at another place
//   0x638 test for leaving the road          two instructions: ours copies the row of the mode
//   0x7c4 travel directions                  same multiplications by 36 and 28 as retail since round 16
//   0x878 new node, node that is already open  same shape
//   0xa44 end                                two instructions: the copy of closed.rend()
// Round 15, four attempts (48 forms each): the test of i and of the intersections is a condition of its own inside the
// one for the mode. This puts the blocks in retail's order and takes about 90 differences away. The result is kept
// from the start as closed.rend(), and closed.back() is read once. Worse: the offset of the lanes added at the
// lookup, the result returned from the loop, a flag for each pass, other forms of the tests for leaving the road.
// Round 16, four attempts (36, 48, 40 and 48 forms): GCC optimises a block for size when its frequency is below 10, and
// that gives the multiplications at 0x7c4. The flag checksLanes has a probability of 50 % where the plain condition
// has 75 %, and with the two tests behind it as separate conditions the block comes down to 5.
// Earlier rounds tried the costs row as a condition, four ways to index the corner neighbours, and the search of the
// open list as a library find.
void *CustomAlloc(unsigned int size);
#define PHYSIC_LIBRARY_LIST
#include "../../src/game/characters/PhysicAttributes.h"

namespace glf {
class Console {
public:
    static void Println(const char *format, ...);
};
}

extern float s_nodeCost[4][9];

// Searches the cheapest way over the triangles of the height map. Returns the last closed node on success.
AStarList::reverse_iterator PhysicAttributes::RunAStar(AStarList &open, AStarList &closed, TriangleUID &,
                                                       TriangleUID &goal, vector3df target, int mode,
                                                       bool ignoreLanes, bool leaveRoad, int maximum)
{
    std::_List_iterator<AStarNode> lowest;
    int costs = mode;
    if (unknown_85)
        costs += (!ignoreLanes) * 2;
    bool found = false;
    AStarList::reverse_iterator result = closed.rend();
    int iterations = 0;
    while (open.size() > 0) {
        ++iterations;
        if (iterations > maximum && maximum > 0)
            break;
        AStarNode current = FindLowerCostNode(open, &lowest);
        current.triangle.getFlags()->unknown_3 = 2;
        current.triangle.getFlags()->lastUsed = s_currentUsed;
        closed.push_back(current);
        if (!leaveRoad) {
            if (current.triangle == goal)
                found = true;
            else if (!unknown_85 && current.pathCost > 3000.0f && current.depth > 50) {
                const TriangleUID &last = closed.back().triangle;
                if (!last.isValid() || !last.getLayer().hasIntersections
                    || last.getLayerIndex() == last.getSegment().materials[0])
                    found = true;
            }
        } else if (current.triangle == goal || s_nodeCost[mode][FindMaterialID(current.triangle)] != 500.0f) {
            found = true;
        }
        if (found) {
            result = closed.rbegin();
            break;
        }
        open.erase(lowest);
        const int count = 3 + current.triangle.getTriangle().cornerNeighborCount;
        for (int i = 0; i < count; ++i) {
            TriangleUID next;
            if (i < 3) {
                next = current.triangle.getTriangle().neighbors[i];
            } else {
                const HeightmapTriangle &triangle = current.triangle.getTriangle();
                const TriangleUID *const corners =
                    triangle.cornerNeighborCount ? &gPhysicMgr.cornerNeighbors[triangle.firstCornerNeighbor] : 0;
                next = corners[(unsigned int)i - 3];
                if (next.isUnknown_00() && next.getLayerIndex() != next.getSegment().materials[6])
                    continue;
            }
            if (!next.isValid())
                continue;
            const NeighborsFlag &flags = *next.getFlags();
            if (flags.unknown_1 || flags.unknown_2)
                continue;
            const int state = flags.unknown_3;
            const int lastUsed = flags.lastUsed;
            if (state == 2 && lastUsed == s_currentUsed)
                continue;
            const unsigned char material = FindMaterialID(next);
            int cost = (int)s_nodeCost[costs][material];
            int turns = 0;
            if (mode == 1) {
                bool checksLanes = ignoreLanes;
                if (!unknown_85)
                    checksLanes = true;
                if (checksLanes) {
                    if (i < 3) {
                        if (current.triangle.getLayer().hasIntersections) {
                            if (current.triangle.getTriangle().wrongWay.unknown_0 == i + 1)
                                continue;
                            if (!current.triangle.isIntersection()
                                && current.triangle.getTriangle().wrongWay.firstLaneCount == i + 1)
                                continue;
                            if (next.isIntersection() && !ignoreLanes) {
                                turns = current.turns + 1;
                                if (turns > 5)
                                    cost = 1000;
                            }
                        }
                    }
                }
            }
            const vector3df from = GetTriCenter(current.triangle);
            const vector3df to = GetTriCenter(next);
            if (state != 1 || lastUsed != s_currentUsed) {
                const float step = AStarHeuristic(to, from);
                const float estimate = AStarHeuristic(to, target);
                AStarNode node(next, &closed.back(), current.pathCost + step * cost, estimate * 10.0f, i,
                               current.depth + 1, turns);
                NeighborsFlag *const nextFlags =
                    GetNeighborsFlag(next.getSegmentIndex(), next.getLayerIndex(), next.getTriangleIndex());
                nextFlags->unknown_3 = 1;
                nextFlags->lastUsed = s_currentUsed;
                open.push_back(node);
            } else {
                const AStarNode key(next);
                for (std::_List_iterator<AStarNode> node = open.begin(); node != open.end(); ++node) {
                    if (*node == key) {
                        const float step = AStarHeuristic(to, from);
                        const float estimate = AStarHeuristic(to, target);
                        const float pathCost = current.pathCost + step * cost;
                        if (node->pathCost > pathCost) {
                            AStarNode &last = closed.back();
                            node->pathCost = pathCost;
                            node->edge = i;
                            node->parent = &last;
                            node->cost = pathCost + estimate * 10.0f;
                            node->depth = last.depth + 1;
                            node->turns = turns;
                        }
                        break;
                    }
                }
            }
        }
    }
    if (iterations > 500)
        glf::Console::Println("Long RunAStar (%i iterations)\n", iterations);
    if (found)
        return result;
    return closed.rend();
}
