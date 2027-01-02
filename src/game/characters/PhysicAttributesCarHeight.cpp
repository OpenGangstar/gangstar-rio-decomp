// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "PhysicAttributes.h"

static inline float highest(float a, float b)
{
    return a > b ? a : b;
}

// Height of a vehicle's roof under the position, or -999999 beside the vehicle.
// The box is a copy, assigned after its construction, and the end points of the line are built as vectors: both decide
// retail's registers.
float PhysicAttributes::getCarHeight(const vector3df &position, float height, Vehicle *vehicle, float maxHeight)
{
    if (vehicle->collision) {
        aabbox3df box;
        box = vehicle->collisionMesh.getAABB();
        const bool outsideX = position.v[0] > box.MaxEdge.v[0] || position.v[0] < box.MinEdge.v[0];
        if (!outsideX) {
            const bool outsideY = position.v[1] > box.MaxEdge.v[1] || position.v[1] < box.MinEdge.v[1];
            if (!outsideY) {
                const glitch::core::line3d<float> line(vector3df(position.v[0], position.v[1], height),
                                                       vector3df(position.v[0], position.v[1], maxHeight - 100.0f));
                float distance;
                vector3df point(0.0f, 0.0f, 0.0f);
                if (vehicle->collisionMesh.intersectLine(line, distance, point, 0))
                    return highest(point.v[2], -999999.0f);
            }
        }
    }
    return -999999.0f;
}
