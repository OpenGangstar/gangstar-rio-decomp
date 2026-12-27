// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Vehicle::getCollisionRect matches with the default inlining limits; Vehicle.cpp needs lower ones.

#include "Vehicle.h"

void Vehicle::getCollisionRect(vector3df *corners, float margin)
{
    if (!isEnabled())
        return;
    b2Vec2 points[4];
    for (b2Fixture *fixture = body->fixtures; fixture; fixture = fixture->next) {
        if (fixture->shape->type != 1 || fixture->sensor)
            continue;
        for (int i = 0; i < 4; ++i) {
            points[i] = body->GetWorldPoint(static_cast<const b2PolygonShape *>(fixture->shape)->vertices[i]);
            points[i].x *= 100.0f;
            points[i].y *= 100.0f;
        }
    }
    corners[0] = vector3df(points[0].x, points[0].y, 0.0f);
    corners[1] = vector3df(points[1].x, points[1].y, 0.0f);
    corners[2] = vector3df(points[2].x, points[2].y, 0.0f);
    corners[3] = vector3df(points[3].x, points[3].y, 0.0f);
    const vector3df right = LevelObject::GetRight();
    const vector3df front = LevelObject::GetFront();
    corners[0] += front * margin * 3.0f;
    corners[0] += right * margin;
    corners[1] += front * margin * 3.0f;
    corners[1] -= right * margin;
    corners[2] -= front * margin * 3.0f;
    corners[2] -= right * margin;
    corners[3] -= front * margin * 3.0f;
    corners[3] += right * margin;
}
