// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-ipa-cp --param large-unit-insns=0 --param inline-unit-growth=19

#include "CustomSkyBoxSceneNode.h"


void CustomSkyBoxSceneNode::updateAnim(long long time)
{
    static int length = static_cast<int>(animation->getLength(0));
    float position = static_cast<float>(time);
    position = position / DayTime::OneDay * length;
    animation->setSpeed(0.0f);
    animation->setTime(static_cast<int>(position));
    animatedNode->onAnimate(0.0f);
}
