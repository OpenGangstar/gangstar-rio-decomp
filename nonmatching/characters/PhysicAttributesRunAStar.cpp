// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Not matching: 2672 bytes, retail 2644. Sections, by retail offset:
//   0x000 costs, count of the open list, cheapest node    different, 26 of 128 instructions
//   0x200 success tests                                   same shape, other registers
//   0x280 neighbours, their marks and costs               different, 5 of 96 instructions
//   0x400 centers, new node in the open list              different, 23 of 142 instructions
//   0x638 literals, success test for leaving the road     different, 8 of 50 instructions
//   0x700 travel directions                               different, 15 of 94 instructions
//   0x878 node that is already open                       different, 30 of 119 instructions
// Tried: the result returned from the loop, kept in a variable or chosen at the end; the costs row as a sum or as a
// condition; four ways to index the corner neighbours; the search of the open list as a loop and as a library find.
// Round 9, one attempt (2,668 bytes, more differences, not kept): retail keeps closed.rend() from the start in a variable that
// closed.rbegin() replaces on success, adds the lanes' row offset to the mode at the lookup, and reads closed.back() once
// for the parent and the depth. These readings are certain; the spill slots and the order of the exits still differ.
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
        if (found)
            break;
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
            if (mode == 1 && (!unknown_85 || ignoreLanes) && i < 3 && current.triangle.getLayer().hasIntersections) {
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
                            node->pathCost = pathCost;
                            node->edge = i;
                            node->parent = &closed.back();
                            node->cost = pathCost + estimate * 10.0f;
                            node->depth = closed.back().depth + 1;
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
        return closed.rbegin();
    return closed.rend();
}
