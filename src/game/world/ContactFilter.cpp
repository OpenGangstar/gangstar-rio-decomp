// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// The class shape follows gangstar-mv-decomp src/game/world/PhysicAttributes.cpp.

void operator delete(void* pointer);

class b2Fixture;

class b2ContactFilter {
public:
    virtual ~b2ContactFilter() {}
    virtual bool ShouldCollide(b2Fixture* first, b2Fixture* second);
};

class ContactFilter : public b2ContactFilter {
public:
    // Stand-in for users elsewhere in the retail file: without used GCC does not emit this function.
    __attribute__((used)) virtual ~ContactFilter() {}
    virtual bool ShouldCollide(b2Fixture* first, b2Fixture* second);
};
