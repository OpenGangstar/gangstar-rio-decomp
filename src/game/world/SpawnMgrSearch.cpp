// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Searches among the spawn points of SpawnMgr. Parameter names are inferred.

#include "SpawnMgr.h"

namespace glitch {
namespace video {
class SColor {
public:
    SColor(unsigned int alpha, unsigned int red, unsigned int green, unsigned int blue)
    {
        r = red;
        g = green;
        b = blue;
        a = alpha;
    }

    void set(unsigned int alpha, unsigned int red, unsigned int green, unsigned int blue)
    {
        a = alpha;
        r = red;
        g = green;
        b = blue;
    }

    unsigned char r, g, b, a;
};
}
}

class GS3DStuff {
public:
    static void drawLine(Vector3 from, Vector3 to, float height, glitch::video::SColor color);
    static void drawCircle(const Vector3 &center, float radius, unsigned int segments,
                           const glitch::video::SColor &color);
};

// Returns the nearest point of a type without an object nearby. Objects that are
// not actors are removed when removesActors is set. A variant of -1 fits all.
LevelObject *SpawnMgr::GetClosestFreeSpawnPoint(const Vector3 &position, int type, int variant,
    bool removesActors) const
{
    const int count = points.size();
    if (!count)
        return 0;
    LevelObject *closest = 0;
    Vector3 best;
    for (int i = 0; i != count; ++i) {
        if (points[i]->spawnType == type && (variant == -1 || points[i]->unknown_8c == variant)) {
            LevelObject *neighbor = points[i]->getCloseNeighbors(
                points[i]->GetPosition(), static_cast<SpawnType::Enum>(points[i]->spawnType), 0);
            if (neighbor) {
                if (removesActors && !neighbor->isActor())
                    GameObjectManager::sGom.despawn(neighbor);
                else
                    continue;
            }
            const Vector3 offset = points[i]->GetPosition() - position;
            if (!closest || best.getLengthSQ() > offset.getLengthSQ()) {
                closest = points[i];
                best = offset;
            }
        }
    }
    return closest;
}

// Marks the points of a type: white where an object can appear, red elsewhere.
void SpawnMgr::debugSpawnPoint(int type, int variant) const
{
    for (int i = 0; i < points.size(); ++i) {
        if (points[i]->spawnType == type && (variant == -1 || points[i]->unknown_8c == variant)) {
            glitch::video::SColor color(255, 255, 255, 255);
            if (points[i]->hasCloseNeighbors(points[i]->GetPosition(),
                                             static_cast<SpawnType::Enum>(points[i]->spawnType), 0))
                color.set(255, 255, 0, 0);
            Vector3 position = points[i]->GetPosition();
            position.Z = Player::s_player->GetPosition().Z + 100.0f;
            GS3DStuff::drawCircle(position, 50.0f, 360, color);
            GS3DStuff::drawLine(position, Player::s_player->GetPosition(), 0.0f, color);
        }
    }
}
