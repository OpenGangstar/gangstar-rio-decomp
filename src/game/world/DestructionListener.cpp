// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Names follow gangstar-mv-decomp (src/game/world/PhysicAttributes.cpp) where the
// operation is the same; the layouts are partial and were checked against Rio.
class b2Joint;
struct Character;

struct PhysicOwner {
    unsigned char unknown_00[12];
    Character *character;
};

struct PhysicBody {
    unsigned char unknown_00[0xa4];
    PhysicOwner *owner;
};

class b2Fixture {
public:
    unsigned char unknown_00[0x20];
    PhysicBody *body;
};

struct ContactTarget {
    unsigned char unknown_00[0x20];
    PhysicBody *body;
    unsigned char unknown_24[0x16];
    bool unknown_3a;
};

struct Character {
    void resetContact()
    {
        if (contactFlag554 && contactTarget && !contactTarget->unknown_3a)
            contactTarget->body->owner->character = 0;
        contactFlag554 = false;
        contactFlag557 = true;
        contactFlag558 = false;
        contactFlag559 = false;
        contactState = 4;
        contactIndex = -1;
        contactAmount = 0.0f;
        contactTarget = 0;
        contactFlag5b0 = false;
    }

    unsigned char unknown_000[0x554];
    bool contactFlag554;
    unsigned char unknown_555[2];
    bool contactFlag557;
    bool contactFlag558;
    bool contactFlag559;
    int contactState;
    int contactIndex;
    float contactAmount;
    unsigned char unknown_568[0x44];
    ContactTarget *contactTarget;
    bool contactFlag5b0;
};

class DestructibleInfo {
public:
    void Deinit();

    int unknown_000;
    b2Fixture *fixture;
    unsigned char unknown_008[356];
};

extern DestructibleInfo gDestructibles[10];

struct TracksFixture {
    explicit TracksFixture(b2Fixture *const &fixture_) : fixture(fixture_) {}
    bool operator()(const DestructibleInfo &info) const { return !(fixture != info.fixture); }

    b2Fixture *const &fixture;
};

// Finds the slot that tracks a fixture. Retail tests the ten slots in two rounds of
// four and a remainder of two, as libstdc++ searches random-access ranges.
template <typename Predicate>
static inline DestructibleInfo *findDestructible(Predicate matches)
{
    DestructibleInfo *info = gDestructibles;
    for (int round = 0; round < 2; ++round) {
        if (matches(*info))
            return info;
        ++info;
        if (matches(*info))
            return info;
        ++info;
        if (matches(*info))
            return info;
        ++info;
        if (matches(*info))
            return info;
        ++info;
    }
    if (matches(*info))
        return info;
    ++info;
    if (matches(*info))
        return info;
    return 0;
}

class DestructionListener {
public:
    __attribute__((used)) virtual ~DestructionListener() {}
    virtual void SayGoodbye(b2Joint *joint);
    virtual void SayGoodbye(b2Fixture *fixture);
};

void DestructionListener::SayGoodbye(b2Joint *)
{
}

void DestructionListener::SayGoodbye(b2Fixture *fixture)
{
    DestructibleInfo *info = findDestructible(TracksFixture(fixture));
    if (info)
        info->Deinit();

    Character *character = fixture->body->owner->character;
    if (character)
        character->resetContact();
}
