void operator delete(void *memory);

class StateMachine;

// Run-time type record; the parent link is followed by glf::DynamicCast.
struct Rtti {
    const char *name;
    const Rtti *parent;
};

class StateBase {
public:
    __attribute__((used)) virtual ~StateBase() {}
    virtual const Rtti &GetRtti() const;
    virtual void ctor(const StateMachine *machine);
    virtual void dtor(const StateMachine *machine);
    virtual void pause(const StateMachine *machine);
    virtual void resume(const StateMachine *machine);
    virtual void update(StateMachine *machine);
    virtual void draw(const StateMachine *machine);
    virtual void draw2d(const StateMachine *machine);
    virtual void sleep(const StateMachine *machine);
    virtual void wakeup(const StateMachine *machine);
    virtual bool isDrawable();

    static Rtti sRtti;
};

const Rtti &StateBase::GetRtti() const { return sRtti; }
void StateBase::ctor(const StateMachine *) {}
void StateBase::dtor(const StateMachine *) {}
void StateBase::pause(const StateMachine *) {}
void StateBase::resume(const StateMachine *) {}
void StateBase::update(StateMachine *) {}
void StateBase::draw(const StateMachine *) {}
void StateBase::draw2d(const StateMachine *) {}
void StateBase::sleep(const StateMachine *) {}
void StateBase::wakeup(const StateMachine *) {}
bool StateBase::isDrawable() { return true; }
