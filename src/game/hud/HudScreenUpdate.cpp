// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "HudScreen.h"

// Handles the taps once no further tap can follow, and draws the boxes of the
// last target search when that is enabled.
void HudScreen::update(double)
{
    if (!enabled)
        return;
    if (tapCount > 0 && Application::GetInstance()->device->timer->getTime() - touchTime > 225) {
        if (tapCount > 1)
            doubleTap();
        else
            singleTap();
        tapCount = 0;
    }
    if (gDebugScreenTargeting) {
        GS3DStuff::draw3DLineBuffered(_ray.start, _ray.end, glitch::video::SColor(255, 255, 255, 255));
        for (int i = 0; i < boxes.size(); ++i) {
            GS3DStuff::draw3DBoxBuffered(boxes[i], glitch::video::SColor(255, 0, 0, 255));
            GS3DStuff::draw3DBoxBuffered(tboxes[i], glitch::video::SColor(0, 0, 255, 255));
        }
    }
}
