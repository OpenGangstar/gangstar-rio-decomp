// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Unfinished parts of src/game/combat/BulletTraceManager.cpp, which holds the declarations.
#include "../../src/game/combat/BulletTraceManager.cpp"

// BulletTraceManager::onAnimate at 0x485ff8: equal instructions, but retail keeps the
// message text of the animator assertion on the stack and loads that of the node in
// place, GCC the reverse.
// GCC moves the first constants in dominator order out of the loop until no register is left: here the block of the node's
// assertion comes first, in retail that of the animator. Tried: four forms of the copy of the pointer, and all functions
// of the original file together.
// Advances every trace. A trace that has reached its target shows its impact
// and is replaced by the last active trace.
void BulletTraceManager::onAnimate(float)
{
    for (int i = 0; i < traceCount; ++i) {
        traces[i].current += traces[i].progress;
        if (traces[i].current > 1.0f) {
            if (traces[i].showImpact) {
                const boost::intrusive_ptr<ISceneNode> impact(traces[i].size ? impacts[i].large : impacts[i].small);
                impact->setVisible(true);
                impact->setPosition(traces[i].target);
                glitch::core::quaternion rotation;
                rotation.rotationFromTo(vector3df(0.0f, -1.0f, 0.0f), traces[i].normal);
                impact->setRotation(rotation);
                impact->updateAbsolutePosition(true);
                glitch::scene::ITimelineController *const controller =
                    impact->getAnimators().next->value->getTimelineCtrl().get();
                if (controller) {
                    controller->setLoop(false);
                    controller->setTime(controller->startTime);
                    controller->setCallback(BulletAnimCallback, impact.get());
                }
            }
            --traceCount;
            traces[i] = traces[traceCount];
            --i;
        }
    }
}
