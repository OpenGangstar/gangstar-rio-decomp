// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Draws the path that the character follows: a circle at each waypoint, a line
// from the first to the second, and one that closes a loop.
#include "CharacterInternal.h"

void Character::debugFollowPath()
{
    if (!path)
        return;
    Vector3 position;
    Vector3 last;
    Vector3 next;
    for (int i = 0; i < path->getWaypointCount(); ++i) {
        glitch::video::SColor color;
        if (i == waypoint)
            color.set(255, 255, 0, 0);
        else
            color.set(255, 255, 255, 255);
        path->getWaypoint(i, position);
        position.Z += 200.0f;
        GS3DStuff::drawCircle(position, 100.0f, 360, color);
        if (i == 0) {
            GS3DStuff::drawCircle(position, 10.0f, 360, color);
            if (!reversePath) {
                if (i + 1 < path->getWaypointCount()) {
                    path->getWaypoint(i + 1, next);
                    next.Z += 200.0f;
                    GS3DStuff::drawLine(position, next, 0.0f, color);
                }
            }
        }
    }
    if (loopPath && !unknown_91d) {
        path->getWaypoint(0, last);
        path->getWaypoint(path->getWaypointCount() - 1, next);
        GS3DStuff::drawLine(last, next, 200.0f, glitch::video::SColor(255, 255, 255, 255));
    }
}
