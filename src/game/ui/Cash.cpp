// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param large-unit-insns=0 --param inline-unit-growth=10
// The inlining limits are fitted and stand for the size of retail's larger source file: without them Cash::setCash()
// has 720 bytes in place of 480.
// Adapted from gangstar-mv-decomp src/game/ui/Cash.cpp, whose class shapes follow
// gangstar-wch-decomp src/game/hud/HudElement.h and src/game/ui/Cash.cpp.
// Rio takes the position from a frame module, adds the frame of the letter R (as in
// "R$", inferred), reads the player's money through a function and scales the position
// for a second screen.

extern "C" unsigned int strlen(const char* text);

struct FrameRect {
    int left;
    int right;
};

// The sprite tables are unaligned.
struct SpriteFrame {
    unsigned char unknown0[20];
    short firstModule;
} __attribute__((packed));

struct SpriteFrameModule {
    unsigned short module;
    short x;
    short y;
} __attribute__((packed));

class ASprite {
public:
    const SpriteFrame* GetFrame(int frame) const;
    const SpriteFrameModule* GetFModule(int module) const;
    const FrameRect* GetFrameBoundingRect(int frame) const;
    void PaintFrame(int frame, int x, int y, int flags) const;

    int GetFrameWidth(int frame) const
    {
        return GetFrameBoundingRect(frame)->right - GetFrameBoundingRect(frame)->left;
    }
};

class StringManager {
public:
    const char* formatAmount(int amount, bool showSign, bool showCurrency) const;
};

class ITimer {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual unsigned int getTime();
};

class Device {
    unsigned char unknown0[28];

public:
    ITimer* timer;                // +28
};

class Application {
public:
    static Application* s_application;

    void GetScreenDimensions(int& width, int& height) const;
    bool IsSecondScreenOn() const;
    bool IsRenderingOnSecondScreen() const;
    void GetSecondScreenSafeArea(int& x, int& y) const;
    StringManager* GetStringManager() { return stringManager; }

private:
    unsigned char unknown0[96956];

public:
    Device* device;               // +96956

private:
    unsigned char unknown96960[40];
    StringManager* stringManager; // +97000
};

class Player {
public:
    int getCash();

    static Player* s_player;
};

class Cash;

class CHudManager {
public:
    CHudManager();
    ~CHudManager();
    static CHudManager& getInstance()
    {
        static CHudManager s_hudManager;
        return s_hudManager;
    }

    unsigned char unknown0[40];
    float scaleX;                 // +40
    float scaleY;                 // +44
    unsigned char unknown48[180];
    Cash* total;                  // +228
    Cash* change;                 // +232, shows the last amount gained or lost
    unsigned char unknown236[24];
};

struct HudTouchRegion;

class IUpdatable {
public:
    virtual ~IUpdatable() {}
    virtual void update(double elapsed) = 0;
    virtual bool canUpdate() const = 0;
};

class IDrawable {
public:
    virtual ~IDrawable() {}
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

class HudElement : public IUpdatable, public IDrawable, public ITouchable {
public:
    HudElement(ASprite* sprite, int frame, bool hand);
    virtual ~HudElement();
    virtual void update(double elapsed);
    virtual bool canUpdate() const;
    virtual void hide();
    virtual void show();
    virtual bool isVisible() const;
    virtual bool isBlinking() const;
    virtual bool isLocked() const;
    virtual HudTouchRegion getTouchRegion();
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
    unsigned int flags;  // bit 0 is set while the element is active
    int unknown_28;
    ASprite* sprite;
    int frame;
    int unknown52;
    int unknown56;
    int unknown60;
    int unknown64;
    unsigned char unknown68[16];
    int unknown84;
    unsigned char unknown88[16];
};

class Cash : public HudElement {
public:
    Cash(ASprite* sprite, int positionFrame, int layoutA, int layoutB, int layoutC);
    virtual void draw2d() const;
    virtual void update(double elapsed);
    virtual ~Cash();

    void SetPosition(int x, int y);
    void SetCash(int amount);
    int GetCash();
    void setCash(int amount);
    void setColor(int color);
    int getColor() const;
    void updateCounter(double elapsed);
    void AlignRight();
    void AlignLeft();
    void drawCash(int value, int& x, int y) const;

private:
    void align(bool left)
    {
        leftAligned = left;
        int width;
        int height;
        Application::s_application->GetScreenDimensions(width, height);
        positionX = width - positionX;
    }

    int displayed;                // +104
    int signFrame;                // +108
    int commaFrame;               // +112
    int periodFrame;              // +116
    int iconFrame;                // +120
    int letterFrame;              // +124
    int positionX;                // +128
    int positionY;                // +132
    bool leftAligned;             // +136
    bool counting;                // +137
    unsigned int startTime;       // +140
    unsigned int endTime;         // +144
    unsigned int counter;         // +148
    int delta;                    // +152
    int step;                     // +156
    bool changed;                 // +160
};

void Cash::SetPosition(int x, int y)
{
    positionX = x;
    positionY = y;
}

void Cash::SetCash(int amount) { displayed = amount; }

int Cash::GetCash() { return displayed; }

// Adds to an amount of the same sign that has not started to count, or starts a new one.
void Cash::setCash(int amount)
{
    const bool idle = CHudManager::getInstance().total->counter == 0;
    if (idle && (getColor() == 0 || getColor() == 1) && amount > 0) {
        displayed += amount;
        setColor(1);
    } else if (idle && getColor() == 2 && amount < 0) {
        displayed -= amount;
        setColor(2);
    } else {
        if (amount < 0) {
            displayed = -amount;
            setColor(2);
            CHudManager::getInstance().total->SetCash(Player::s_player->getCash() + displayed);
        } else {
            displayed = amount;
            setColor(1);
            CHudManager::getInstance().total->SetCash(Player::s_player->getCash() - displayed);
        }
        CHudManager::getInstance().total->counting = false;
    }
    changed = true;
    show();
    unknown64 = 0;
    unknown84 = 255;
}

void Cash::setColor(int color)
{
    switch (color) {
    case 0:
        frame = 65;
        signFrame = 64;
        letterFrame = 63;
        commaFrame = 75;
        periodFrame = 76;
        iconFrame = -1;
        break;
    case 1:
        frame = 79;
        signFrame = 78;
        letterFrame = 77;
        commaFrame = 89;
        periodFrame = 90;
        iconFrame = 91;
        break;
    case 2:
        frame = 94;
        signFrame = 93;
        letterFrame = 92;
        commaFrame = 104;
        periodFrame = 105;
        iconFrame = 106;
        break;
    }
}

int Cash::getColor() const
{
    if (frame == 65)
        return 0;
    if (frame == 79)
        return 1;
    if (frame == 94)
        return 2;
    return 0;
}

// When the HUD cash widget reports a change, spreads the difference over the time from 3 to 4.5
// seconds from now, or extends a count that is already running. While it counts, the displayed
// amount moves one step per update towards the player's money, in the direction the widget's
// colour gives.
void Cash::updateCounter(double dt)
{
    Player* player = Player::s_player;
    const unsigned int now = Application::s_application->device->timer->getTime();

    if (CHudManager::getInstance().change->changed) {
        delta = CHudManager::getInstance().change->GetCash();
        if (counting)
            delta = delta - step * counter;
        unsigned int duration;
        if (counting && now >= startTime) {
            endTime += 3000;
            duration = endTime - now;
        } else {
            startTime = now + 3000;
            endTime = startTime + 1500;
            duration = 1500;
        }
        counting = true;
        step = static_cast<int>(delta / (duration / dt));
        if (step == 0)
            step = 1;
        counter = 0;
        CHudManager::getInstance().change->changed = false;
    }

    if (counting && now >= endTime) {
        counting = false;
    } else if (counting) {
        if (now >= startTime && counter * step <= static_cast<unsigned int>(delta)) {
            if (CHudManager::getInstance().change->getColor() == 1)
                displayed = (player->getCash() - delta) + counter * step;
            else if (CHudManager::getInstance().change->getColor() == 2)
                displayed = player->getCash() + delta - step * counter;
            ++counter;
        }
    } else {
        CHudManager::getInstance().change->SetCash(0);
        displayed = player->getCash();
        counter = 0;
    }
}

void Cash::update(double elapsed)
{
    if (Player::s_player)
        updateCounter(elapsed);
}

void Cash::AlignRight()
{
    align(false);
}

void Cash::AlignLeft()
{
    align(true);
}

Cash::~Cash()
{
}

Cash::Cash(ASprite* sprite, int positionFrame, int a, int b, int c)
    : HudElement(sprite, 65, true),
      displayed(0),
      signFrame(64),
      commaFrame(75),
      periodFrame(76),
      iconFrame(-1),
      letterFrame(63),
      leftAligned(true),
      counting(false),
      changed(false)
{
    const ASprite* source = this->sprite;
    const SpriteFrameModule* module = source->GetFModule(source->GetFrame(positionFrame)->firstModule);
    positionX = module->x;
    positionY = module->y;
    unknown56 = a;
    unknown60 = b;
    unknown52 = c;
}

// Turns the formatted amount into a list of glyph frames, then paints it from x, or up to x when
// the amount is right-aligned. A missing glyph moves x by 8 pixels.
void Cash::drawCash(int amount, int& x, int y) const
{
    const signed char* text = reinterpret_cast<const signed char*>(
        Application::s_application->GetStringManager()->formatAmount(amount, false, true));
    int length = strlen(reinterpret_cast<const char*>(text));
    int frames[32];
    int frameCount = 0;
    int extraWidth = 0;

    for (int i = 0; i < length; ++i) {
        frames[frameCount] = -1;
        if (static_cast<unsigned char>(text[i] - '0') <= 9) {
            frames[frameCount++] = this->frame + (text[i] - '0');
        } else {
            switch (text[i]) {
            case '$':
                frames[frameCount++] = signFrame;
                extraWidth += sprite->GetFrameWidth(signFrame);
                break;
            case ',':
                frames[frameCount++] = commaFrame;
                extraWidth += sprite->GetFrameWidth(commaFrame);
                break;
            case '.':
                frames[frameCount++] = periodFrame;
                extraWidth += sprite->GetFrameWidth(periodFrame);
                break;
            case 'R':
                frames[frameCount++] = letterFrame;
                extraWidth += sprite->GetFrameWidth(letterFrame);
                break;
            case ' ':
                frames[frameCount++] = -1;
                extraWidth += 8;
                break;
            }
        }
    }

    if (!leftAligned)
        x -= extraWidth;
    for (int i = 0; i < frameCount; ++i) {
        if (frames[i] != -1) {
            sprite->PaintFrame(frames[i], x, y, 0);
            x += sprite->GetFrameWidth(frames[i]);
        } else {
            x += 8;
        }
    }
}

void Cash::draw2d() const
{
    const bool visible = Player::s_player && (flags & 1);
    if (!visible)
        return;
    setAlpha();
    // Retail adds the second value to both coordinates.
    int safeX = 0;
    int offset = 0;
    float scaleY = 1.0f;
    float scaleX = 1.0f;
    if (Application::s_application->IsSecondScreenOn()) {
        const CHudManager& manager = CHudManager::getInstance();
        scaleX = manager.scaleX;
        scaleY = manager.scaleY;
        if (Application::s_application->IsRenderingOnSecondScreen())
            Application::s_application->GetSecondScreenSafeArea(safeX, offset);
    }
    float drawX = positionX + offset;
    float drawY = positionY + offset;
    int x = static_cast<int>(drawX * scaleX);
    const int y = static_cast<int>(scaleY * drawY);
    if (leftAligned) {
        if (iconFrame != -1) {
            sprite->PaintFrame(iconFrame, x, y, 0);
            x = sprite->GetFrameWidth(iconFrame) + (x + 1);
        }
        drawCash(displayed, x, y);
        resetAlpha();
    } else {
        drawCash(displayed, x, y);
        if (iconFrame != -1) {
            const int back = -sprite->GetFrameWidth(iconFrame);
            x = x + 1 + back;
            sprite->PaintFrame(iconFrame, x, y, 0);
        }
        resetAlpha();
    }
}
