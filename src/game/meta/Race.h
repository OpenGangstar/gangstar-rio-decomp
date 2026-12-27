#ifndef RIO_META_RACE_H
#define RIO_META_RACE_H

#include "../missions/Checkpoint.h"

extern "C" int sprintf(char *text, const char *format, ...);
extern "C" long lrand48();

void CustomFree(void *memory, int category);

typedef glitch::core::vector3d<float> Vector3;

extern bool race_isInRaceMission;

namespace std {

struct _List_node_base {
    _List_node_base *_M_next;
    _List_node_base *_M_prev;

    void unhook(); // Unnamed in retail.
};

}

// Circular list of pointers with the layout of the libstdc++ list.
template <typename T>
class PointerList {
    struct Node : std::_List_node_base {
        T *value;
    };

    class iterator {
    public:
        explicit iterator(std::_List_node_base *node) : node(node) {}
        T *operator*() const { return static_cast<Node *>(node)->value; }
        iterator &operator++()
        {
            node = node->_M_next;
            return *this;
        }
        bool operator!=(const iterator &other) const { return node != other.node; }

        std::_List_node_base *node;
    };

    void erase(iterator position)
    {
        position.node->unhook();
        CustomFree(position.node, 0);
    }

public:
    void remove(const T *value)
    {
        iterator first(header._M_next);
        iterator last(&header);
        while (first != last) {
            iterator next = first;
            ++next;
            if (*first == value)
                erase(first);
            first = next;
        }
    }

private:
    std::_List_node_base header;
};

class InGameTextLayout {
public:
    void setRacePosition(const char *text);
    void setRaceTimer(const char *text);
};

class MenuMgr {
public:
    static MenuMgr *getInstance();
    void AddTrackingSpot(LevelObject *object);
    void ReleaseTrackingSpot(LevelObject *object);

    int unknown_00;
    InGameTextLayout *inGameText;
    unsigned char unknown_08[252 - 8];
    PointerList<LevelObject> trackingSpots;
};

namespace vox {
class EmitterHandle {
public:
    ~EmitterHandle();

private:
    int unknown_00[10];
};
}

class SoundManager {
public:
    static SoundManager *getInstance();
};

// Unnamed in retail; starts a sound that has no position.
vox::EmitterHandle playSound(SoundManager *manager, const char *name, int unknown);

class Path {
public:
    bool getWaypoint(int index, Vector3 &position) const;
    int getSize() const;
    int countWaypoints() const { return waypointsEnd - waypointsBegin; } // Inlined in retail; name invented.

private:
    unsigned char unknown_00[164];
    Vector3 *waypointsBegin;
    Vector3 *waypointsEnd;
};

class Vehicle : public LevelObject {
public:
    void setTargetSpeed(float speed, bool unknown);

    enum { FLAG_RACING = 0x20000000 }; // Meaning inferred.

    unsigned char unknown_06c[440 - 108];
    float maximumSpeed; // Name from the sibling project.
    unsigned char unknown_1bc[1304 - 444];
    unsigned int vehicleFlags;
};

class Character : public LevelObject {
public:
    virtual void unknown_slot_104();
    virtual void unknown_slot_108();
    virtual void unknown_slot_10c();
    virtual void unknown_slot_110();
    virtual void unknown_slot_114();
    virtual void unknown_slot_118();
    virtual void unknown_slot_11c();
    virtual void unknown_slot_120();
    virtual void unknown_slot_124();
    virtual void unknown_slot_128();
    virtual void unknown_slot_12c();
    virtual void unknown_slot_130();
    virtual void unknown_slot_134();
    virtual void unknown_slot_138();
    virtual void unknown_slot_13c();
    virtual Vehicle *getVehicle() const;

    void allowCatchup();
    void aiSetDestination(LevelObject *destination);
    void setFollowPath(const Path *path, bool unknown_1, bool unknown_2, bool unknown_3, int unknown_4, int unknown_5);
    void clearFollowPath();
    bool getNextWaypoint(Vector3 &waypoint);
    bool hasNextWaypoint() const;
    bool hasReachedDestination() const;
    void setDriveRecklessly(bool reckless);
    const Path *getPathToFollow() const { return path; }
    int getCurrentWaypoint() const { return currentWaypoint; }
    int getLastCheckpoint() const { return lastCheckpoint; }

    unsigned char unknown_06c[2232 - 108];
    unsigned long long characterFlags;
    unsigned char unknown_8c0[2260 - 2240];
    int passedCheckpoints;
    int lastCheckpoint;
    unsigned char unknown_8dc[2324 - 2268];
    const Path *path;
    unsigned char unknown_918[2340 - 2328];
    int currentWaypoint;
};

class Player : public Character {
public:
    static Player *s_player;
};

class Race {
public:
    enum State { STATE_NONE, STATE_READY, STATE_RUNNING, STATE_OVER };

    Race();
    virtual ~Race();
    bool isPlayerWinner() const;
    int getState() const;
    void ready();
    void go();
    Checkpoint *getCheckpoint() const;
    void encode();
    void reset();
    void setNextTurnRotation(const Vector3 &target);
    void setPlayerPath(const Path *path);
    bool addOpponent(Character *opponent, const Path *path, float speed);
    bool evaluate();

private:
    Checkpoint *currentCheckpoint;
    Checkpoint *finishCheckpoint;
    int opponentCount;
    int playerRank;
    int state;
    Character *opponents[3];
    int unknown_24;
    int value; // Kept multiplied by a random key; meaning unknown.
    int key;
    int encodedValue;
};

#endif
