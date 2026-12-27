// FLAGS: -O3 -fstack-protector -fno-strict-aliasing -fsigned-char
// Adapted from gangstar-mv-decomp src/game/ai/StateMachine.cpp.
// Separate from StateMachine.cpp because that file limits the inlining budget.

#include "StateMachine.h"

void StateMachine::popState()
{
    if (states.size()) {
        states.back()->dtor(this);
        delete states.back();
        states.pop_back();
        if (states.size()) states.back()->resume(this);
    }
}

void StateMachine::update(double value)
{
    timestamp = value;
    if (states.size()) {
        if (s_isInMainMenu || s_isMissionIntro || s_isBeingBusted) {
            // Separate counter and index: GCC keeps both registers as retail does.
            for (unsigned int n = 0, i = 0; n < states.size(); i = ++n)
                states[i]->update(this);
        } else {
            states.back()->update(this);
        }
    }
}
