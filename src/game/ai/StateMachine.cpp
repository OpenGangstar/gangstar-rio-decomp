// FLAGS: -O3 -fstack-protector -fno-strict-aliasing -fsigned-char
// FLAGS: --param large-unit-insns=1 --param inline-unit-growth=15
// Adapted from gangstar-mv-decomp src/game/ai/StateMachine.cpp.
// recurseDraw calls vector::size() out of line in retail. The two parameters stand in
// for the inlining budget of the original translation unit; their values are not known.
// popState and update need a larger budget and are in StateMachineUpdate.cpp.

#include "StateMachine.h"

bool StateMachine::isDrawable()
{
    return states.size() && states.back()->isDrawable();
}

void StateMachine::draw() const
{
    if (states.size()) {
        drawing = true;
        states.back()->draw(this);
        drawing = false;
    }
}

void StateMachine::recurseDraw() const
{
    if (drawing) {
        int previous = drawIndex;
        if (drawIndex == -1) drawIndex = states.size() - 1;
        if (drawIndex) {
            --drawIndex;
            states[drawIndex]->draw(this);
        }
        drawIndex = previous;
    }
}

void StateMachine::draw2d() const
{
    if (states.size()) {
        drawing = true;
        states.back()->draw2d(this);
        drawing = false;
    }
}

int StateMachine::getDrawingLayer() const { return -1; }

void StateMachine::sleep()
{
    for (StateBase** it = states.end().base(); it != states.begin().base();)
        (*--it)->sleep(this);
}

void StateMachine::wakeup()
{
    for (std::vector<StateBase*>::iterator it = states.begin(); it != states.end(); ++it)
        (*it)->wakeup(this);
}

void StateMachine::wakeupCurrentState()
{
    if (states.size() && states.back())
        states.back()->wakeup(this);
}

void StateMachine::_switchState(StateBase* value)
{
    while (states.size()) {
        states.back()->dtor(this);
        delete states.back();
        states.pop_back();
    }
    _pushState(value);
}

void StateMachine::_trace(const char*) const {}

double StateMachine::getTimeStamp() const { return timestamp; }

StateMachine::StateMachine()
    : states(), timestamp(0.0), drawIndex(-1), drawing(false)
{
}

StateMachine::~StateMachine()
{
}

StateBase* StateMachine::getState()
{
    return states.size() ? states.back() : 0;
}

bool StateMachine::s_isBeforSplashScreen = true;
