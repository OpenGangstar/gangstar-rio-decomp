// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Not matching: 7064 bytes, retail 7000. Sections, by retail offset:
//   0x000 lists, position and triangle of the objects     different, 28 of 81 instructions
//   0x144 resets the path, first node, search back        different, 20 of 168 instructions
//   0x3e4 forward search, sizes of the lists              different, 29 of 123 instructions
//   0x5d0 draws the closed triangles                      same shape, other registers
//   0x978 draws those of the search back                  same shape, other registers
//   0xd3c stores the path                                 different, 34 of 145 instructions
//   0xf80 frees the lists, search without a road          different, 13 of 65 instructions
//   0x1084 triangles that the caller gives, islands       different, 39 of 91 instructions
//   0x11f0 triangle at the goal position                  different, 58 of 296 instructions
//   0x1690 triangle at the start position                 different, 47 of 264 instructions
//   0x1ab0 messages                                       different, 16 of 42 instructions
// Tried: the order of the lists and of the two triangles, one color for each line (retail's order of the bytes), the order
// of the two clears, both orders of the comparison of the goals, the marker for the search back as a value and as a branch.
void *CustomAlloc(unsigned int size);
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

extern bool gDebugAStar;
extern float s_nodeCost[4][9];

static inline const float &min_(const float &a, const float &b) { return a < b ? a : b; }
static inline const float &max_(const float &a, const float &b) { return a < b ? b : a; }

// The height of a triangle at a position, when the position lies inside it.
static inline bool getHeightInTriangle(const vector3df &position, const vector3df &a, const vector3df &b,
                                       const vector3df &c, bool testArea, float &height)
{
    const float minimumX = min_(min_(c.X, b.X), a.X);
    const float minimumY = min_(min_(c.Y, b.Y), a.Y);
    const float maximumX = max_(a.X, max_(b.X, c.X));
    const float maximumY = max_(a.Y, max_(b.Y, c.Y));
    if (position.X < minimumX || position.X > maximumX || position.Y < minimumY || position.Y > maximumY)
        return false;
    vector3df pa, pb, pc, ab, bc, ca;
    pa = position - a;
    pb = position - b;
    pc = position - c;
    ab = b - a;
    bc = c - b;
    ca = a - c;
    if (pa.Y * ab.X - pa.X * ab.Y < 0.0f || pb.Y * bc.X - pb.X * bc.Y < 0.0f || pc.Y * ca.X - pc.X * ca.Y < 0.0f)
        return false;
    const float area = ab.X * -ca.Y + ab.Y * ca.X;
    if (testArea && area == 0.0f)
        return false;
    const float inverse = 1.0f / area;
    const float u = ((position.X - b.X) * (b.Y - c.Y) - (b.X - c.X) * (position.Y - b.Y)) * inverse;
    const float v = ((position.X - c.X) * (c.Y - a.Y) - (c.X - a.X) * (position.Y - c.Y)) * inverse;
    height = a.Z + v * ab.Z - (1.0f - v - u) * ca.Z;
    return true;
}

static inline vector3df cornerPosition(const TriangleUID &triangle, int corner)
{
    const HeightmapVertex &vertex = triangle.getSegment().vertices[triangle.getTriangle().vertices[corner]];
    return vector3df(vertex.x * 4, vertex.y * 4, vertex.z);
}

// Starts a new search: the marks of the earlier ones no longer count.
static inline void nextSearch()
{
    ++s_currentUsed;
    if (s_currentUsed >= 1024)
        s_currentUsed = 0;
}

// Finds a way from the start to the goal and stores its triangles. When the goal is away from the roads, a search back
// from the goal finds the nearest road first.
bool PhysicAttributes::ComputeShortestPath(int info, int mode, const vector3df *start, LevelObject *startObject,
                                           TriangleUID *startTriangle, const vector3df *goal,
                                           LevelObject *goalObject, TriangleUID *goalTriangle, bool,
                                           bool ignoreLanes, int maximum)
{
    vector3df from(0.0f, 0.0f, 0.0f);
    vector3df to(0.0f, 0.0f, 0.0f);
    TriangleUID last;
    TriangleUID first;
    AStarList closed;
    AStarList open;
    AStarList reverseClosed;
    AStarList reverseOpen;
    float height;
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
            float nextHeight;
            if (!getHeightInTriangle(from, a, b, c, false, nextHeight))
                continue;
            const float distance = from.Z - nextHeight;
            if (!(distance >= -30.0f))
                continue;
            const float best = from.Z - height;
            if (distance < best || best < -1.0f) {
                first = next;
                height = nextHeight;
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
        to = GetTriCenter(last);
        m_pathTarget = to;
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
            float nextHeight;
            if (!getHeightInTriangle(to, a, b, c, true, nextHeight))
                continue;
            const float distance = to.Z - nextHeight;
            if (!(distance >= -30.0f))
                continue;
            const float best = to.Z - height;
            if (distance < best || best < -1.0f) {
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

    unknown_70 = 0.0f;
    unknown_60 = 0.0f;
    unknown_6c = 0.0f;
    unknown_68 = 0.0f;
    unknown_74 = 0.0f;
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
        GS3DStuff::BufferedLinePositions.resize(0);
        GS3DStuff::BufferedLineColor.resize(0);
        GS3DStuff::BufferedLineIndexes.resize(0);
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

    m_pathLength = 0;
    m_pathIndex = 0;
    m_path.clear();
    m_pathDirections.clear();
    if (result == closed.rend()) {
        glf::Console::Println("Warning:  No path found\n");
        return true;
    }
    m_pathLength = 1;
    m_path.push_back(result->triangle);
    unsigned short edge = result->edge;
    for (AStarNode *node = result->parent; node; node = node->parent) {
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
    return true;
}
