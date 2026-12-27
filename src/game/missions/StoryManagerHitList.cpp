// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Kept apart from StoryManager.cpp, where this function changes how GCC compiles
// updateHitList.
#include "StoryManager.h"

// Writes the targets to the console, indented by depth.
void StoryManager::printHitList(const ObjectList &targets, bool keepKnockedOut, int depth) const
{
    if (targets.begin() != targets.end()) {
        glf::Console::Println("\n");
        for (int i = 0; i < depth; ++i)
            glf::Console::Println("\t");
        glf::Console::Println("HitList:\n");
    }
    for (ObjectList::const_iterator position = targets.begin(); position != targets.end(); ++position) {
        LevelObject *target = *position;
        bool killed = false;
        if (!target->isEnabled()) {
            killed = true;
        } else if (target->kind->isVehicle) {
            if (static_cast<Vehicle *>(target)->isWrecked())
                killed = true;
        } else if (target->isDead()) {
            killed = true;
        } else if ((target->kind->kinds & LevelObject::KIND_CHARACTER) && !keepKnockedOut &&
                   static_cast<Character *>(target)->isKnockedOut()) {
            killed = true;
        }
        for (int i = 0; i < depth; ++i)
            glf::Console::Println("\t");
        glf::Console::Println("\t[%s]", target->getIdString().c_str());
        if (killed)
            glf::Console::Println(" KILLED");
        glf::Console::Println("\n");
    }
}
