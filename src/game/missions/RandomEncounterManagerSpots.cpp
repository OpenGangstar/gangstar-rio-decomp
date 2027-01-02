// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param large-unit-insns=100 --param inline-unit-growth=0
// The inlining limits are fitted and stand for the size of retail's larger source file: without them
// RandomEncounterManager::findClosestRandomEncounterSpot() has 440 bytes in place of 448.
// Retail had reached the inlining limit of the source file: the last call of
// vector::size() is not inlined.
#include "RandomEncounterManager.h"

// Picks one of the spots of the metatype at random.
LevelObject *RandomEncounterManager::findClosestRandomEncounterSpot(const glitch::core::vector3d<float> &,
                                                                    int metatype) const
{
    std::vector<LevelObject *, GameAllocator<LevelObject *> > spots;
    if (gDebugRESpot)
        glf::Console::Println("SEARCHING FOR MARKER [%i]\n", metatype);
    for (LevelObject *object = GameObjectManager::sGom.GetFirst(3); object; object = object->next) {
        if (object->getType() != 29)
            continue;
        if (gDebugRESpot)
            glf::Console::Println("\t[%i %s]\n", object->metatype, object->name);
        if (metatype == object->getMetatype())
            spots.push_back(object);
    }
    LevelObject *spot = 0;
    if (spots.size()) {
        spot = spots[lrand48() % spots.size()];
        if (gDebugRESpot)
            glf::Console::Println("FOUND %i SELECTED [%i %s]\n", spots.size(), spot->metatype, spot->name);
    } else if (gDebugRESpot) {
        glf::Console::Println("NOT FOUND\n");
    }
    return spot;
}
