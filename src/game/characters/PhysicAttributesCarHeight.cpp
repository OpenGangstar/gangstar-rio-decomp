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
        const bool outsideX = position.X > box.MaxEdge.X || position.X < box.MinEdge.X;
        if (!outsideX) {
            const bool outsideY = position.Y > box.MaxEdge.Y || position.Y < box.MinEdge.Y;
            if (!outsideY) {
                const glitch::core::line3d<float> line(vector3df(position.X, position.Y, height),
                                                       vector3df(position.X, position.Y, maxHeight - 100.0f));
                float distance;
                vector3df point(0.0f, 0.0f, 0.0f);
                if (vehicle->collisionMesh.intersectLine(line, distance, point, 0))
                    return highest(point.Z, -999999.0f);
            }
        }
    }
    return -999999.0f;
}
