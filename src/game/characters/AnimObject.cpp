// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Adapted from gangstar-mv-decomp src/game/characters/AnimObject.cpp.

extern "C" void* memmove(void* destination, const void* source, unsigned int size);

struct SpriteBounds {
    int left, right, top, bottom;
};

class ASprite {
public:
    int GetAnimDuration(int animation);
    int GetAFrame(int animation, int frame);
    const SpriteBounds& GetAnimFrameBoundingRect(int animation, int frame) const;
    void PaintAFrame(int animation, int frame, int x, int y, int flags) const;
};

// Update is AnimObject's only virtual (and its key function), so the
// destructor is not virtual and there is no deleting destructor.
class AnimObject {
public:
    AnimObject();
    ~AnimObject();
    virtual void Update(int elapsed);

    void Load();
    void Unload();
    void Reset();
    void Restart();
    void SetPosition(float px, float py, float pz);
    void ChangeAnim(int id);
    void SetAnim(int id);
    void SetAnim(int id, int limit);
    bool IsAnimOver(float elapsed);
    SpriteBounds GetCurrentBoundingRect();
    void Draw();
    void UpdateFrame(float elapsed);

private:
    float x;          // +4
    float y;          // +8
    float z;          // +12
    int animation;    // +16
    float frame;      // +20
    int frameLimit;   // +24
    float speed;      // +28
    bool unknown32;   // +32
    float frameStep;  // +36
    ASprite* sprite;  // +40
};

float PlayPolicy_Onetime(float start, float end, float next);
float PlayPolicy_Loop(float start, float end, float next);

void AnimObject::Unload()
{
    sprite = 0;
}

void AnimObject::Load()
{
    Unload();
}

void AnimObject::Reset()
{
    x = 0.0f;
    y = 0.0f;
    z = 0.0f;
    animation = -1;
    frame = 0.0f;
    frameLimit = 0;
    speed = 1.0f;
    unknown32 = false;
}

AnimObject::AnimObject() : sprite(0)
{
    Reset();
    frameStep = 1.5f;
}

AnimObject::~AnimObject()
{
    Unload();
}

void AnimObject::SetPosition(float px, float py, float pz)
{
    x = px;
    y = py;
    z = pz;
}

void AnimObject::ChangeAnim(int id)
{
    animation = id;
}

void AnimObject::Restart()
{
    frame = 0.0f;
}

void AnimObject::SetAnim(int id)
{
    if (id == animation) {
        if (id >= 0)
            return;
    }
    ChangeAnim(id);
    Restart();
    frameLimit = 0x00ffffff;
}

void AnimObject::SetAnim(int id, int limit)
{
    SetAnim(id);
    frameLimit = limit;
}

bool AnimObject::IsAnimOver(float elapsed)
{
    float duration = static_cast<float>(sprite->GetAnimDuration(animation));
    if (duration <= 1.0f)
        return false;
    float next = (elapsed / 50.0f) * speed + frame;
    if (speed < 0.0f && next <= 0.0f)
        return true;
    if (speed > 0.0f) {
        bool over = next >= duration;
        return over;
    }
    return false;
}

// Returns a zeroed rectangle when there is no sprite and copies the
// sprite rectangle with memmove.
SpriteBounds AnimObject::GetCurrentBoundingRect()
{
    SpriteBounds bounds;
    if (sprite) {
        int animationFrame = sprite->GetAFrame(animation, static_cast<int>(frame));
        memmove(&bounds, &sprite->GetAnimFrameBoundingRect(animation, animationFrame), sizeof(bounds));
    } else {
        bounds.left = 0;
        bounds.right = 0;
        bounds.top = 0;
        bounds.bottom = 0;
    }
    return bounds;
}

void AnimObject::Draw()
{
    if (sprite && animation >= 0) {
        int animationFrame = sprite->GetAFrame(animation, static_cast<int>(frame));
        int px = static_cast<int>(x);
        int py = static_cast<int>(y);
        sprite->PaintAFrame(animation, animationFrame, px, py, 0);
    }
}

void AnimObject::UpdateFrame(float elapsed)
{
    if (!sprite || animation < 0)
        return;
    float duration = static_cast<float>(sprite->GetAnimDuration(animation));
    float next = (elapsed / 50.0f) * speed + frame;
    if (frameLimit)
        frame = PlayPolicy_Loop(0.0f, duration, next);
    else
        frame = PlayPolicy_Onetime(0.0f, duration, next);
    if (duration <= frame)
        frame = duration - 1.0f;
    else if (frame < 0.0f)
        frame = 0.0f;
}

void AnimObject::Update(int elapsed)
{
    UpdateFrame(static_cast<float>(elapsed));
}
