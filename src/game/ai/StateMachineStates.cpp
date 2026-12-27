// FLAGS: -O3 -fstack-protector -fno-strict-aliasing -fsigned-char
// The StateMachine templates, instantiated for the states that retail exports.

#include "StateMachine.h"

inline void* operator new(size_t size, const char* file, int line, int hint)
{
    return CustomAlloc(size, file, line, hint);
}

#define StateMachineHeader "../../sources_spec/StateMachine/StateMachine.h"

inline bool StateBase::isKindOf(const RttiInfo& wanted) const
{
    for (const RttiInfo* type = GetRtti(); type; type = type->base) {
        if (type == &wanted)
            return true;
    }
    return false;
}

template <class State>
inline State* StateCast(StateBase* state)
{
    return state && state->isKindOf(State::sRtti) ? static_cast<State*>(state) : 0;
}

template <class State>
State* StateMachine::getStateT()
{
    StateBase* state = states.size() ? states.back() : 0;
    State* result = 0;
    if (state && state->isKindOf(State::sRtti))
        result = static_cast<State*>(state);
    return result;
}

template <class State>
bool StateMachine::isState()
{
    return StateCast<State>(states.size() ? states.back() : 0) != 0;
}

template <class State>
State* StateMachine::pushState()
{
    State* state = new (StateMachineHeader, 95, 1) State;
    _pushState(state);
    return state;
}

#define DECLARE_STATE(Name)      \
    class Name : public StateBase { \
    public:                      \
        static RttiInfo sRtti;   \
    }

DECLARE_STATE(GS3DStuff);
DECLARE_STATE(GSInGameMenu);
DECLARE_STATE(GSCashShopMenu);
DECLARE_STATE(GSCarRentalMenu);
DECLARE_STATE(GSRespectShopMenu);

class GSWeaponShopMenu : public StateBase {
public:
    GSWeaponShopMenu();

    static RttiInfo sRtti;

private:
    unsigned char unknown_04[52];
};

template StateBase* StateMachine::getStateT<StateBase>();
template GSInGameMenu* StateMachine::getStateT<GSInGameMenu>();
template GSCashShopMenu* StateMachine::getStateT<GSCashShopMenu>();
template GSWeaponShopMenu* StateMachine::getStateT<GSWeaponShopMenu>();
template bool StateMachine::isState<GS3DStuff>();
template bool StateMachine::isState<GSWeaponShopMenu>();
template bool StateMachine::isState<GSCarRentalMenu>();
template bool StateMachine::isState<GSRespectShopMenu>();
template bool StateMachine::isState<GSCashShopMenu>();
template GSWeaponShopMenu* StateMachine::pushState<GSWeaponShopMenu>();
