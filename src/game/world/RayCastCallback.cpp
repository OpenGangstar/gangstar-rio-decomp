// FLAGS: -O3 -fno-strict-aliasing
class b2Fixture;
struct b2Vec2;
struct b2RayCastInput;
class LevelObject;

class b2RayCastCallback {
public:
    virtual ~b2RayCastCallback() {}
    virtual float ReportFixture(b2Fixture *fixture, const b2Vec2 &point, const b2Vec2 &normal, float fraction,
                                const b2RayCastInput &input, int child) = 0;
};

class RayCastCallback : public b2RayCastCallback {
public:
    RayCastCallback();
    RayCastCallback(LevelObject *ignored, float startHeight, float endHeight);
    // Stand-in for users elsewhere in the retail file: without used GCC does not emit this function.
    __attribute__((used)) virtual ~RayCastCallback() {}
    virtual float ReportFixture(b2Fixture *fixture, const b2Vec2 &point, const b2Vec2 &normal, float fraction,
                                const b2RayCastInput &input, int child);

private:
    LevelObject *ignored;
    b2Fixture *fixture;
    float normalX;
    float normalY;
    bool unknown_14;
    bool unknown_15;
    float startHeight;
    float endHeight;
    float fraction;
    int child;
};

RayCastCallback::RayCastCallback()
{
}

RayCastCallback::RayCastCallback(LevelObject *ignored, float startHeight, float endHeight)
    : ignored(ignored), fixture(0), startHeight(startHeight), endHeight(endHeight), fraction(1.0f)
{
}
