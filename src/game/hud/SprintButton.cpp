// FLAGS: -O3 -fno-strict-aliasing -fsigned-char

#include "HudElement.h"

class Character {
public:
    float getCurrentStamina();
};

class Player : public Character {
public:
    static Player *s_player;
};

extern bool isKeyEnabled;
extern int i_moveHud;

namespace EvVButton {
struct ButtonType {
    enum Type {};
};
}

class VirtualButton : public HudElement {
public:
    VirtualButton(ASprite *sprite, int frame, EvVButton::ButtonType::Type type, bool hand,
                  void (*onTouch)(void *), void (*onRelease)(const void *));
    virtual ~VirtualButton() {}
    virtual void update(double elapsed);
    virtual void processTouch(long touch);
    virtual void processTouchRelease();
    virtual void draw2d() const;

private:
    unsigned char unknown_68[20];
};

// Button with a bar that shows the stamina of the player.
class SprintButton : public VirtualButton {
public:
    SprintButton(ASprite *sprite, int frame, int pressedFrame, int barFrame, EvVButton::ButtonType::Type type,
                 bool hand);
    virtual ~SprintButton();
    virtual void update(double elapsed);
    virtual void processTouch(long touch);
    virtual void processTouchRelease();
    virtual void draw2d() const;

private:
    int emptyFrame; // The names of the frames are inferred.
    int fullFrame;
    int barWidth;
    int barHeight;
    ClipRectangle barClip;
};

SprintButton::SprintButton(ASprite *sprite, int frame, int emptyFrame, int fullFrame,
                           EvVButton::ButtonType::Type type, bool hand)
    : VirtualButton(sprite, frame, type, hand, 0, 0), emptyFrame(emptyFrame), fullFrame(fullFrame)
{
    const SpriteFrame *spriteFrame = this->sprite->GetFrame(emptyFrame);
    const SpriteFrameModule *frameModule = this->sprite->GetFModule(spriteFrame->firstModule);
    const SpriteModule *module = this->sprite->GetModule(frameModule->module);
    barWidth = module->width;
    barClip.top = barHeight = module->height;
}

SprintButton::~SprintButton()
{
}

void SprintButton::processTouch(long touch)
{
    VirtualButton::processTouch(touch);
}

void SprintButton::processTouchRelease()
{
    VirtualButton::processTouchRelease();
}

void SprintButton::draw2d() const
{
    if (!(flags & FLAG_VISIBLE))
        return;
    setAlpha();
    if (isKeyEnabled)
        i_moveHud += 480;
    sprite->setClip(0, 0, -1, -1);
    sprite->PaintFrame(frame, 0, i_moveHud, 0);
    sprite->setClip(0, 0, -1, -1);
    sprite->setClip(0, 0, -1, barClip.top);
    sprite->PaintFrame(emptyFrame, 0, i_moveHud, 0);
    sprite->setClip(0, 0, -1, -1);
    sprite->setClip(barClip.left, barClip.top, barClip.right, barClip.bottom);
    sprite->PaintFrame(fullFrame, 0, i_moveHud, 0);
    sprite->setClip(0, 0, -1, -1);
    resetAlpha();
}

void SprintButton::update(double elapsed)
{
    barClip.top = int(Player::s_player->getCurrentStamina() * barHeight);
    VirtualButton::update(elapsed);
}
