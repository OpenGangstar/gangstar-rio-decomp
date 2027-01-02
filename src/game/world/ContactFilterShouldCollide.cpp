// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-tree-dce
// ContactFilter::ShouldCollide; the destructors are in ContactFilter.cpp. Without -fno-tree-dce only the operand order
// of the last subtraction differs from retail.
//
// The class shape and the filter tests follow gangstar-mv-decomp src/game/world/PhysicAttributes.cpp;
// the rest of ShouldCollide differs in Rio. Members named unknown have no known meaning, and the
// role of the objects with type flag 2 is inferred from the use of their fields only.

typedef unsigned long long uint64;

void operator delete(void* pointer);

struct b2Filter {
    unsigned short categoryBits;
    unsigned short maskBits;
    short groupIndex;
};

class b2Body {
public:
    void* GetUserData() const { return userData; }

private:
    unsigned char unknown0[164];
    void* userData;  // +164
};

class b2Fixture {
public:
    const b2Filter& GetFilterData() const { return filter; }
    const b2Body* GetBody() const { return body; }

private:
    unsigned char unknown0[32];
    b2Body* body;  // +32
    unsigned char unknown36[16];
    b2Filter filter;  // +52
};

class b2ContactFilter {
public:
    virtual ~b2ContactFilter() {}
    virtual bool ShouldCollide(b2Fixture* first, b2Fixture* second);
};

// Shared description of an object type.
struct ObjectTypeInfo {
    unsigned char unknown0[16];
    int type;  // +16
    int unknown20;
    uint64 flags;  // +24
    bool unknown32;
};

class LevelObject {
public:
    enum { TYPE_OWNED = 20 };
    enum { FLAG_CARRIER = 2 };

    virtual void slot0(); virtual void slot1(); virtual void slot2(); virtual void slot3();
    virtual void slot4(); virtual void slot5(); virtual void slot6(); virtual void slot7();
    virtual void slot8(); virtual void slot9(); virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14(); virtual void slot15();
    virtual void slot16(); virtual void slot17(); virtual void slot18(); virtual void slot19();
    virtual void slot20(); virtual void slot21(); virtual void slot22(); virtual void slot23();
    virtual void slot24(); virtual void slot25(); virtual void slot26(); virtual void slot27();
    virtual void slot28(); virtual void slot29(); virtual void slot30(); virtual void slot31();
    virtual void slot32(); virtual void slot33(); virtual void slot34(); virtual void slot35();
    virtual void slot36(); virtual void slot37(); virtual void slot38(); virtual void slot39();
    virtual void slot40(); virtual void slot41(); virtual void slot42(); virtual void slot43();
    virtual void slot44(); virtual void slot45(); virtual void slot46(); virtual void slot47();
    virtual void slot48(); virtual void slot49(); virtual void slot50(); virtual void slot51();
    virtual void slot52(); virtual void slot53(); virtual void slot54(); virtual void slot55();
    virtual void slot56(); virtual void slot57(); virtual void slot58(); virtual void slot59();
    virtual void slot60(); virtual void slot61(); virtual void slot62(); virtual void slot63();
    virtual void slot64(); virtual void slot65(); virtual void slot66(); virtual void slot67();
    virtual void slot68(); virtual void slot69(); virtual void slot70(); virtual void slot71();
    virtual void slot72(); virtual void slot73(); virtual void slot74(); virtual void slot75();
    virtual void slot76(); virtual void slot77(); virtual void slot78(); virtual void slot79();

    int getType() const { return info->type; }
    bool isCarrier() const { return (info->flags & FLAG_CARRIER) != 0; }
    bool canBeCarried() const { return info->unknown32; }

private:
    unsigned char unknown4[72];
    const ObjectTypeInfo* info;  // +76
};

class OwnedObject : public LevelObject {
public:
    const LevelObject* getOwner() const { return owner; }

private:
    unsigned char unknown80[36];
    const LevelObject* owner;  // +116
};

class CarriedObject : public LevelObject {
public:
    bool isUnknown156() const { return unknown156 != 0; }
    bool hasUnknown2012() const
    {
        if (unknown2000 <= 0)
            return false;
        return *unknown2012 != 0;
    }

private:
    unsigned char unknown80[76];
    const void* unknown156;  // a pointer: GCC expects it to be set
    unsigned char unknown160[1840];
    int unknown2000;
    unsigned char unknown2004[8];
    const int* unknown2012;
};

class CarrierObject : public LevelObject {
public:
    virtual LevelObject* getCarriedObject();  // slot 80

    bool hasState(uint64 mask) const { return (states & mask) == mask; }
    bool isUnknown2735() const { return unknown2735; }

private:
    unsigned char unknown80[2152];
    uint64 states;  // +2232
    unsigned char unknown2240[495];
    bool unknown2735;
};

struct PhysicsBodyData {
    LevelObject* owner;
};

class ContactFilter : public b2ContactFilter {
public:
    // Defined in the class in retail, where the symbol is weak; ContactFilter.cpp holds the matching copy.
    virtual inline ~ContactFilter();
    virtual bool ShouldCollide(b2Fixture* first, b2Fixture* second);
};

// The name is inferred. The attribute keeps a copy of the function, so that GCC inlines it into ShouldCollide late; that
// gives the retail registers and the second "return true" at the end.
__attribute__((used)) inline bool shouldObjectsCollide(const PhysicsBodyData* info1, const PhysicsBodyData* info2)
{
    if (info1->owner && info2->owner) {
        CarrierObject* carrier = 0;
        CarriedObject* carried = 0;
        if (info1->owner->isCarrier() && info2->owner->canBeCarried()) {
            carried = static_cast<CarriedObject*>(info2->owner);
            carrier = static_cast<CarrierObject*>(info1->owner);
        } else if (info2->owner->isCarrier() && info1->owner->canBeCarried()) {
            carried = static_cast<CarriedObject*>(info1->owner);
            carrier = static_cast<CarrierObject*>(info2->owner);
        }
        if (carrier) {
            if (carried == carrier->getCarriedObject() && carrier->hasState(2ULL << 32))
                return false;
            if (carried->isUnknown156() && !carried->hasUnknown2012() && carrier->isUnknown2735())
                return false;
        }
        if (info1->owner->getType() == LevelObject::TYPE_OWNED) {
            const LevelObject* owner = static_cast<const OwnedObject*>(info1->owner)->getOwner();
            if (owner && owner == info2->owner)
                return false;
        }
        if (info2->owner->getType() == LevelObject::TYPE_OWNED) {
            const LevelObject* owner = static_cast<const OwnedObject*>(info2->owner)->getOwner();
            if (owner && owner == info1->owner)
                return false;
        }
    }
    return true;
}

bool ContactFilter::ShouldCollide(b2Fixture* first, b2Fixture* second)
{
    const b2Filter& filter1 = first->GetFilterData();
    const b2Filter& filter2 = second->GetFilterData();
    if (filter1.categoryBits == 0 && filter1.groupIndex == 0 && filter1.maskBits == 0)
        return false;
    if (filter2.categoryBits == 0 && filter2.groupIndex == 0 && filter2.maskBits == 0)
        return false;
    const bool collide = ((filter1.categoryBits == 0 || filter2.categoryBits == 0) && filter1.groupIndex == filter2.groupIndex)
        || ((filter1.maskBits & filter2.categoryBits) != 0 && (filter1.categoryBits & filter2.maskBits) != 0);
    if (!collide)
        return false;

    const PhysicsBodyData* info1 = static_cast<const PhysicsBodyData*>(first->GetBody()->GetUserData());
    if (!info1)
        return true;
    const PhysicsBodyData* info2 = static_cast<const PhysicsBodyData*>(second->GetBody()->GetUserData());
    if (!info2)
        return true;
    return shouldObjectsCollide(info1, info2);
}
