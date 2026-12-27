// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// SpawnMgr::PostLoadAll, apart from SpawnMgr.cpp because it needs the C declarations of sqrt.

#include "SpawnMgr.h"

extern "C" double sqrt(double value);
extern "C" float sqrtf(float value);

// Metatypes of the spawn points at the safehouses; names inferred from the lists that receive them.
enum { SAFEHOUSE_AIRCRAFT = 423, SAFEHOUSE_BOAT = 425, SAFEHOUSE_CAR = 437 };

typedef std::vector<SpawnZone *, GameAllocator<SpawnZone *> > SpawnZones;
typedef std::vector<SpawnPoint *, GameAllocator<SpawnPoint *> > SpawnPoints;

void SpawnMgr::PostLoadAll()
{
    gSpawnInfos[0].innerRadius = gSpawnInfos[0].constants->unknown_08;
    gSpawnInfos[0].outerRadius = gSpawnInfos[0].constants->unknown_10;
    gSpawnInfos[1].innerRadius = gSpawnInfos[1].constants->unknown_08;
    gSpawnInfos[1].outerRadius = gSpawnInfos[1].constants->unknown_10;
    gSpawnInfos[2].innerRadius = gSpawnInfos[2].constants->unknown_08;
    gSpawnInfos[2].outerRadius = gSpawnInfos[2].constants->unknown_10;
    // The last circle takes the constants of the first one, as in retail.
    gSpawnInfos[5].innerRadius = gSpawnInfos[0].constants->unknown_08;
    gSpawnInfos[5].outerRadius = gSpawnInfos[0].constants->unknown_10;

    for (int i = 0; i < 6; ++i) {
        gSpawnInfos[i].innerRadiusSQ = gSpawnInfos[i].innerRadius;
        gSpawnInfos[i].outerRadiusSQ = gSpawnInfos[i].outerRadius;
        gSpawnInfos[i].innerRadius = sqrt(gSpawnInfos[i].innerRadius);
        gSpawnInfos[i].outerRadius = sqrt(gSpawnInfos[i].outerRadius);
    }
    for (int i = 0; i < 6; ++i) {
        gSpawnCst[i].innerRadiusSQ = gSpawnCst[i].unknown_08;
        gSpawnCst[i].outerRadiusSQ = gSpawnCst[i].unknown_10;
        gSpawnCst[i].unknown_08 = sqrtf(gSpawnCst[i].unknown_08);
        gSpawnCst[i].unknown_10 = sqrtf(gSpawnCst[i].unknown_10);
    }

    for (SpawnZones::iterator zone = zones.begin(); zone != zones.end(); ++zone)
        (*zone)->PostLoad();
    for (SpawnPoints::iterator point = points.begin(); point != points.end(); ++point)
        if ((*point)->metatype == SAFEHOUSE_CAR)
            safehouseCars.push_back(*point);
    for (SpawnPoints::iterator point = points.begin(); point != points.end(); ++point)
        if ((*point)->metatype == SAFEHOUSE_BOAT)
            safehouseBoats.push_back(*point);
    for (SpawnPoints::iterator point = points.begin(); point != points.end(); ++point)
        if ((*point)->metatype == SAFEHOUSE_AIRCRAFT)
            safehouseAircraft.push_back(*point);
}
