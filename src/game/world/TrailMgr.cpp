// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Adapted from gangstar-mv-decomp src/game/world/TrailMgr.cpp, which follows
// gangstar-wch-decomp. Rio keeps Miami's layout and logic.

extern "C" void* memset(void* destination, int value, unsigned int count);

struct TrailPoint {
    unsigned char unknown0[24];
    int remainingLife; // +24
};

class Trail {
public:
    Trail();
    virtual ~Trail();
    bool Init(int pointCount, int mode, int lifetime, float width, float scale);
    void SetSegmentWidth(float width);
    void Update();
    void Render();

    unsigned char unknown4[32];
    TrailPoint* points; // +36
    unsigned char unknown40[48];
};

class TrailMgr {
public:
    TrailMgr();
    virtual ~TrailMgr();
    void CleanUp();
    Trail* AllocTrail();
    bool AllocTrailList(Trail** trails, int count);
    void FreeTrail(Trail* trail);
    void Render();
    void Update();
    void SetSegmentWidth(float width);
    bool Init(int count, int pointCount, int mode, int lifetime, float width, float scale);

private:
    Trail trails[4];     // +4
    bool allocated[4];   // +356
    int trailCount;      // +360
    float trailScale;    // +364
    int trailMode;       // +368
};

void TrailMgr::CleanUp() {}

TrailMgr::~TrailMgr()
{
    CleanUp();
}

static inline bool IsTrailDead(const Trail& trail)
{
    if (trail.points[0].remainingLife > 0)
        return false;
    return true;
}

Trail* TrailMgr::AllocTrail()
{
    const int count = trailCount;
    for (int i = 0; i < count; ++i) {
        if (!allocated[i]) {
            if (IsTrailDead(trails[i])) {
                allocated[i] = true;
                return &trails[i];
            }
        }
    }
    return 0;
}

// Reserves every free trail and returns true when their number is the requested one. Otherwise the reservations of
// the listed trails are taken back.
bool TrailMgr::AllocTrailList(Trail** list, int count)
{
    int found = 0;
    for (int i = 0; i < trailCount; ++i) {
        if (!allocated[i] && trails[i].points->remainingLife <= 0) {
            list[found] = &trails[i];
            allocated[i] = true;
            ++found;
        }
    }
    if (found != count) {
        int j = 0;
        for (int i = 0; i < trailCount && j < count && list[j]; ++i) {
            if (list[j] == &trails[i]) {
                allocated[i] = false;
                ++j;
            }
        }
        return false;
    }
    return true;
}

void TrailMgr::FreeTrail(Trail* trail)
{
    for (int i = 0; i < trailCount; ++i) {
        if (trail == &trails[i]) {
            allocated[i] = false;
            return;
        }
    }
}

void TrailMgr::Render()
{
    for (int i = 0; i < trailCount; ++i) {
        if (trails[i].points->remainingLife > 0)
            trails[i].Render();
    }
}

void TrailMgr::Update()
{
    for (int i = 0; i < trailCount; ++i)
        trails[i].Update();
}

void TrailMgr::SetSegmentWidth(float width)
{
    for (int i = 0; i < trailCount; ++i)
        trails[i].SetSegmentWidth(width);
}

// The requested count is ignored: four trails are always initialized. The
// allocation flags are cleared with an inlined memset (one word store).
bool TrailMgr::Init(int, int pointCount, int mode, int lifetime, float width, float scale)
{
    trailCount = 4;
    memset(allocated, 0, sizeof(allocated));
    trailMode = mode;
    trailScale = scale;
    for (int i = 0; i < trailCount; ++i) {
        if (!trails[i].Init(pointCount, mode, lifetime, width, scale))
            return false;
    }
    return true;
}

TrailMgr::TrailMgr()
{
}
