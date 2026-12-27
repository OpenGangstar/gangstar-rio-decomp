#ifndef RIO_HUD_GAUGE_H
#define RIO_HUD_GAUGE_H

#include "HudElement.h"

// A bar that is drawn over a background frame and can flash.
class Gauge : public HudElement {
public:
    Gauge(ASprite *sprite, int frame, int fillFrame, int overlayFrame, int barFrame);
    virtual ~Gauge();
    virtual void update(double elapsed);
    virtual void draw2d() const;
    void setPercentage(float percentage);
    void setBarWidthScale(float scale);
    void flash(double elapsed);
    void triggerFlash(int period, int duration);

protected:
    int fillWidth;
    int fillHeight;
    ClipRectangle backgroundClip;
    ClipRectangle fillClip;
    int barOffset;
    double blinkElapsed;
    bool flashOn;
    bool flashing;
    int flashPeriod;
    int flashDuration; // -1 means forever.
    unsigned int flashStart;
    int fillFrame;
    int overlayFrame;
    int barFrame;
    Region barRegion;
};

#endif
