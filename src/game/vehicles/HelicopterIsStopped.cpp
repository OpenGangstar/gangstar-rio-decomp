// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-guess-branch-probability
// Helicopter::isStopped in a file of its own, because it needs -fno-guess-branch-probability: only without predicted
// branches does GCC place the call of isInWater before the block that returns true.
#include "Helicopter.h"

bool Helicopter::isStopped() const
{
    bool result = true;
    if (!linearVelocity.equals(vector3df(0.0f, 0.0f, 0.0f)) || isAirborne())
        result = isInWater();
    return result;
}
