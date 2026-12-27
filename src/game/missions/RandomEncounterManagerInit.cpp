// FLAGS: -O3 -fno-strict-aliasing -fsigned-char

#include "RandomEncounterManager.h"

// Loads the records and moves all markers to list 3.
void RandomEncounterManager::init()
{
    load("./RandomEncounters.gmap");
    for (int list = 0; list < 5; ++list) {
        if (list == 3)
            continue;
        LevelObject *next = GameObjectManager::sGom.GetFirst(list);
        while (next) {
            LevelObject *object = next;
            next = object->next;
            const int type = object->getType();
            if (type == 28 || type == 29) {
                GameObjectManager::sGom.Remove(object);
                if (gDebugRandomEncounter)
                    glf::Console::Println("REMOVING %s from list %i\n", object->name, list);
                GameObjectManager::sGom.Add(object, 3);
            }
        }
    }
    LevelObject *next = GameObjectManager::sGom.GetFirst(3);
    while (next) {
        LevelObject *object = next;
        next = object->next;
        if (object->getType() == 28)
            static_cast<ParentMarker *>(object)->setupChildren();
    }
}
