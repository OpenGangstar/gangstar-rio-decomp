// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// GS3DStuff::forceDespawn(int), after gangstar-mv-decomp, src/game/rendering/GS3DStuff.cpp.
// Partial layouts; most member names are inferred.
struct ObjectType {
    unsigned char unknown_00[16];
    int type;
};

class LevelObject {
public:
    bool isActor() const;
    int getType() const { return objectType->type; }

    void *vtable;
    unsigned int unknown_04;
    unsigned int flags;
    unsigned char unknown_0c[8];
    LevelObject *next;
    unsigned char unknown_18[52];
    const ObjectType *objectType;
};

class Vehicle : public LevelObject {
};

class Player : public LevelObject {
public:
    static Player *s_player;

    unsigned char unknown_050[1824];
    Vehicle *stealVehicle; // +0x770
    unsigned char unknown_774[200];
    LevelObject *moveTarget; // +0x83c
    LevelObject *getMoveTarget() const { return moveTarget; }
    unsigned char unknown_840[844];
    Vehicle *lastUsedVehicle; // +0xb8c
};

class GameObjectManager {
public:
    LevelObject *GetFirst(int list) const;
    LevelObject *disable(LevelObject *object, bool now);
};

class GS3DStuff {
public:
    static void forceDespawn(int type);

private:
    static GameObjectManager *gom;
};

// Disables every despawnable object of a type, except those that the player still needs.
// Reading only moveTarget through an accessor gives the operand order of the three pointer comparisons.
void GS3DStuff::forceDespawn(int type)
{
    LevelObject *object = gom->GetFirst(0);
    const Player *player = Player::s_player;
    while (object) {
        bool despawned = false;
        if (type == object->getType()
            && ((object->isActor() && (object->flags & 0x800)) || (!object->isActor() && (object->flags & 0x890)))) {
            if (object != player->getMoveTarget() && object != player->stealVehicle
                && object != player->lastUsedVehicle) {
                object = gom->disable(object, false);
                despawned = true;
            }
        }
        if (!despawned)
            object = object->next;
    }
}
