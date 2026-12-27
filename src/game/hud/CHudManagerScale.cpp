// FLAGS: -O3 -fstack-protector -fno-strict-aliasing -fsigned-char
#include "CHudManager.h"

// Sets the scale of all sprites that are drawn from now on.
void CHudManager::ScaleMe(float x, float y)
{
    scale.X = x;
    scale.Y = y;
    SpriteTransform transform;
    transform.makeIdentity();
    transform.setScale(scale);
    ASprite::s_global_transform = transform;
}
