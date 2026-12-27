// FLAGS: -O3 -fstack-protector -fno-strict-aliasing -fsigned-char
// Not matching: ScaleMe has the retail size of 132 bytes, but 25 of 33 words differ. Retail
// keeps the zero in r5 and the matrix address in r6, and stores M[15] and the identity flag
// before the scale factors; this version swaps the registers and stores M[15] last.

#include "../../src/game/hud/CHudManager.h"

void CHudManager::ScaleMe(float x, float y)
{
    scale.X = x;
    scale.Y = y;
    SpriteTransform transform;
    transform.setScale(scale);
    ASprite::s_global_transform = transform;
}
