// FLAGS: -O3 -fstack-protector -fno-strict-aliasing -fsigned-char
// Unfinished candidates adapted from gangstar-mv-decomp src/game/scripting/EventManager.cpp.
// _attach: right size (760); GCC emits the return blocks of the inlined
// _Rb_tree::_M_insert_unique_ in another order, 22 of 190 words from +0x110.

#include "../../src/game/scripting/EventManager.h"

bool EventManager::_attach(int eventID, IEventReceiver* receiver)
{
    ReceiverMap::iterator entry = receivers.find(eventID);
    if (entry == receivers.end()) {
        receivers[eventID].push_back(receiver);
    } else {
        for (ReceiverList::iterator it = entry->second.begin(); it != entry->second.end(); ++it) {
            if (*it == receiver)
                return false;
        }
        entry->second.push_back(receiver);
    }
    return true;
}
