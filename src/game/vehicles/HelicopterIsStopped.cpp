// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-guess-branch-probability
// -fno-guess-branch-probability is fitted and stands for something in retail's source that is not known: without it 29
// of the 39 words of Helicopter::isStopped() differ.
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
