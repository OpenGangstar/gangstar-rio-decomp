// FLAGS: -O3 -fstack-protector -fno-strict-aliasing -fsigned-char
// Adapted from gangstar-mv-decomp src/game/scripting/EventManager.cpp.

#include "EventManager.h"

// The library functions of the receiver list are part of the retail unit. With them GCC orders the
// operands of the end tests in the released list as in retail.
template class std::list<IEventReceiver*, GameAllocator<IEventReceiver*> >;

bool EventManager::_detach(int eventID, IEventReceiver* receiver)
{
    ReceiverMap::iterator entry = receivers.find(eventID);
    if (entry != receivers.end()) {
        ReceiverList& list = entry->second;
        for (ReceiverList::iterator it = list.begin(); it != list.end(); ++it) {
            if (*it == receiver) {
                list.erase(it);
                if (list.empty())
                    receivers.erase(eventID);
                return true;
            }
        }
    }
    return false;
}
