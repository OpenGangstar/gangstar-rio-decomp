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

class GSCashShopMenu : public StateBase {
public:
    static const Rtti sRtti;
};

class GSRespectShopMenu : public StateBase {
public:
    static const Rtti sRtti;
};

class StateMachine {
public:
    static StateMachine *getInstance();
    StateBase *getState();

    StateBase *getCurrentState() const { return states.size() == 0 ? 0 : states.back(); }

private:
    unsigned char unknown_00[16];
    std::vector<StateBase *, GameAllocator<StateBase *> > states;
};

class CashShopLayout {
public:
    void inAppShopDisplayedMessage(int titleId, int messageId);
};

class RespectShopLayout {
public:
    void inAppShopDisplayedMessage(int titleId, int messageId);
};

// Partial layout.
class MenuMgr {
public:
    static MenuMgr *getInstance();

    unsigned char unknown_00[0x2c];
    RespectShopLayout *respectShop;
    CashShopLayout *cashShop;
};

// Shows a message about a purchase in the shop that is open.
void InAppShopDisplayedMessage(int titleId)
{
    StateBase *state = StateMachine::getInstance()->getCurrentState();
    if (state && state->isKindOf(&GSCashShopMenu::sRtti)) {
        MenuMgr::getInstance()->cashShop->inAppShopDisplayedMessage(titleId, 4340);
        return;
    }
    state = StateMachine::getInstance()->getState();
    if (state && state->isKindOf(&GSRespectShopMenu::sRtti))
        MenuMgr::getInstance()->respectShop->inAppShopDisplayedMessage(titleId, 4341);
}
