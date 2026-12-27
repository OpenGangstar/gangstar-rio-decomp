// FLAGS: -O3 -fstack-protector -fno-strict-aliasing -fsigned-char
// Retail inlined the growth of the state stack here, so this file uses the complete containers.

#define GAME_LIBRARY_CONTAINERS
#define GAME_VECTOR_GROWTH
#include "StateMachine.h"

namespace glf {
void AndroidSetClearFrames(int count);
}

void StateMachine::_pushState(StateBase* value)
{
    glf::AndroidSetClearFrames(10);
    if (states.size() && !s_isFailure)
        states.back()->pause(this);
    states.push_back(value);
    states.back()->ctor(this);
}
