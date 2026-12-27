// FLAGS: -O3 -fstack-protector -fno-strict-aliasing -fsigned-char
// Adapted from gangstar-mv-decomp src/game/scripting/EventManager.cpp.

#include "EventManager.h"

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
