// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "PhysicAttributes.h"

extern vector3df s_start;
extern vector3df s_dir;
extern vector3df s_intersection;
extern vector3df s_currentA;
extern vector3df s_currentB;
extern vector3df s_currentC;
extern float s_currentT;
extern bool s_doHeightmapCollisionTest;

bool intersectRayTriangle(const vector3df &origin, const vector3df &direction, const vector3df *triangle, float &distance,
                          vector3df &intersection);

// Retail calls this function where the use counter is restored and expands it in the other places. "used" is a stand-in for
// another caller in the original file: it keeps GCC from expanding the accessor before it estimates the branches.
inline __attribute__((used)) NeighborsFlag *TriangleUID::getNeighborsFlag() const
{
    return &gPhysicMgr.neighborsFlags[getTriangle().neighborsFlag];
}

// The names of these three helpers are inferred.
static inline bool isSolid(const NeighborsFlag &flags) { return flags.unknown_1 && !flags.unknown_2; }

static inline const TriangleUID &getItem(const TriangleUID *list, const unsigned int &index) { return list[index]; }

// The early return matters: it gives the test of the height map flag GCC's estimate of 29 percent, which decides the registers
// of the loop in TraverseKDTree.
static inline bool isTested(const TriangleUID &triangle)
{
    if (!s_doHeightmapCollisionTest) {
        if (!isSolid(*triangle.getNeighborsFlag()))
            return false;
    }
    return true;
}

// Finds the nearest triangle that the current ray meets between the two distances.
bool PhysicAttributes::TraverseKDTree(KDTreeNode *node, float from, float to)
{
    if (node->isInner) {
        const float origin = (&s_start.X)[node->axis];
        const float slope = (&s_dir.X)[node->axis];
        if (origin + slope * from > node->split) {
            if (node->split < origin + slope * to)
                return TraverseKDTree(node->right, from, to);
            const float crossing = (node->split - origin) / slope;
            if (TraverseKDTree(node->right, from, crossing))
                return true;
            return TraverseKDTree(node->left, crossing, to);
        } else {
            if (node->split >= origin + slope * to)
                return TraverseKDTree(node->left, from, to);
            const float crossing = (node->split - origin) / slope;
            if (TraverseKDTree(node->left, from, crossing))
                return true;
            return TraverseKDTree(node->right, crossing, to);
        }
    }
    const unsigned int count = node->triangleCount;
    const TriangleUID *const triangles = &s_kdTreeTriangles[node->firstTriangle];
    bool found = false;
    for (unsigned int i = 0; i < count; ++i) {
        const TriangleUID triangle = getItem(triangles, i);
        if (!isTested(triangle))
            continue;
        const unsigned short previous = triangle.getNeighborsFlag()->lastUsed;
        if (previous != s_currentUsed) {
            triangle.getNeighborsFlag()->lastUsed = s_currentUsed;
            vector3df points[3];
            triangle.getHeightmapPositions(points[0], points[1], points[2]);
            float distance = 1.0f;
            vector3df intersection;
            if (intersectRayTriangle(s_start, s_dir, points, distance, intersection)) {
                if (distance > 0.0f && distance < s_currentT) {
                    if (distance > from && distance < to) {
                        s_currentT = distance;
                        s_currentA = points[0];
                        s_currentB = points[1];
                        s_currentC = points[2];
                        s_intersection = intersection;
                        found = true;
                    } else {
                        triangle.getNeighborsFlag()->lastUsed = previous;
                    }
                }
            }
        }
    }
    return found;
}
