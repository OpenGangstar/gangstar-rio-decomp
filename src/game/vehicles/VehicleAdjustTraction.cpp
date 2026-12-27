// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Removes part of the sideways speed of a wheel body. The components are read y first:
// that order gives the operand order of the retail multiplications.

#include "Vehicle.h"

void Vehicle::_adjustTraction(b2Body *body, float amount)
{
    const float velocityY = body->GetLinearVelocity().y;
    const float velocityX = body->GetLinearVelocity().x;
    const float axisY = body->axisX.y;
    const float axisX = body->axisX.x;
    const float speed = axisX * velocityX + axisY * velocityY;
    const float slide = amount * speed;
    body->SetLinearVelocity(b2Vec2(velocityX - slide * axisX, velocityY - axisY * slide));
}
