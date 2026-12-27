// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "../core/LibraryContainers.h"

struct Rtti {
    const char *name;
    const Rtti *parent;
};

class StateBase {
public:
    virtual ~StateBase();
    virtual const Rtti *getRtti() const;

    bool isKindOf(const Rtti *type) const
    {
        for (const Rtti *rtti = getRtti(); rtti; rtti = rtti->parent) {
            if (rtti == type)
                return true;
        }
        return false;
    }
};

class GSCustomShopMenu : public StateBase {
public:
    static const Rtti sRtti;
};

class StateMachine {
public:
    static StateMachine *getInstance();

    StateBase *getCurrentState() const { return states.size() == 0 ? 0 : states.back(); }

private:
    unsigned char unknown_00[16];
    std::vector<StateBase *, GameAllocator<StateBase *> > states;
};

// Returns the current state when it is a shop menu.
GSCustomShopMenu *GetShopState()
{
    StateBase *state = StateMachine::getInstance()->getCurrentState();
    if (state && state->isKindOf(&GSCustomShopMenu::sRtti))
        return static_cast<GSCustomShopMenu *>(state);
    return 0;
}
