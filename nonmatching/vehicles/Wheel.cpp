// FLAGS: -fno-strict-aliasing
// NONMATCHING: Wheel::processTouch: id and the previous touch swap r7 and r8 (5 of 93 words).
// NONMATCHING: Wheel::draw2d: one load is scheduled two slots late (3 of 126 words, first at +0xa4).
// The other functions here match and live in src/game; they are kept so the file compiles.
// Adapted from gangstar-mv-decomp src/game/vehicles/Wheel.cpp; offsets and logic follow Rio.

extern "C" void* memset(void* destination, int value, unsigned int size);
extern "C" void* memcpy(void* destination, const void* source, unsigned int size);

namespace glitch {
namespace core {
template <class T> struct vector3d {
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d<T> operator+(const vector3d<T>& other) const
    {
        return vector3d<T>(X + other.X, Y + other.Y, Z + other.Z);
    }
    T X, Y, Z;
};

template <class T> class CMatrix4
{
public:
    CMatrix4() : definitelyIdentityMatrix(false)
    {
        makeIdentity();
    }

    // Rio expands the identity in place here but calls makeIdentity() for the default matrix.
    explicit CMatrix4(T diagonal)
    {
        memset(M, 0, 16 * sizeof(T));
        M[0] = diagonal;
        M[5] = diagonal;
        M[10] = diagonal;
        M[15] = diagonal;
        definitelyIdentityMatrix = true;
    }

    CMatrix4& makeIdentity();

    CMatrix4& operator=(const CMatrix4& other)
    {
        memcpy(M, other.M, 16 * sizeof(T) + sizeof(bool));
        return *this;
    }

    CMatrix4& setRotationRadians(const vector3d<T>& rotation);

    void rotateVect(vector3d<T>& vect) const
    {
        vector3d<T> tmp = vect;
        vect.X = tmp.X * M[0] + tmp.Y * M[4] + tmp.Z * M[8];
        vect.Y = tmp.X * M[1] + tmp.Y * M[5] + tmp.Z * M[9];
        vect.Z = tmp.X * M[2] + tmp.Y * M[6] + tmp.Z * M[10];
    }

    CMatrix4& setTranslation(const vector3d<T>& translation)
    {
        definitelyIdentityMatrix = false;
        M[12] = translation.X;
        M[13] = translation.Y;
        M[14] = translation.Z;
        return *this;
    }

    T M[16];
    bool definitelyIdentityMatrix;
};
}
}

// Sprite tables are unaligned, so their halfwords are read bytewise.
struct SpriteFrame {
    unsigned char unknown0[20];
    short firstFModule;  // +20
} __attribute__((packed));

struct SpriteFModule {
    unsigned short module;  // +0
    short x;                // +2
    short y;                // +4
} __attribute__((packed));

struct SpriteModule {
    unsigned char unknown0[6];
    short width;   // +6
    short height;  // +8
} __attribute__((packed));

class ASprite {
public:
    static glitch::core::CMatrix4<float> s_global_transform;
    void PaintFrame(int frame, int x, int y, int flags) const;
    int GetFrameFromAFrame(int animation, int aframe) const;
    const SpriteFrame* GetFrame(int frame) const;
    const SpriteFModule* GetFModule(int fmodule) const;
    const SpriteModule* GetModule(int module) const;
};

// irr::core::vector2d<f32> / dimension2d<f32> / rect<f32> shapes for the touch region.
struct vector2df {
    vector2df() {}
    vector2df(float x, float y) : X(x), Y(y) {}
    vector2df(const vector2df& other) : X(other.X), Y(other.Y) {}
    vector2df& operator=(const vector2df& other)
    {
        X = other.X;
        Y = other.Y;
        return *this;
    }
    float X;
    float Y;
};

struct dimension2df {
    dimension2df(float width, float height) : Width(width), Height(height) {}
    float Width;
    float Height;
};

struct HudTouchRegion {
    float left() const { return UpperLeftCorner.X; }
    float top() const { return UpperLeftCorner.Y; }
    float right() const { return LowerRightCorner.X; }
    float bottom() const { return LowerRightCorner.Y; }

    HudTouchRegion() {}
    HudTouchRegion(const vector2df& position, const dimension2df& size)
        : UpperLeftCorner(position), LowerRightCorner(position.X + size.Width, position.Y + size.Height) {}
    vector2df UpperLeftCorner;
    vector2df LowerRightCorner;
};

// getEventID is declared out of line, so IEvent's key function lies outside
// this file: GCC 4.4 would otherwise emit IEvent's weak vtable, destructors
// and getEventID, whose retail copies are attributed to Application.cpp.
class IEvent
{
public:
    IEvent(int id) : m_id(id) {}
    virtual ~IEvent() {}
    virtual int getEventID() const;

    int m_id;
};

class EvWheelTurn : public IEvent
{
public:
    EvWheelTurn(bool direction, float amount)
        : IEvent(14), m_direction(direction), m_amount(amount) {}

    bool m_direction;
    float m_amount;
};

class EvWheelReleased : public IEvent
{
public:
    EvWheelReleased(bool direction, float amount)
        : IEvent(15), m_direction(direction), m_amount(amount) {}

    bool m_direction;
    float m_amount;
};

class EventManager
{
public:
    static EventManager* getInstance();
    void raise(const IEvent& event);
};

struct TouchInfo
{
    short x;
    short y;
};

class TouchScreenBase
{
public:
    static TouchScreenBase* s_touchScreenBase;
    virtual void v0(); virtual void v1(); virtual void v2(); virtual void v3();
    virtual void v4(); virtual void v5(); virtual void v6(); virtual void v7();
    virtual void v8(); virtual void v9(); virtual void v10(); virtual void v11();
    virtual void v12();
    virtual int getTouchInRect(const HudTouchRegion* rect);
    virtual void v14();
    virtual TouchInfo* getPreviousTouch();
    virtual void v16();
    virtual TouchInfo* getTouch(long id);
};

class Application
{
public:
    static Application* s_application;
    void GetScreenScaleFactors(float& x, float& y) const;
};

class MenuMgr
{
public:
    static MenuMgr* getInstance();

    unsigned char unknown_00[96];
    float m_steeringSensitivity; // name inferred from Wheel::processTouch
};

namespace glf {
class Console
{
public:
    static void Println(const char* format, ...);
};
}

class IUpdatable
{
public:
    virtual ~IUpdatable();
    virtual void update(double) = 0;
};

class IDrawable
{
public:
    virtual ~IDrawable();
    virtual void draw() const = 0;
    virtual void draw2d() const = 0;
    virtual int getDrawingLayer() const = 0;
    virtual bool canDraw() const = 0;

protected:
    int unknown_04;
};

class ITouchable
{
public:
    virtual void processTouch(long) = 0;
    virtual void processTouchRelease() = 0;
    virtual bool isUsed() const = 0;
};

class HudElement : public IUpdatable, public IDrawable, public ITouchable
{
public:
    HudElement(ASprite* sprite, int frame, bool hand);
    virtual ~HudElement();
    virtual void update(double);
    virtual bool canUpdate() const;
    virtual void hide();
    virtual void show();
    virtual bool isVisible() const;
    virtual bool isBlinking() const;
    virtual bool isLocked() const;
    virtual HudTouchRegion getTouchRegion();
    virtual void reset();
    virtual void setHand(bool);
    virtual void processTouch(long);
    virtual void processTouchRelease();
    virtual bool isUsed() const;
    virtual void setUsed(bool);
    virtual void draw() const;
    virtual void draw2d() const;
    virtual int getDrawingLayer() const;
    virtual bool canDraw() const;

protected:
    bool isEnabled() const
    {
        if (m_flags & 1)
            return true;
        return false;
    }

    unsigned char unknown_10[0x24 - 0x10];
    unsigned int m_flags;        // 0x24
    int unknown_28;
    ASprite* sprite;             // 0x2c
    int frame;                   // 0x30
    unsigned char unknown_34[0x40 - 0x34];
    int m_touchId;               // 0x40
    unsigned char unknown_44[0x54 - 0x44];
    int m_alpha;                 // 0x54
    HudTouchRegion touchRegion;  // 0x58
};

class Wheel : public HudElement
{
public:
    Wheel(ASprite* sprite, int frame);
    virtual void update(double dt);
    virtual void setHand(bool);
    virtual void processTouch(long id);
    virtual void processTouchRelease();
    virtual void draw2d() const;

    bool m_direction;       // 0x68
    float m_amount;         // 0x6c
    float m_centerX;        // 0x70
    float m_centerY;        // 0x74
    unsigned int m_range;   // 0x78
    float m_previousTouchX; // 0x7c
    float m_previousTouchY; // 0x80
};

void Wheel::update(double dt)
{
    float scaleX = 0.0f;
    float scaleY = 0.0f;
    Application::s_application->GetScreenScaleFactors(scaleX, scaleY);
    if (isEnabled())
    {
        TouchScreenBase* touchScreen = TouchScreenBase::s_touchScreenBase;
        const float& sx = scaleX;
        const float& sy = scaleY;
        HudTouchRegion region;
        region.UpperLeftCorner.X = sx * touchRegion.UpperLeftCorner.X;
        region.UpperLeftCorner.Y = sy * touchRegion.UpperLeftCorner.Y;
        region.LowerRightCorner.X = sx * touchRegion.LowerRightCorner.X;
        region.LowerRightCorner.Y = sy * touchRegion.LowerRightCorner.Y;
        int id = touchScreen->getTouchInRect(&region);
        if (id == -1)
            processTouchRelease();
        else
            processTouch(id);
    }
}

void Wheel::processTouchRelease()
{
    if ((m_flags & 1) && (m_flags & 2))
        EventManager::getInstance()->raise(EvWheelReleased(m_direction, m_amount));
    if (isVisible() && !isLocked())
    {
        m_flags &= ~2;
        m_touchId = 0;
        m_alpha = 255;
    }
}

void Wheel::processTouch(long id)
{
    if (m_flags & 1)
    {
        TouchScreenBase* touchScreen = TouchScreenBase::s_touchScreenBase;
        TouchInfo* previous = touchScreen->getPreviousTouch();
        if (!previous)
        {
            glf::Console::Println("Wheel::processTouch: received invalid touchID: %i\n", id);
            return;
        }
        TouchInfo* current = touchScreen->getTouch(id);
        if (!current)
            return;
        int delta = previous->x - current->x;
        if (delta == 0)
            return;
        if (delta > 0)
        {
            m_direction = true;
        }
        else
        {
            m_direction = false;
            delta = -delta;
        }
        float amount = (float)delta / (float)m_range;
        m_amount = amount * MenuMgr::getInstance()->m_steeringSensitivity;
        if (m_amount > 1.0f)
            m_amount = 1.0f;
        EventManager::getInstance()->raise(EvWheelTurn(m_direction, m_amount));
    }
    if (isVisible() && !isLocked())
        m_flags |= 2;
}

void Wheel::setHand(bool) {}

Wheel::Wheel(ASprite* sprite, int frame)
    : HudElement(sprite, frame, true), m_direction(false), m_amount(0.0f), m_centerX(0.0f),
      m_centerY(0.0f), m_previousTouchX(0.0f), m_previousTouchY(0.0f)
{
    const SpriteFrame* spriteFrame = this->sprite->GetFrame(this->frame);
    const SpriteFModule* part = this->sprite->GetFModule(spriteFrame->firstFModule);
    const SpriteModule* module = this->sprite->GetModule(part->module);
    m_range = 70;
    const float centerY = (module->height >> 1) + part->y;
    const float centerX = part->x + m_range;
    m_centerX = centerX;
    m_centerY = centerY;
}

// Turns the wheel's sprite about its own centre while the wheel is touched.
// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/vehicles/Wheel.cpp:221. See src/game/world/WCH-LICENSE.txt.
void Wheel::draw2d() const
{
    if (!(m_flags & 1))
        return;
    if (m_flags & 2)
    {
        float rotation = m_amount;
        if (!m_direction)
            rotation = -rotation;
        const SpriteFrame* spriteFrame = sprite->GetFrame(frame);
        const SpriteFModule* frameModule = sprite->GetFModule(spriteFrame->firstFModule);
        const SpriteModule* module = sprite->GetModule(frameModule->module);
        const float x = (module->width >> 1) + frameModule->x;
        const float y = (module->height >> 1) + frameModule->y;
        glitch::core::CMatrix4<float> matrix(1.0f);
        matrix.setRotationRadians(glitch::core::vector3d<float>(0, 0, rotation));
        glitch::core::vector3d<float> translation(-x, -y, 0);
        matrix.rotateVect(translation);
        matrix.setTranslation(glitch::core::vector3d<float>(x, y, 0) + translation);
        ASprite::s_global_transform = matrix;
        sprite->PaintFrame(frame, 0, 0, 0);
        ASprite::s_global_transform = glitch::core::CMatrix4<float>();
    }
    else
    {
        HudElement::draw2d();
    }
}
