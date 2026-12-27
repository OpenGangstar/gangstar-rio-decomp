// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-tree-vrp
#include "../../src/game/characters/PhysicAttributes.h"

// Not matching: only the VFP register numbers differ; retail holds b.X in s12 and b.Y in s14; 18 of 68 words.
bool PhysicAttributes::SegmentsIntersect(const vector3df &a, const vector3df &b, const vector3df &c,
                                         const vector3df &d)
{
    const bool firstIsPoint = a.X == b.X && a.Y == b.Y;
    if (firstIsPoint)
        return false;
    const bool secondIsPoint = c.X == d.X && c.Y == d.Y;
    if (secondIsPoint)
        return false;
    const float denominator = (d.Y - c.Y) * (b.X - a.X) - (d.X - c.X) * (b.Y - a.Y);
    const float numeratorA = (d.X - c.X) * (a.Y - c.Y) - (d.Y - c.Y) * (a.X - c.X);
    const float numeratorB = (b.X - a.X) * (a.Y - c.Y) - (b.Y - a.Y) * (a.X - c.X);
    if (denominator != 0.0f) {
        const float u = numeratorA / denominator;
        const float v = numeratorB / denominator;
        return u >= 0.0f && u <= 1.0f && v >= 0.0f && v <= 1.0f;
    }
    return numeratorA == 0.0f && numeratorB == 0.0f;
}

static inline float highest(float a, float b)
{
    return a > b ? a : b;
}

// Not matching: retail holds the minimum Y in s13 and the maximum Y in s12, this swaps them; 4 of 65 words.
float PhysicAttributes::getCarHeight(const vector3df &position, float height, Vehicle *vehicle, float maxHeight)
{
    if (vehicle->collision) {
        const CollisionMesh &mesh = vehicle->collisionMesh;
        const aabbox3df &box = mesh.getAABB();
        const float minX = box.MinEdge.X;
        const float minY = box.MinEdge.Y;
        const float maxX = box.MaxEdge.X;
        const float maxY = box.MaxEdge.Y;
        const float x = position.X;
        bool outside = x > maxX || x < minX;
        if (!outside) {
            const float y = position.Y;
            outside = y > maxY || y < minY;
        }
        if (!outside) {
            const float bottom = maxHeight - 100.0f;
            const glitch::core::line3d<float> line(x, position.Y, height, x, position.Y, bottom);
            float distance;
            vector3df point(0.0f, 0.0f, 0.0f);
            if (mesh.intersectLine(line, distance, point, 0))
                return highest(point.Z, -999999.0f);
        }
    }
    return -999999.0f;
}
