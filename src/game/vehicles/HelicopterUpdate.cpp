// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-tree-vrp
// Helicopter::Update is separate from the rest of the class: without -fno-tree-vrp GCC uses branches where retail has
// conditional instructions. The flag is a matching aid; what differed in the original unit is unknown.
//
#include "Helicopter.h"

void Helicopter::Update(int elapsed)
{
    Vehicle::Update(elapsed);
    SoundManager *sounds = SoundManager::createInstance();
    if (getDriver() || !unknown_7e0)
        return;
    unknown_52c += 0.01f;
    if (unknown_094 < 0.0f)
        unknown_094 -= 0.01f;
    else
        unknown_094 += 0.01f;
    unknown_090 = unknown_090 < 0.0f ? unknown_090 - 0.01f : unknown_090 + 0.01f;
    unknown_510 = unknown_090 < 0.0f ? unknown_510 + 0.01f : unknown_510 - 0.01f;
    if (sounds->isSoundPlaying(loopEmitter))
        sounds->setSourcePos(loopEmitter, GetPosition());
}
