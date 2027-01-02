// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// RunAStar and ComputeShortestPath belong in one file. Both compare triangles, so TriangleUID::operator==() is still a
// call when GCC estimates the block frequencies. In a file with only one of them it is expanded earlier, and blocks and
// registers differ.
#define PHYSIC_LIBRARY_LIST
#define PHYSIC_VECTOR_OPERATORS_CALLED
#include "PhysicAttributes.h"

extern "C" float fabsf(float value);

namespace glf {
class Console {
public:
    static void Println(const char *format, ...);
};
}

namespace glitch {
namespace video {
class SColor {
public:
    SColor() : value(0) {}
    SColor(unsigned int r, unsigned int g, unsigned int b, unsigned int a) : r(r), g(g), b(b), a(a) {}

    union {
        struct {
            unsigned char r, g, b, a;
        };
        unsigned int value;
    };
};
} // namespace video
} // namespace glitch

class GS3DStuff {
public:
    static void draw3DLineBuffered(const vector3df &a, const vector3df &b, glitch::video::SColor color);

    static std::vector<vector3df, GameAllocator<vector3df> > BufferedLinePositions;
    static std::vector<glitch::video::SColor, GameAllocator<glitch::video::SColor> > BufferedLineColor;
    static std::vector<unsigned short, GameAllocator<unsigned short> > BufferedLineIndexes;
};

// Partial. The position is the virtual function at 0x6c.
class LevelObject {
public:
    virtual void unknown_v00();
    virtual void unknown_v04();
    virtual void unknown_v08();
    virtual void unknown_v0c();
    virtual void unknown_v10();
    virtual void unknown_v14();
    virtual void unknown_v18();
    virtual void unknown_v1c();
    virtual void unknown_v20();
    virtual void unknown_v24();
    virtual void unknown_v28();
    virtual void unknown_v2c();
    virtual void unknown_v30();
    virtual void unknown_v34();
    virtual void unknown_v38();
    virtual void unknown_v3c();
    virtual void unknown_v40();
    virtual void unknown_v44();
    virtual void unknown_v48();
    virtual void unknown_v4c();
    virtual void unknown_v50();
    virtual void unknown_v54();
    virtual void unknown_v58();
    virtual void unknown_v5c();
    virtual void unknown_v60();
    virtual void unknown_v64();
    virtual void unknown_v68();
    virtual vector3df GetPosition() const;

    unsigned char unknown_04[0x28];
    PhysicAttributes *physicAttributes; // 0x2c
};

// Copies of vector::resize() that GCC made for a count of zero. Names inferred, at 0x41b664, 0x41b690 and 0x41b6b4.
void clearPositions(std::vector<vector3df, GameAllocator<vector3df> > &positions, const vector3df &value);
void clearColors(glitch::video::SColor value);
void clearIndexes(std::vector<unsigned short, GameAllocator<unsigned short> > &indexes, unsigned short value);

extern bool gDebugAStar;
extern float s_nodeCost[4][9];

static inline const float &min_(const float &a, const float &b) { return a < b ? a : b; }
static inline const float &max_(const float &a, const float &b) { return a < b ? b : a; }

static inline bool isOutside(const vector3df &position, const float &minimumX, const float &minimumY,
                             const float &maximumX, const float &maximumY)
{
    return minimumX > position.v[0] || position.v[0] > maximumX || minimumY > position.v[1] || position.v[1] > maximumY;
}

// Whether a triangle's height is nearer below the position than the best one so far.
static inline bool isNearer(float position, float height, float best)
{
    const float distance = position - height;
    if (!(distance >= -30.0f))
        return false;
    const float bestDistance = position - best;
    return distance < bestDistance || bestDistance < -1.0f;
}

// The copies that the inlined arguments leave decide the registers of the vectors below.
static inline vector3df copyOf(const vector3df value) { return value; }

static inline vector3df cornerPosition(const TriangleUID &triangle, int corner)
{
    const HeightmapVertex &vertex = triangle.getSegment().vertices[triangle.getTriangle().vertices[corner]];
    return vector3df(vertex.x * 4, vertex.y * 4, vertex.z);
}

// Starts a new search: the marks of the earlier ones no longer count.
static inline void nextSearch()
{
    const int next = static_cast<unsigned short>(s_currentUsed + 1);
    s_currentUsed = next;
    if (next >= 1024)
        s_currentUsed = 0;
}

// One of the triangles that touch the given one only at a corner.
static inline const TriangleUID &getCorner(const TriangleUID &triangle, int index)
{
    const HeightmapTriangle &data = triangle.getTriangle();
    const TriangleUID *const corners =
        data.cornerNeighborCount ? &gPhysicMgr.cornerNeighbors[data.firstCornerNeighbor] : 0;
    return corners[index];
}

// The form was chosen for its branch probability and is not proven: with the results written out GCC takes both as
// equally likely at the caller, while it expects a plain comparison to fail.
static inline bool isInLayer(const TriangleUID &triangle, int material)
{
    if (triangle.getLayerIndex() != triangle.getSegment().materials[material])
        return false;
    return true;
}

// Chosen for its branch probability as well, and not proven: the written out results make both cases equally likely.
static inline bool usesLanes(int mode)
{
    if (mode == 1)
        return true;
    return false;
}

// The meaning of PhysicAttributes::unknown_85 is open. While it is set, the lane rules count only with ignoreLanes.
// That the mode is tested here again, after usesLanes(), was chosen for the branch probabilities and is not proven. GCC
// removes the second test, but the block behind it gets the frequency that it has in retail.
static inline bool checksLanes(int mode, bool unknown_85, bool ignoreLanes)
{
    return mode == 1 && (!unknown_85 || ignoreLanes);
}

// Searches the cheapest way over the triangles of the height map. Returns the last closed node on success.
AStarList::reverse_iterator PhysicAttributes::RunAStar(AStarList &open, AStarList &closed, TriangleUID &,
                                                       TriangleUID &goal, vector3df target, int mode,
                                                       bool ignoreLanes, bool leaveRoad, int maximum)
{
    std::_List_iterator<AStarNode> lowest;
    AStarList::reverse_iterator result = closed.rend();
    int costs = 0;
    if (unknown_85)
        costs = (!ignoreLanes) * 2;
    costs += mode;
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
                if (!last.isValid() || !last.getLayer().hasIntersections || isInLayer(last, 0))
                    found = true;
            }
        } else {
            if (current.triangle == goal)
                found = true;
            else if (s_nodeCost[mode][FindMaterialID(current.triangle)] != 500.0f)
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
                next = getCorner(current.triangle, i - 3);
                if (next.isUnknown_00())
                    if (!isInLayer(next, 6))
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
            if (usesLanes(mode)) {
                if (checksLanes(mode, unknown_85, ignoreLanes)) {
                    if (i < 3 && current.triangle.getLayer().hasIntersections) {
                        if (current.triangle.getTriangle().wrongWay.unknown_0 == i + 1)
                            continue;
                        if (!current.triangle.isIntersection())
                            if (current.triangle.getTriangle().wrongWay.firstLaneCount == i + 1)
                                continue;
                        if (next.isIntersection() && !ignoreLanes) {
                            turns = current.turns + 1;
                            if (turns > 5)
                                cost = 1000;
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

// Finds a way from the start to the goal and stores its triangles. When the goal is away from the roads, a search back
// from the goal finds the nearest road first.
bool PhysicAttributes::ComputeShortestPath(int info, int mode, const vector3df *start, LevelObject *startObject,
                                           TriangleUID *startTriangle, const vector3df *goal,
                                           LevelObject *goalObject, TriangleUID *goalTriangle, bool,
                                           bool ignoreLanes, int maximum)
{
    AStarList closed;
    AStarList open;
    AStarList reverseClosed;
    AStarList reverseOpen;
    vector3df from(0.0f, 0.0f, 0.0f);
    vector3df to(0.0f, 0.0f, 0.0f);
    float height;
    TriangleUID first;
    TriangleUID last;
    unknown_85 = true;

    if (startObject) {
        first = startObject->physicAttributes->m_infos[0].triangle;
        if (!first.isValid()) {
            glf::Console::Println("WARNING: start tri for A* invalid\n");
            return false;
        }
        from = startObject->GetPosition();
    } else if (startTriangle) {
        first = *startTriangle;
        if (!first.isValid()) {
            glf::Console::Println("WARNING: start tri for A* invalid\n");
            return false;
        }
        from = GetTriCenter(first);
    } else if (start) {
        from = *start;
        first = GetTriangleFromPos(from, height);
        if (!first.isValid()) {
            glf::Console::Println("WARNING: start point for A* outside graph (POS: %f %f)\n", from.v[0], from.v[1]);
            return false;
        }
        vector3df a(0.0f, 0.0f, 0.0f);
        vector3df b(0.0f, 0.0f, 0.0f);
        vector3df c(0.0f, 0.0f, 0.0f);
        for (int i = 0; i < first.getTriangle().cornerNeighborCount; ++i) {
            const HeightmapTriangle &triangle = first.getTriangle();
            const TriangleUID *const corners =
                triangle.cornerNeighborCount ? &gPhysicMgr.cornerNeighbors[triangle.firstCornerNeighbor] : 0;
            const TriangleUID &next = corners[i];
            next.getHeightmapPositions(a, b, c);
            const float minimumX = min_(min_(c.v[0], b.v[0]), a.v[0]);
            const float minimumY = min_(min_(c.v[1], b.v[1]), a.v[1]);
            const float maximumX = max_(a.v[0], max_(b.v[0], c.v[0]));
            const float maximumY = max_(a.v[1], max_(b.v[1], c.v[1]));
            if (isOutside(from, minimumX, minimumY, maximumX, maximumY))
                continue;
            const vector3df pa = copyOf(from - a);
            const vector3df pb = copyOf(from - b);
            const vector3df pc = copyOf(from - c);
            const vector3df ab = copyOf(b - a);
            const vector3df bc = copyOf(c - b);
            const vector3df ca = copyOf(a - c);
            if (pa.v[1] * ab.v[0] - pa.v[0] * ab.v[1] < 0.0f || pb.v[1] * bc.v[0] - pb.v[0] * bc.v[1] < 0.0f
                || pc.v[1] * ca.v[0] - pc.v[0] * ca.v[1] < 0.0f)
                continue;
            const float area = ab.v[0] * -ca.v[1] + ab.v[1] * ca.v[0];
            const float inverse = 1.0f / area;
            const float u = ((from.v[0] - b.v[0]) * (b.v[1] - c.v[1]) - (b.v[0] - c.v[0]) * (from.v[1] - b.v[1])) * inverse;
            const float v = ((from.v[0] - c.v[0]) * (c.v[1] - a.v[1]) - (c.v[0] - a.v[0]) * (from.v[1] - c.v[1])) * inverse;
            const float nextHeight = a.v[2] + v * ab.v[2] - (1.0f - v - u) * ca.v[2];
            if (isNearer(from.v[2], nextHeight, height)) {
                height = nextHeight;
                first = next;
            }
        }
    } else {
        glf::Console::Println("Error : pathfinding request was made without start\n");
    }

    if (goalObject) {
        last = goalObject->physicAttributes->m_infos[0].triangle;
        m_pathTarget = goalObject->GetPosition();
        if (!last.isValid()) {
            glf::Console::Println("WARNING: end tri for A* invalid\n");
            return false;
        }
        to = goalObject->GetPosition();
    } else if (goalTriangle) {
        last = *goalTriangle;
        if (!last.isValid()) {
            glf::Console::Println("WARNING: end tri for A* invalid\n");
            return false;
        }
        m_pathTarget = GetTriCenter(last);
        to = m_pathTarget;
        unknown_85 = false;
    } else if (goal) {
        to = *goal;
        last = GetTriangleFromPos(to, height);
        if (!last.isValid()) {
            glf::Console::Println("WARNING: destination point for A* outside graph (POS: %f %f)\n", to.v[0], to.v[1]);
            return false;
        }
        vector3df a(0.0f, 0.0f, 0.0f);
        vector3df b(0.0f, 0.0f, 0.0f);
        vector3df c(0.0f, 0.0f, 0.0f);
        for (int i = 0; i < last.getTriangle().cornerNeighborCount; ++i) {
            const HeightmapTriangle &triangle = last.getTriangle();
            const TriangleUID *const corners =
                triangle.cornerNeighborCount ? &gPhysicMgr.cornerNeighbors[triangle.firstCornerNeighbor] : 0;
            const TriangleUID next = corners[i];
            next.getHeightmapPositions(a, b, c);
            const float minimumX = min_(min_(c.v[0], b.v[0]), a.v[0]);
            const float minimumY = min_(min_(c.v[1], b.v[1]), a.v[1]);
            const float maximumX = max_(a.v[0], max_(b.v[0], c.v[0]));
            const float maximumY = max_(a.v[1], max_(b.v[1], c.v[1]));
            if (isOutside(to, minimumX, minimumY, maximumX, maximumY))
                continue;
            const vector3df pa = copyOf(to - a);
            const vector3df pb = copyOf(to - b);
            const vector3df pc = copyOf(to - c);
            const vector3df ab = copyOf(b - a);
            const vector3df bc = copyOf(c - b);
            const vector3df ca = copyOf(a - c);
            if (pa.v[1] * ab.v[0] - pa.v[0] * ab.v[1] < 0.0f || pb.v[1] * bc.v[0] - pb.v[0] * bc.v[1] < 0.0f
                || pc.v[1] * ca.v[0] - pc.v[0] * ca.v[1] < 0.0f)
                continue;
            const float area = ab.v[0] * -ca.v[1] + ab.v[1] * ca.v[0];
            if (area == 0.0f)
                continue;
            const float inverse = 1.0f / area;
            const float u = ((to.v[0] - b.v[0]) * (b.v[1] - c.v[1]) - (b.v[0] - c.v[0]) * (to.v[1] - b.v[1])) * inverse;
            const float v = ((to.v[0] - c.v[0]) * (c.v[1] - a.v[1]) - (c.v[0] - a.v[0]) * (to.v[1] - c.v[1])) * inverse;
            const float nextHeight = a.v[2] + v * ab.v[2] - (1.0f - v - u) * ca.v[2];
            if (isNearer(to.v[2], nextHeight, height)) {
                last = next;
                height = nextHeight;
            }
        }
        m_pathTarget = to;
    } else {
        glf::Console::Println("Error : pathfinding request was made without destination\n");
    }

    if (unknown_85 && !ignoreLanes) {
        if (m_pathTargetTriangle == last)
            return true;
        m_pathTargetTriangle = last;
        if (m_pathTargetTriangle.getNeighborsFlag()->unknown_0
            && !m_infos[info].triangle.getNeighborsFlag()->unknown_0) {
            glf::Console::Println("Warning:  No path found because destination is on an island and start is not\n");
            return false;
        }
    }

    unknown_60 = 0.0f;
    unknown_6c = 0.0f;
    unknown_68 = 0.0f;
    unknown_74 = 0.0f;
    unknown_70 = 0.0f;
    unknown_64 = false;
    unknown_65 = false;
    unknown_66 = false;
    unknown_84 = false;
    nextSearch();
    open.push_back(AStarNode(first, 0, 0.0f, fabsf(from.v[0] - to.v[0]) + fabsf(from.v[1] - to.v[1]), 0, 0, 0));

    AStarList::reverse_iterator reverseResult = reverseClosed.rend();
    bool leavesRoad = false;
    if (s_nodeCost[mode][FindMaterialID(last)] == 500.0f) {
        leavesRoad = true;
        reverseOpen.push_back(AStarNode(last, 0, 0.0f, AStarHeuristic(to, from) * 10.0f, 0, 0, 0));
        reverseResult = RunAStar(reverseOpen, reverseClosed, last, first, from, mode, ignoreLanes, true, maximum);
        nextSearch();
    }
    AStarList::reverse_iterator result = closed.rend();
    if (leavesRoad) {
        if (reverseResult != reverseClosed.rend()) {
            TriangleUID &road = reverseResult->triangle;
            result = RunAStar(open, closed, first, road, GetTriCenter(road), mode, ignoreLanes, false, maximum);
        } else {
            glf::Console::Println("Warning:  No path found in reverse search\n");
        }
    } else {
        result = RunAStar(open, closed, first, last, to, mode, ignoreLanes, false, maximum);
    }

    if (gDebugAStar) {
        glf::Console::Println("PathfindingStats: ClosedList size: %d OpenList size: %d\n", closed.size(), open.size());
        glf::Console::Println("PathfindingStats: ClosedListFromEndToStart size: %d OpenListFromEndToStart size: %d\n",
                              reverseClosed.size(), reverseOpen.size());
        clearPositions(GS3DStuff::BufferedLinePositions, vector3df());
        clearColors(glitch::video::SColor());
        clearIndexes(GS3DStuff::BufferedLineIndexes, 0);
        for (AStarList::iterator node = closed.begin(); node != closed.end(); ++node) {
            GS3DStuff::draw3DLineBuffered(cornerPosition(node->triangle, 0), cornerPosition(node->triangle, 1),
                                          glitch::video::SColor(0, 0, 255, 255));
            GS3DStuff::draw3DLineBuffered(cornerPosition(node->triangle, 1), cornerPosition(node->triangle, 2),
                                          glitch::video::SColor(0, 0, 255, 255));
            GS3DStuff::draw3DLineBuffered(cornerPosition(node->triangle, 2), cornerPosition(node->triangle, 0),
                                          glitch::video::SColor(0, 0, 255, 255));
        }
        for (AStarList::iterator node = reverseClosed.begin(); node != reverseClosed.end(); ++node) {
            GS3DStuff::draw3DLineBuffered(cornerPosition(node->triangle, 0), cornerPosition(node->triangle, 1),
                                          glitch::video::SColor(255, 0, 0, 255));
            GS3DStuff::draw3DLineBuffered(cornerPosition(node->triangle, 1), cornerPosition(node->triangle, 2),
                                          glitch::video::SColor(255, 0, 0, 255));
            GS3DStuff::draw3DLineBuffered(cornerPosition(node->triangle, 2), cornerPosition(node->triangle, 0),
                                          glitch::video::SColor(255, 0, 0, 255));
        }
    }

    m_pathIndex = 0;
    m_pathLength = 0;
    m_path.clear();
    m_pathDirections.clear();
    if (result != closed.rend()) {
        const AStarNode &found = *result.operator->();
        m_pathLength = 1;
        m_path.insert(m_path.begin(), found.triangle);
        unsigned short edge = found.edge;
        for (AStarNode *node = found.parent; node; node = node->parent) {
            ++m_pathLength;
            m_path.insert(m_path.begin(), node->triangle);
            m_pathDirections.insert(m_pathDirections.begin(), edge);
            edge = node->edge;
        }
        if (reverseResult != reverseClosed.rend()) {
            for (AStarNode *node = reverseResult->parent; node; node = node->parent) {
                ++m_pathLength;
                m_path.push_back(node->triangle);
                m_pathDirections.push_back(3);
            }
        }
    } else {
        glf::Console::Println("Warning:  No path found\n");
    }
    return true;
}
