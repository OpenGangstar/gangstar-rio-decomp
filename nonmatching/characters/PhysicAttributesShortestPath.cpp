// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Not matching: 7000 bytes as in retail, 100 words differ. 27 attempts. Sections, by retail offset (order of instructions compared, registers and
// stack offsets ignored):
//   0x000 lists, position and triangle of the objects     same shape
//   0x0d0 resets the path, first node, search back        same shape
//   0x3e4 forward search, sizes of the lists              same shape
//   0x5d0 draws the closed triangles                      same shape
//   0x978 draws those of the search back                  same shape
//   0xd3c stores the path                                 same shape; r8 and sl exchanged at 0xe90
//   0xf80 frees the lists, search without a road          same shape
//   0x1084 triangles that the caller gives, islands       the given start triangle follows the islands, retail has it first
//   0x11f0 triangle at the goal position                  same shape
//   0x1690 triangle at the start position                 same shape
//   0x1ab0 messages                                       same shape
// What decided the shape: the list has the layers of the original library (base class, allocator, comparison through
// base()); the height test is written out in both corner loops; insert() at begin() instead of push_back(); the three
// parts of the triangles are compared in the test itself, because operator==() gives the block of the islands a
// frequency of 38 where retail's block order needs about 100.
// Open: the block that compares the triangles has key 128 and a predecessor that ends a trace, so GCC places it before the given
// start triangle (key 135). Advancing the search counter in a helper or in the function itself gives the same code.
// Round 11, four attempts: the lists are declared before the positions and triangles, which settles the first section and the
// copy at 0x16a0. Without effect: other orders, named conditions for the islands, other ways to read the found node.
// Round 15, six attempts (288 forms and two dumps): the path is stored in the branch for success and the warning stands in
// the else branch. Then no label lies between the test and the use of the found node, and the extra load is gone.
// Only the place of the given start triangle (18 instructions) and the exchanged registers are left. The edge from the
// ignoreLanes test to the reset of the path has frequency 127, and GCC continues a trace only from 180. A call in the
// block that compares the triangles would give 181. A helper marked as used gives retail's order of the blocks, but at
// frequency 0.08 of the entry it is not expanded (6932 bytes).
// Tried without effect: the comparison in a helper, static or marked as used, and an accessor for the unknown_85 test.
#define PHYSIC_LIBRARY_LIST
#define PHYSIC_VECTOR_OPERATORS_CALLED
#include "../../src/game/characters/PhysicAttributes.h"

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

static inline bool isOutside(const vector3df &position, float minimumX, float minimumY, float maximumX, float maximumY)
{
    return minimumX > position.X || position.X > maximumX || minimumY > position.Y || position.Y > maximumY;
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
            glf::Console::Println("WARNING: start point for A* outside graph (POS: %f %f)\n", from.X, from.Y);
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
            const float minimumX = min_(min_(c.X, b.X), a.X);
            const float minimumY = min_(min_(c.Y, b.Y), a.Y);
            const float maximumX = max_(a.X, max_(b.X, c.X));
            const float maximumY = max_(a.Y, max_(b.Y, c.Y));
            if (isOutside(from, minimumX, minimumY, maximumX, maximumY))
                continue;
            const vector3df pa = copyOf(from - a);
            const vector3df pb = copyOf(from - b);
            const vector3df pc = copyOf(from - c);
            const vector3df ab = copyOf(b - a);
            const vector3df bc = copyOf(c - b);
            const vector3df ca = copyOf(a - c);
            if (pa.Y * ab.X - pa.X * ab.Y < 0.0f || pb.Y * bc.X - pb.X * bc.Y < 0.0f
                || pc.Y * ca.X - pc.X * ca.Y < 0.0f)
                continue;
            const float area = ab.X * -ca.Y + ab.Y * ca.X;
            const float inverse = 1.0f / area;
            const float u = ((from.X - b.X) * (b.Y - c.Y) - (b.X - c.X) * (from.Y - b.Y)) * inverse;
            const float v = ((from.X - c.X) * (c.Y - a.Y) - (c.X - a.X) * (from.Y - c.Y)) * inverse;
            const float nextHeight = a.Z + v * ab.Z - (1.0f - v - u) * ca.Z;
            if (isNearer(from.Z, nextHeight, height)) {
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
            glf::Console::Println("WARNING: destination point for A* outside graph (POS: %f %f)\n", to.X, to.Y);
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
            const float minimumX = min_(min_(c.X, b.X), a.X);
            const float minimumY = min_(min_(c.Y, b.Y), a.Y);
            const float maximumX = max_(a.X, max_(b.X, c.X));
            const float maximumY = max_(a.Y, max_(b.Y, c.Y));
            if (isOutside(to, minimumX, minimumY, maximumX, maximumY))
                continue;
            const vector3df pa = copyOf(to - a);
            const vector3df pb = copyOf(to - b);
            const vector3df pc = copyOf(to - c);
            const vector3df ab = copyOf(b - a);
            const vector3df bc = copyOf(c - b);
            const vector3df ca = copyOf(a - c);
            if (pa.Y * ab.X - pa.X * ab.Y < 0.0f || pb.Y * bc.X - pb.X * bc.Y < 0.0f
                || pc.Y * ca.X - pc.X * ca.Y < 0.0f)
                continue;
            const float area = ab.X * -ca.Y + ab.Y * ca.X;
            if (area == 0.0f)
                continue;
            const float inverse = 1.0f / area;
            const float u = ((to.X - b.X) * (b.Y - c.Y) - (b.X - c.X) * (to.Y - b.Y)) * inverse;
            const float v = ((to.X - c.X) * (c.Y - a.Y) - (c.X - a.X) * (to.Y - c.Y)) * inverse;
            const float nextHeight = a.Z + v * ab.Z - (1.0f - v - u) * ca.Z;
            if (isNearer(to.Z, nextHeight, height)) {
                last = next;
                height = nextHeight;
            }
        }
        m_pathTarget = to;
    } else {
        glf::Console::Println("Error : pathfinding request was made without destination\n");
    }

    if (unknown_85 && !ignoreLanes) {
        const TriangleUID &previous = m_pathTargetTriangle;
        const TriangleUID &next = last;
        if (previous.m_segment == next.m_segment && previous.m_layer == next.m_layer
            && previous.m_triangle == next.m_triangle)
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
    open.push_back(AStarNode(first, 0, 0.0f, fabsf(from.X - to.X) + fabsf(from.Y - to.Y), 0, 0, 0));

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
