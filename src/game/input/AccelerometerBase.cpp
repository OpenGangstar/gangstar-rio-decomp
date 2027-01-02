// FLAGS: -fno-strict-aliasing
// Adapted from gangstar-mv-decomp src/game/input/AccelerometerBase.cpp; the
// layout, constants and logic below follow Rio.
extern "C" double atan2(double, double);
extern "C" double fabs(double);

namespace glf {
struct CoreEvent {
    unsigned short type;
    unsigned char unknown_02[18];
    float x;
    float y;
    float z;
};
}

class MenuMgr {
public:
    static MenuMgr *getInstance();

    unsigned char unknown_00[96];
    float sensitivity;  // name inferred
};

class Application {
public:
    static int s_sensor_mode;
};

extern bool isKeyEnabled;

// Declared without inline bodies, so its vtable and destructors are not emitted here.
class IUpdatable {
public:
    virtual ~IUpdatable() {}
    virtual void update(double elapsed);
    virtual bool canUpdate() const;
};

class AccelerometerBase : public IUpdatable {
public:
    AccelerometerBase();
    virtual ~AccelerometerBase();
    virtual void update(double elapsed);
    virtual void moved(float sampleX, float sampleY, float sampleZ);
    void clear();
    void OnEvent(const glf::CoreEvent &event);

private:
    void _calcAngles();
    void _trace(const char *message) const;

    float x;
    float y;
    float z;
    float baselineX;
    float baselineY;
    float baselineZ;
    float minX;
    float minY;
    float minZ;
    float maxX;
    float maxY;
    float maxZ;
    float angleX;
    float curX;
    float angleY;
    float curY;
    float angleZ;
    float curZ;
    static const float EPSILON;
};

class IEvent {
public:
    explicit IEvent(int eventId) : id(eventId) {}
    virtual ~IEvent() {}
    virtual int getEventID() const;

protected:
    int id;
};

class EventManager {
public:
    static EventManager *getInstance();
    void raise(const IEvent &event);
};

class EvAcceleration : public IEvent {
public:
    EvAcceleration(float accelX, float accelY, float accelZ) : IEvent(6), x(accelX), y(accelY), z(accelZ) {}

    float x;
    float y;
    float z;
};

static const float EPSILON = 0.001f;
static const float HALF_PI = 1.5707964f;

AccelerometerBase::AccelerometerBase()
{
    x = y = z = 0.0f;
    angleX = angleY = angleZ = 0.0f;
    _calcAngles();
    clear();
}

AccelerometerBase::~AccelerometerBase()
{
}

void AccelerometerBase::_trace(const char *) const
{
}

void AccelerometerBase::_calcAngles()
{
    angleX = curX;
    if (fabs(x) < EPSILON)
        curX = angleX > 0.0f ? HALF_PI : -HALF_PI;
    else
        curX = atan2(y, x);
    angleY = curY;
    if (fabs(y) < EPSILON)
        curY = angleY > 0.0f ? HALF_PI : -HALF_PI;
    else
        curY = atan2(z, y);
    angleZ = curX;
    if (fabs(z) < EPSILON)
        curZ = angleZ > 0.0f ? HALF_PI : -HALF_PI;
    else
        curZ = atan2(x, z);
}

void AccelerometerBase::clear()
{
    baselineX = x;
    baselineY = y;
    baselineZ = z;
    minX = maxX = z;
}

void AccelerometerBase::moved(float sampleX, float sampleY, float sampleZ)
{
    float tiltX = sampleX * MenuMgr::getInstance()->sensitivity * !isKeyEnabled;
    float tiltY = sampleY * MenuMgr::getInstance()->sensitivity * !isKeyEnabled;
    float tiltZ = sampleZ * MenuMgr::getInstance()->sensitivity * !isKeyEnabled;
    switch (Application::s_sensor_mode) {
    case 1:
        x = tiltX;
        y = tiltY;
        z = tiltZ;
        break;
    case 2:
        x = tiltY;
        y = -tiltX;
        z = tiltZ;
        break;
    case 3:
        x = tiltZ;
        y = tiltX;
        z = tiltY;
        break;
    case 4:
        x = tiltZ;
        y = -tiltX;
        z = tiltY;
        break;
    }
    minX = minX > sampleX ? sampleX : minX;
    maxX = maxX < sampleX ? sampleX : maxX;
    minY = minY > sampleY ? sampleY : minY;
    maxY = maxY < sampleY ? sampleY : maxY;
    minZ = minZ > sampleZ ? sampleZ : minZ;
    maxZ = maxZ < sampleZ ? sampleZ : maxZ;
    _calcAngles();
    EventManager::getInstance()->raise(EvAcceleration(x, y, z));
}

void AccelerometerBase::update(double)
{
    clear();
}

void AccelerometerBase::OnEvent(const glf::CoreEvent &event)
{
    if (isKeyEnabled)
        moved(0.0f, 0.0f, 0.0f);
    else if (event.type == 212)
        moved(event.x, event.y, event.z);
}

const float AccelerometerBase::EPSILON = 0.001f;
