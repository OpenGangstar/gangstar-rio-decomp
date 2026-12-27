// FLAGS: -fno-strict-aliasing
// Adapted from gangstar-mv-decomp, src/game/ui/AnimatedButton.cpp, and
// gangstar-wch-decomp, src/game/ui/AnimatedButton.cpp. The class layouts follow
// Rio's vtables; members that Rio does not show here are unknown_*.

class ASprite;

void* CustomAlloc(unsigned int size, const char* file, int line, int flags);

inline void* operator new(unsigned int size, const char* file, int line, int flags)
{
    return CustomAlloc(size, file, line, flags);
}

namespace EvVButton {
namespace ButtonType {
enum Type { Type0 };
}
}

class AnimObject {
public:
    AnimObject();
    ~AnimObject();
    void Draw();
    void UpdateFrame(float elapsed);
    void SetAnim(int anim);
    void SetPosition(float x, float y, float z);

private:
    unsigned char unknown0[40];

public:
    ASprite* sprite;  // +40
};

class ASprite {
public:
    int GetFrameFromAFrame(int animation, int frame) const;
};

class IUpdatable {
public:
    virtual ~IUpdatable();
    virtual void update(double elapsed) = 0;
    virtual bool canUpdate() const = 0;
};

class IDrawable {
public:
    virtual ~IDrawable();
    virtual void draw() const = 0;
    virtual void draw2d() const = 0;
    virtual int getDrawingLayer() const = 0;
    virtual bool canDraw() const = 0;

private:
    int unknown_04;
};

class ITouchable {
public:
    virtual void processTouch(long touch) = 0;
    virtual void processTouchRelease() = 0;
    virtual bool isUsed() const = 0;
};

struct TouchRegion {
    float left, top, right, bottom;
};

class HudElement : public IUpdatable, public IDrawable, public ITouchable {
public:
    virtual ~HudElement();
    virtual void update(double elapsed);
    virtual bool canUpdate() const;
    virtual void hide();
    virtual void show();
    virtual bool isVisible() const;
    virtual bool isBlinking() const;
    virtual bool isLocked() const;
    virtual TouchRegion getTouchRegion();
    virtual void reset();
    virtual void setHand(bool hand);
    virtual void processTouch(long touch);
    virtual void processTouchRelease();
    virtual bool isUsed() const;
    virtual void setUsed(bool used);
    virtual void draw() const;
    virtual void draw2d() const;
    virtual int getDrawingLayer() const;
    virtual bool canDraw() const;

    void setAlpha() const;
    void resetAlpha() const;

protected:
    unsigned char unknown_10[20];
    unsigned int flags;
    unsigned char unknown_28[84];
};

class VirtualButton : public HudElement {
public:
    typedef void (*Callback)(void *);
    typedef void (*ConstCallback)(const void *);

    VirtualButton(ASprite *sprite, int frame, EvVButton::ButtonType::Type type, bool hand,
                  Callback onPress, ConstCallback onRelease);
    virtual ~VirtualButton() {}
    virtual void update(double elapsed);
    virtual void processTouch(long touch);
    virtual void processTouchRelease();
};

class AnimatedButton : public VirtualButton {
public:
    AnimatedButton(ASprite* sprite, int animationIndex, EvVButton::ButtonType::Type type, bool hand);
    virtual ~AnimatedButton()
    {
        delete animation;
        animation = 0;
    }
    virtual void update(double elapsed);
    virtual void draw2d() const;

    void grayOut(bool gray);
    void setAnim(int anim);

private:
    AnimObject* animation;  // +92
};

void AnimatedButton::grayOut(bool gray)
{
    if (gray)
        flags |= 32;
    else
        flags &= ~32u;
}

void AnimatedButton::setAnim(int value)
{
    animation->SetAnim(value);
}

void AnimatedButton::update(double elapsed)
{
    VirtualButton::update(elapsed);
    animation->UpdateFrame(elapsed);
}

AnimatedButton::AnimatedButton(ASprite* sprite, int animationIndex, EvVButton::ButtonType::Type type, bool hand)
    : VirtualButton(sprite, sprite->GetFrameFromAFrame(animationIndex, 0), type, hand, 0, 0)
{
    animation = new ("e:\\HRP\\GangstarRio\\project_vs2008/../sources/Game/HUD/Elements/AnimatedButton.cpp", 18, 1) AnimObject();
    animation->sprite = sprite;
    animation->SetAnim(animationIndex);
}

class Application {
public:
    static Application* s_application;
    bool IsSecondScreenOn() const;
    bool IsRenderingOnSecondScreen() const;
    void GetSecondScreenSafeArea(int& x, int& y) const;
};

class CHudManager {
public:
    static CHudManager* getInstance();

    unsigned char unknown_00[40];
    float secondScreenScaleX; // Names inferred from the use below.
    float secondScreenScaleY;
};

void AnimatedButton::draw2d() const
{
    if (!isVisible())
        return;
    setAlpha();
    int offsetX = 0;
    int offsetY = 0;
    float scaleY = 1.0f;
    float scaleX = 1.0f;
    if (Application::s_application->IsSecondScreenOn()) {
        CHudManager* hud = CHudManager::getInstance();
        scaleX = hud->secondScreenScaleX;
        scaleY = hud->secondScreenScaleY;
        if (Application::s_application->IsRenderingOnSecondScreen())
            Application::s_application->GetSecondScreenSafeArea(offsetX, offsetY);
    }
    animation->SetPosition(offsetX * scaleX, offsetY * scaleY, 0.0f);
    animation->Draw();
    resetAlpha();
}
