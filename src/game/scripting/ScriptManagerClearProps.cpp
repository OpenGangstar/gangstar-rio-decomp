// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Release of the loaded props. ScriptManager.cpp keeps the callers of the other members.
#include "ScriptManager.h"

// Retail's unit has these two destructors out of line as well. With both instantiated, GCC expands the
// destructor of Prop inside the loop of delete[] in the same order as retail.
template GameString::~basic_string();
template boost::intrusive_ptr<glitch::scene::ISceneNode>::~intrusive_ptr();

void ScriptManager::clearProps()
{
    delete[] props;
    props = 0;
}
