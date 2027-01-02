// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Only the constructors are rebuilt here; the member names are unknown.
struct Vector3 {
    Vector3() : X(0.0f), Y(0.0f), Z(0.0f) {}

    float X, Y, Z;
};

class b2Fixture;

class b2QueryCallback {
public:
    virtual ~b2QueryCallback() {}
    virtual bool ReportFixture(b2Fixture *fixture) = 0;
};

enum EAABBQueryType { AABB_QUERY_NONE };

class AABBQueryCallback : public b2QueryCallback {
public:
    AABBQueryCallback();
    AABBQueryCallback(EAABBQueryType type);
    // Stand-in for users elsewhere in the retail file: without used GCC does not emit this function.
    __attribute__((used)) virtual ~AABBQueryCallback() {}
    virtual bool ReportFixture(b2Fixture *fixture);

private:
    EAABBQueryType type;
    int unknown_08[7];
    Vector3 unknown_24;
    int unknown_30;
    int unknown_34[4];
    Vector3 unknown_44;
    int unknown_50[3];
    float unknown_5c;
    Vector3 unknown_60;
    Vector3 unknown_6c;
    Vector3 unknown_78;
    Vector3 unknown_84;
    float unknown_90;
    float unknown_94;
};

AABBQueryCallback::AABBQueryCallback() : unknown_30(0), unknown_5c(-1.0f), unknown_90(1.0f), unknown_94(1.0f)
{
}

AABBQueryCallback::AABBQueryCallback(EAABBQueryType type)
    : type(type), unknown_30(0), unknown_5c(-1.0f), unknown_90(1.0f), unknown_94(1.0f)
{
}
