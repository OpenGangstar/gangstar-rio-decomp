// FLAGS: -O3 -fstack-protector -fno-strict-aliasing -fsigned-char -fno-tree-vrp
// Unfinished candidates adapted from gangstar-mv-decomp src/game/scripting/EventManager.cpp.
// _attach: 4 of 190 words differ from +0x294. The inlined _Rb_tree::_M_insert_unique_ has two
// blocks that call _M_insert_unique for the end hint and for the key after the hint; they stand in
// the other order. Without -fno-tree-vrp more of its return blocks move (22 words). Also tried: other
// forms of the branches, 19 other optimization flags and inliner limits.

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
